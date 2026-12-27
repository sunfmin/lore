---
name: redesign-screens
description: "Use when an issue asks to improve, restyle or redesign an app's screens: the steps from the app's current pictures and the owner's comments on them to the design direction, one screen family per commit, the pictures in moonlight and the hand-in."
---

# Redesigning an app's screens

One pass, in this order. The core of screen-designer says what each step must keep.

1. **Read the app as it looks now.** List its screens and the render tests that draw them (`agent-xcode help render`), and open their latest pictures (`Tests/Render/out`, or moonlight's wall). A screen no render test draws gets one first, as its own commit, before it changes.

   Before any screen changes, keep what `moonlight verdicts` and `moonlight feedback` answer for the app: the approved screens, for the hand-in, and every note of the owner's, handled ones too, as what the direction and the screens must keep.
2. **Write or update the direction.** If the repo has no design document, write one, at docs/design.md unless the repo already keeps documents elsewhere. Follow frontend-design's plan pass: the product's subject, audience and job; then palette (4–6 named colours, each with its dark appearance), type (system faces and their Dynamic Type styles, or a custom face and the style it scales with), spacing and shape, motion and tone. Review it against frontend-design's list of defaults and revise what reads like one.

   Put the tokens in code in one place (a colour asset catalog, one `Theme` type), so every screen reads them and none repeats a value. The document and the tokens are one commit.
3. **Change one screen family at a time** (sign-in, a list and its detail, settings): one commit each, with the render and UI tests green through the coder role's checks. A test that pinned the old look (a colour, a size) is updated to pin the new one, never deleted.
4. **Put the pictures in moonlight.** Before the first change, ingest the current pictures after a render run (`moonlight ingest --help`), so moonlight holds the before. After each family, run the render tests again and ingest again under the same screen names: new bytes make a new version.
5. **Hand in the list.** In your report: the direction in two lines and where its document is, each screen family changed with its commit, the moonlight screens that show it, each screen that was approved in step 1 and now looks different, and what was left as it was and why (no render test, out of scope, a dependency that needs its own issue).
