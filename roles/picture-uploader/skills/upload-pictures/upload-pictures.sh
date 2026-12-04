#!/bin/bash
# upload-pictures.sh: upload the pictures one run made to the Visual Regression Tracker (VRT), as one
# build, and end with one JSON line saying what reached it and the build's page. The rules are the role
# picture-uploader's; the steps are the skill upload-pictures'.
#
# Credentials come from the environment: run it as
#   rolesmith env picture-uploader -- upload-pictures.sh <dir>
# VRT_API_URL, VRT_UI_URL and VRT_API_KEY always; VRT_ADMIN_EMAIL and VRT_ADMIN_PASSWORD when the
# project does not exist yet and must be made.
#
# Usage:
#   upload-pictures.sh [--project <name>] [--branch <name>] <dir>
# <dir> holds the pictures: with a manifest.json (as `xcrun xcresulttool export attachments` writes
# it) each PNG it lists, named as the test named its attachment; without one, every *.png in <dir>,
# named by its file name without the extension.
#   --project <name>   the VRT project (default: the current git repo's name, from its origin remote,
#                      else its top directory); made when it does not exist
#   --branch <name>    the build's branch (default: the current git branch)
# Output, on stdout, one line:
#   {"project":…,"branch":…,"buildId":…,"images":N,"failed":N,"url":"<the build's page>"}
# Exit: 0 when every picture went up, 1 when any did not or the build could not start, 2 on a bad
# command line.
set -euo pipefail

die() { echo "upload-pictures: $*" >&2; exit 1; }
usage() { sed -n '2,/^set -euo/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//' >&2; exit 2; }

project="" branch=""
while [ $# -gt 0 ]; do
  case "$1" in
    --project) [ $# -ge 2 ] || usage; project=$2; shift 2 ;;
    --branch) [ $# -ge 2 ] || usage; branch=$2; shift 2 ;;
    -h|--help) usage ;;
    -*) echo "upload-pictures: unknown option $1" >&2; usage ;;
    *) break ;;
  esac
done
[ $# -eq 1 ] || usage
dir=$1
[ -d "$dir" ] || die "no directory $dir"
for v in VRT_API_URL VRT_UI_URL VRT_API_KEY; do
  [ -n "${!v:-}" ] || die "$v is not set: run under rolesmith env picture-uploader"
done
api=${VRT_API_URL%/} ui=${VRT_UI_URL%/}

if [ -z "$project" ]; then
  remote=$(git remote get-url origin 2>/dev/null || true)
  if [ -n "$remote" ]; then
    project=$(basename "${remote%/}" .git)
  else
    top=$(git rev-parse --show-toplevel 2>/dev/null) || die "not in a git repo: give --project"
    project=$(basename "$top")
  fi
fi
if [ -z "$branch" ]; then
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || die "no current git branch: give --branch"
fi

# The pictures, one "name<TAB>path" a line. xcresulttool names an export
# "<attachment name>_<index>_<UUID>.<ext>"; the attachment name is what the test wrote.
list=$(mktemp) && trap 'rm -f "$list"' EXIT
if [ -f "$dir/manifest.json" ]; then
  jq -r '.[].attachments[] | select(.exportedFileName | test("\\.png$"; "i"))
         | [(.suggestedHumanReadableName | sub("_[0-9]+_[0-9A-Fa-f-]{36}(\\.[^.]*)?$"; "") | sub("\\.[^.]*$"; "")),
            .exportedFileName] | @tsv' "$dir/manifest.json" |
    while IFS=$'\t' read -r name file; do printf '%s\t%s\n' "$name" "$dir/$file"; done >"$list"
else
  for f in "$dir"/*.png; do
    [ -e "$f" ] || continue
    name=$(basename "$f"); printf '%s\t%s\n' "${name%.*}" "$f"
  done >"$list"
fi
[ -s "$list" ] || die "no PNG to upload in $dir"

# curl, failing on an HTTP error with the body on stdout.
call() { curl -sS -m 60 --fail-with-body "$@"; }

start_build() {
  call -H "apiKey: $VRT_API_KEY" -H 'Content-Type: application/json' \
    -d "$(jq -cn --arg b "$branch" --arg p "$project" '{branchName: $b, project: $p}')" "$api/builds"
}

make_project() {
  [ -n "${VRT_ADMIN_EMAIL:-}" ] && [ -n "${VRT_ADMIN_PASSWORD:-}" ] ||
    die "project $project does not exist and VRT_ADMIN_EMAIL / VRT_ADMIN_PASSWORD are not set"
  local token main body
  token=$(call -H 'Content-Type: application/json' \
    -d "$(jq -cn --arg e "$VRT_ADMIN_EMAIL" --arg p "$VRT_ADMIN_PASSWORD" '{email: $e, password: $p}')" \
    "$api/users/login" | jq -r .token) || die "admin login failed"
  main=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/main)
  main=${main#origin/}
  # The fields VRT's own "new project" form sends (frontend 6.1.0, src/constants/project.ts).
  body=$(jq -cn --arg n "$project" --arg m "$main" '{name: $n, mainBranchName: $m,
    autoApproveFeature: true, imageComparison: "pixelmatch",
    imageComparisonConfig: "{\"threshold\":0.1,\"ignoreAntialiasing\":true,\"allowDiffDimensions\":false}",
    maxBuildAllowed: 100, maxBranchLifetime: 30, bulkApproveVariations: false, bulkApproveGroupBy: "customTags"}')
  call -H "Authorization: Bearer $token" -H 'Content-Type: application/json' -d "$body" "$api/projects" >/dev/null ||
    die "could not make project $project"
  echo "upload-pictures: made project $project (main branch $main)" >&2
}

if ! build=$(start_build); then
  echo "$build" | grep -q 'Project not found' || die "could not start a build: $build"
  make_project
  build=$(start_build) || die "could not start a build: $build"
fi
build_id=$(echo "$build" | jq -r .id)
project_id=$(echo "$build" | jq -r .projectId)

images=0 failed=0
while IFS=$'\t' read -r name path; do
  images=$((images + 1))
  if ! out=$(call -H "apiKey: $VRT_API_KEY" --form-string "name=$name" --form-string "buildId=$build_id" \
      --form-string "projectId=$project_id" --form-string "branchName=$branch" \
      -F "image=@\"$path\";type=image/png" "$api/test-runs/multipart"); then
    failed=$((failed + 1))
    echo "upload-pictures: $name ($path) failed: $out" >&2
  fi
done <"$list"

call -X PATCH -H "apiKey: $VRT_API_KEY" -H 'Content-Type: application/json' -d '{"isRunning":false}' \
  "$api/builds/$build_id" >/dev/null || { echo "upload-pictures: could not end build $build_id" >&2; ended=no; }

jq -cn --arg project "$project" --arg branch "$branch" --arg id "$build_id" \
  --argjson images "$images" --argjson failed "$failed" --arg url "$ui/$project_id?buildId=$build_id" \
  '{project: $project, branch: $branch, buildId: $id, images: $images, failed: $failed, url: $url}'
[ "$failed" -eq 0 ] && [ "${ended:-yes}" = yes ]
