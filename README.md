# memes

A small, versioned collection of memes built from frames lifted out of pop culture — TV, film,
video games, adverts, album art, whatever the joke needs.

**Each meme lives entirely in one folder.** Copy or zip `memes/<id>/` and you have the source
frame, the font it was set in, every finished image, and the record of how each was made —
nothing else is required.

## Layout

| Path | What lives there |
| --- | --- |
| `memes/<id>/README.md` | The idea, purpose, provenance, and version history for one meme. |
| `memes/<id>/meme.json` | Machine-readable record: source, each version, caption, checksums. |
| `memes/<id>/source/` | Frames, unmodified, used by this meme only. |
| `memes/<id>/font/` | A face this meme carries when it does not use the house Impact, with its licence. |
| `memes/<id>/out/` | Rendered images, one file per version: `<id>-v<N>.png`. |
| `manifest.json` | Index of every meme: folder, record, current version. |
| `scripts/render.sh` | Typesets captions onto a source image and verifies the result. |

## House rules

- **IDs are meaningful.** A kebab-case phrase from the joke, e.g. `tokens-were-ai`. Every file
  and folder for that meme carries the id.
- **Folders never share files.** A frame or font used by two memes is copied into both, so a
  meme can be shared, moved, or deleted without touching another.
- **Versions are immutable.** Once a version has been shared, never edit it. Change the wording
  by rendering the next version and recording why in the meme's README.
- **Sources are read-only.** Crops, cleanup, or alternate frames get their own source file,
  named for what they are.
- **Two layers of record.** `memes/<id>/meme.json` is the truth for that meme; the root
  `manifest.json` only indexes the meme folders and their current versions.
- **Nothing carries metadata.** Rendered images are pixels and nothing else.

## Making a meme

1. Scaffold the folder and drop the frame in `source/`:

   ```sh
   mkdir -p memes/<id>/{source,out}
   ```

2. Write `memes/<id>/README.md`: the idea, why it's funny, where the frame came from, and how
   the type was set. Copy the shape of an existing one.
3. Render a version (see [Rendering](#rendering)).
4. Record it in `memes/<id>/meme.json` — file, date, caption, type values, and `sha256` — then
   add the meme to `manifest.json` and the catalog below.

## Rendering

```sh
scripts/render.sh <source.png> <out.png> "<bottom text>" ["<top text>"]
```

Captions are drawn over the frame, trimmed to their ink, and placed by gravity. `\n` in the
text starts a new line. Everything else comes from the image width and height, and each value
can be overridden:

| Variable | Default | What it does |
| --- | --- | --- |
| `POINTSIZE` | `width / 14` | Type size in px. Set it to land on a bitmap face's pixel grid. |
| `STROKE` | `pointsize / 14`, min 2 | Outline width in px. `0` draws no outline. |
| `INSET_TOP` | `height / 16` | Distance from the top edge to the top caption. |
| `INSET_BOTTOM` | `height / 18` | Distance from the bottom edge to the bottom caption. |
| `INTERLINE` | `0` | Extra px between lines of a wrapped caption. |
| `FONT` | `Impact` | Font name or path. A meme's own face lives in `memes/<id>/font/`. |

Example, a source whose own lettering is being replaced:

```sh
FONT=memes/all-your-supabase-are-belong-to-us/font/PressStart2P-Regular.ttf \
STROKE=0 POINTSIZE=32 INSET_BOTTOM=168 INTERLINE=20 \
scripts/render.sh memes/<id>/source/clean.png memes/<id>/out/<id>-v4.png \
  $'CATS: ALL YOUR SUPABASE ARE\nBELONG TO US'
```

## Type style

House style for captions: Impact, all caps, white fill with a black stroke, centered at the top
and bottom of the frame, sized automatically from the image width. Setup on top, punchline on
the bottom. Each meme's README records the exact values its versions were rendered with under
"Type & style".

When the source has lettering of its own, the meme keeps it: the face goes under
`memes/<id>/font/` with its licence beside it, `FONT=` points at it, and `STROKE=0 POINTSIZE=`
match the source screen. `all-your-supabase-are-belong-to-us` is the worked example — a Mega
Drive bitmap face at 32px on a frame scaled 4×, so the type lands on the original's pixel grid.

## Verification

Rendered PNGs are metadata-free: only `IHDR`/`IDAT`/`IEND` and, where a palette is needed,
`PLTE`/`tRNS` — never profiles, comments, timestamps, resolution, or text chunks. `render.sh`
strips them and then scans the output, failing rather than shipping a file that carries
metadata.

Renders are reproducible: the same inputs produce byte-identical output, so every version's
`sha256` in `meme.json` can be checked, and a mismatch means the inputs moved.

```sh
shasum -a 256 memes/<id>/out/<id>-v1.png
```

## Catalog

| Meme | Source | Current | File |
| --- | --- | --- | --- |
| [all-your-supabase-are-belong-to-us](memes/all-your-supabase-are-belong-to-us/README.md) — "CATS: ALL YOUR SUPABASE ARE / BELONG TO US" | *Zero Wing*, CATS intro (1991) | v4 | `memes/all-your-supabase-are-belong-to-us/out/all-your-supabase-are-belong-to-us-v4.png` |
| [tokens-were-ai](memes/tokens-were-ai/README.md) — "AS GOD AS MY WITNESS / I THOUGHT TOKENS WERE AI" | *WKRP in Cincinnati*, "Turkeys Away" (1978) | v3 | `memes/tokens-were-ai/out/tokens-were-ai-v3.png` |
| [we-dont-need-codes](memes/we-dont-need-codes/README.md) — "CODES? WHERE WE'RE GOING / WE DON'T NEED CODES" | *Back to the Future* finale (1985) | v1 | `memes/we-dont-need-codes/out/we-dont-need-codes-v1.png` |

## Credits

Every frame belongs to whoever made it — studio, publisher, artist — and appears here for
parody. Each meme's README names the work, the scene, and the year; bundled fonts keep their own
licence beside them.
