---
name: upload-pictures
description: "Use at hand-in, after a run that made pictures (render-test PNGs, a result bundle's attachments), to upload them to the Visual Regression Tracker as one build and get the build's web address: the command, what it uploads under which name, the project and branch it files them under, and what to do when it fails."
---

# Uploading pictures

`upload-pictures.sh`, in this skill's directory, uploads one directory of pictures as one VRT build and prints one JSON line:

```sh
rolesmith env picture-uploader -- <skill dir>/upload-pictures.sh <dir>
# {"project":"rollmind","branch":"factorium/rollmind-7-1","buildId":"…","images":3,"failed":0,"url":"https://…/<projectId>?buildId=…"}
```

Run it from the checkout the pictures came from: the project and the branch are read from its git. `upload-pictures.sh --help` lists its options.

## What it uploads, and as what

- A directory with a `manifest.json`, as `xcrun xcresulttool export attachments --path <bundle.xcresult> --output-path <dir>` writes it: each PNG it lists, named as the test named the attachment (`counter_0_<UUID>.png` goes up as `counter`).
- Any other directory: each `*.png` in it, named by its file name without `.png`.
- Project: the git repo's name (its `origin` remote, else its top directory), or `--project`. A project VRT lacks is made with the admin login, its main branch the repo's default.
- Branch: the current git branch, or `--branch`. VRT compares a picture with the last approved one of the same name on the project's main branch.

## When it fails

- Exit 1 with `could not start a build`, or a `curl` error: VRT is down or unreachable. Hand in without it, and say so with the line it printed.
- `failed` above 0: those pictures are named on stderr with VRT's answer. The rest are on the page.
- `VRT_… is not set`: the run is not under `rolesmith env picture-uploader`, or the host lacks the service `vrt`. `rolesmith doctor picture-uploader` says which; escalate a missing credential.

A test build you made only to try the upload is deleted afterwards (`DELETE /builds/<id>` with an admin's token from `POST /users/login`), so VRT holds no test data.
