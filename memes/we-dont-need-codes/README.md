# we-dont-need-codes

> CODES? WHERE WE'RE GOING
> WE DON'T NEED CODES

## Idea

The last shot of *Back to the Future* (1985): Doc Brown, silver visor on, tells a worried Marty
and Jennifer to get in, and answers the obvious objection — where's the road? — with "Roads?
Where we're going, we don't need roads." It is the most confident dismissal of a hard constraint
ever put on film: no plan, no route, no problem.

The swap is roads for codes. Same cocky wave-off, same passenger in the back seat quietly
wondering how this is going to work — except the thing being waved off is writing the code
yourself. The destination is the feature; the route was a human typist; we're not taking that
road anymore.

"Codes" lands where "roads" did, so the paraphrase needs no explanation: the question marks the
word, and the answer repeats it. Developers still ship, they just stopped driving.

## Purpose

For the moment a developer hands the keyboard to an LLM or a coding agent and stops reading the
directions: the greenfield repo with no architecture doc, the refactor nobody scoped, the agent
given a vague prompt and write access. Doc is whoever said "the agent will figure it out" with
total serenity while the rest of the team is Marty.

Also works for the general 2026 vibe — autocomplete, agents, "just ask the model" — and for any
plan whose whole plan is confidence.

## Type & style

| | |
| --- | --- |
| Face | Impact, regular condensed (`/System/Library/Fonts/Supplemental/Impact.ttf`) |
| Case | ALL CAPS, typed as-is; nothing is transformed after typing |
| Fill & outline | `#FFFFFF` fill, `#000000` stroke, 6px at this size |
| Size | 97px, auto from image width (`width / 14`) |
| Measure | 1197px per line, auto (`width − width / 8`) |
| Placement | top and bottom, centered horizontally; inset 47px top (`height / 16`), 42px bottom (`height / 18`) |
| Breaks | one caption per slot; only explicit `\n` breaks |
| Metadata | none. Output PNGs carry only `IHDR`/`IDAT`/`IEND`: no profiles, comments, timestamps, resolution (`pHYs`), or text chunks |
| Reproducible | same inputs produce byte-identical output; `sha256` recorded per version |
| Enforcement | `render.sh` runs `-strip` with all ancillary chunks excluded, then scans the result and exits non-zero if any metadata chunk survived |

Why these choices:

- **Impact** is the house macro face, and its condensed counters keep a long setup line like
  "CODES? WHERE WE'RE GOING" on one line at 97px.
- **White fill on a black stroke** holds over both bands of this frame — the pale blue DeLorean
  roof at the top, the pale hood at the bottom — without washing out.
- **Two slots, setup top and punchline bottom**, mirror the film's own question-then-answer beat
  and the macro format the joke travels in.
- **Auto-sizing from the frame width** keeps the same relative weight at other sizes;
  `POINTSIZE=<px>` overrides it when a longer line needs room.

The recipe lives in [`scripts/render.sh`](../../scripts/render.sh); this table records the values
it produces for this 1368×764 frame.

## Source

- Frame: [`source/where-were-going-template.jpg`](source/where-were-going-template.jpg),
  1368×764, kept at its native dimensions and format, unmodified
- Origin: blank meme template of the *Back to the Future* finale, downloaded from
  <https://templates.meme/templates/where-were-going-we-dont-need-roads>
- Frames the line: *Back to the Future* (1985), dir. Robert Zemeckis; Doc Brown (Christopher
  Lloyd) at the wheel, Marty McFly (Michael J. Fox) and Jennifer Parker (Claudia Wells) in the
  passenger side
- Actual line: "Roads? Where we're going, we don't need roads." The caption keeps the shape and
  swaps the noun.

## Versions

| Version | File | Date | Notes |
| --- | --- | --- | --- |
| 1 | [`out/we-dont-need-codes-v1.png`](out/we-dont-need-codes-v1.png) | 2026-12-01 | Current. "CODES? WHERE WE'RE GOING" top / "WE DON'T NEED CODES" bottom, both centered. |

Regenerate v1:

```sh
scripts/render.sh \
  memes/we-dont-need-codes/source/where-were-going-template.jpg \
  memes/we-dont-need-codes/out/we-dont-need-codes-v1.png \
  "WE DON'T NEED CODES" \
  "CODES? WHERE WE'RE GOING"
```

## Next

- A variant that names the mechanic outright — setup "DEVELOPERS IN 2026" over the same
  punchline — belongs here as a new version, not an edit to v1.
- The line also fits the *Part II* opening, which reuses the frame; a second source file would
  live in `source/` under its own name.
