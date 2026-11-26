# tokens-were-ai

> AS GOD AS MY WITNESS
> I THOUGHT TOKENS WERE AI

## Idea

*WKRP in Cincinnati*'s "Turkeys Away" ends with station manager Arthur Carlson discovering that
the turkeys he had dropped from a helicopter cannot, in fact, fly. His line — "As God is my
witness, I thought turkeys could fly" — is the purest expression of confident, expensive
wrongness in television history.

The swap is turkeys for tokens. Same letdown: something shipped with total confidence, fell out
of the sky, and the person responsible is standing in the wreckage insisting they believed it
would work.

"AI" rhymes with "fly", so the paraphrase lands without explanation.

## Purpose

For the moment an LLM-backed feature is confidently, publicly wrong — the demo that produces
garbage in front of the customer, the agent that deletes something, the model that "handles it"
until it doesn't. The speaker is whoever promised the tokens were intelligence.

Also works for anything token-priced that people assumed was thinking: context windows, token
budgets, usage dashboards, "the model will figure it out".

## Type & style

| | |
| --- | --- |
| Face | Impact, regular condensed (`/System/Library/Fonts/Supplemental/Impact.ttf`) |
| Case | ALL CAPS, typed as-is; nothing is transformed after typing |
| Fill & outline | `#FFFFFF` fill, `#000000` stroke, 4px at this size |
| Size | 68px, auto from image width (`width / 14`) |
| Measure | 841px per line, auto (`width − width / 8`) |
| Placement | top and bottom, centered horizontally; inset 33px top (`height / 16`), 30px bottom (`height / 18`) |
| Breaks | one caption per slot; only explicit `\n` breaks |
| Metadata | none. Output PNGs carry only `IHDR`/`IDAT`/`IEND`: no profiles, comments, timestamps, resolution (`pHYs`), or text chunks |
| Reproducible | same inputs produce byte-identical output; `sha256` recorded per version |
| Enforcement | `render.sh` runs `-strip` with all ancillary chunks excluded, then scans the result and exits non-zero if any metadata chunk survived |

Why these choices:

- **Impact** is the classic image-macro face: heavy and condensed, legible at the 500–700px
  widths where memes actually get read. Its narrow counters fit a long line like "I THOUGHT
  TOKENS WERE AI" at 68px without wrapping.
- **White fill on a black stroke** holds up over any frame — including this dark wood paneling —
  and survives recompression in chat apps and feeds.
- **Uppercase, top and bottom, centered** mirrors the WKRP-era broadcast caption card and the
  macro format the joke travels in: setup at the top, punchline at the bottom, one read.
- **Auto-sizing from the frame width** keeps the same relative weight on a differently sized
  source; `POINTSIZE=<px>` overrides it when a longer line needs room.

The recipe lives in [`scripts/render.sh`](../../scripts/render.sh); this table records the values
it produces for this 961×540 frame.

## Source

- Frame: [`source/wkrp_turkeys_could_fly.png`](source/wkrp_turkeys_could_fly.png), 961×540
- Show: *WKRP in Cincinnati*, season 1 episode 7, "Turkeys Away" (1978)
- In frame: Arthur Carlson (Gordon Jump) and Herb Tarlek (Frank Bonner), after the drop
- Actual line: "As God is my witness, I thought turkeys could fly." The caption drops "I
  thought" and sets the line uppercase, WKRP-style: setup on top, punchline on the bottom.

## Versions

| Version | File | Date | Notes |
| --- | --- | --- | --- |
| 1 | [`out/tokens-were-ai-v1.png`](out/tokens-were-ai-v1.png) | 2026-11-26 | Lowercase, two-line bottom caption. Superseded. |
| 2 | [`out/tokens-were-ai-v2.png`](out/tokens-were-ai-v2.png) | 2026-11-26 | Uppercase, split top/bottom, but the bottom line dropped "I thought". Superseded. |
| 3 | [`out/tokens-were-ai-v3.png`](out/tokens-were-ai-v3.png) | 2026-11-26 | Current. "AS GOD AS MY WITNESS" top / "I THOUGHT TOKENS WERE AI" bottom, both centered. |

Regenerate v3:

```sh
scripts/render.sh \
  memes/tokens-were-ai/source/wkrp_turkeys_could_fly.png \
  memes/tokens-were-ai/out/tokens-were-ai-v3.png \
  'I THOUGHT TOKENS WERE AI' \
  'AS GOD AS MY WITNESS'
```

## Next

- Variants that swap "tokens" for other priced-in abstractions (context, GPUs, evals) belong
  here as separate versions, not edits to a published file.
