# memes

A small, versioned collection of memes built from TV and film frames.

**Each meme lives entirely in one folder.** Copy or zip `memes/<id>/` and you have the source
frame, every finished image, and the record of how each was made — nothing else is required.

## Layout

| Path | What lives there |
| --- | --- |
| `memes/<id>/README.md` | The idea, purpose, provenance, and version history for one meme. |
| `memes/<id>/meme.json` | Machine-readable record: source, each version, caption, checksums. |
| `memes/<id>/source/` | Original frames, unmodified, used by this meme only. |
| `memes/<id>/font/` | A face this meme carries when it does not use the house Impact, with its licence. |
| `memes/<id>/out/` | Rendered images, one file per version: `<id>-v<N>.png`. |
| `manifest.json` | Index of every meme: folder, record, current version. |
| `scripts/render.sh` | Typesets captions onto a source image. |

## Rules

- **IDs are meaningful.** A kebab-case phrase from the joke, e.g. `tokens-were-ai`. Every file
  and folder for that meme carries the id.
- **Folders never share files.** A frame used by two memes is copied into both, so a meme can be
  shared, moved, or deleted without touching another.
- **Versions are immutable.** Once `<id>-v1.png` has been shared, never edit it. Change the
  wording by rendering `-v2` and recording why in the meme's README.
- **Sources are read-only.** Crops, cleanup, or alternate frames get their own source file.
- **Two layers of record.** `memes/<id>/meme.json` is the truth for that meme; the root
  `manifest.json` only indexes the meme folders and their current versions.

## Making a meme

1. Create the folder and drop the frame in:

   ```sh
   mkdir -p memes/<id>/source memes/<id>/out
   ```

2. Write `memes/<id>/README.md`: the idea, why it's funny, and where the frame came from.
3. Render it (optional fourth argument draws a top caption):

   ```sh
   scripts/render.sh memes/<id>/source/frame.png memes/<id>/out/<id>-v1.png $'line one\nline two'
   ```

4. Record the version in `memes/<id>/meme.json` (file, date, caption, `sha256`) and add the meme
   to the root `manifest.json` and the catalog below.

## Type style

House style for captions: Impact, all caps, white fill with a black stroke, centered at the top
and bottom of the frame, sized automatically from the image width. Setup on top, punchline on
the bottom. `scripts/render.sh` applies it, and each meme's README records the exact values
(font file, point size, stroke, insets) it produced for that frame under "Type & style".

Rendered PNGs are metadata-free: only `IHDR`/`IDAT`/`IEND`, never profiles, comments,
timestamps, resolution, or text chunks. `render.sh` strips them and then verifies the output,
failing rather than shipping a file that carries metadata.

A meme whose source has its own lettering carries a face under `memes/<id>/font/` and renders
with `FONT=<path>`, optionally `STROKE=0` when the original has no outline and `POINTSIZE=` to
land on the face's pixel grid. That meme's README records the values it used.

## Catalog

| Meme | Source | Current | File |
| --- | --- | --- | --- |
| [all-your-supabase-are-belong-to-us](memes/all-your-supabase-are-belong-to-us/README.md) — "CATS: ALL YOUR SUPABASE ARE / BELONG TO US" | *Zero Wing*, CATS intro (1991) | v4 | `memes/all-your-supabase-are-belong-to-us/out/all-your-supabase-are-belong-to-us-v4.png` |
| [tokens-were-ai](memes/tokens-were-ai/README.md) — "AS GOD AS MY WITNESS / I THOUGHT TOKENS WERE AI" | *WKRP in Cincinnati*, "Turkeys Away" (1978) | v3 | `memes/tokens-were-ai/out/tokens-were-ai-v3.png` |

## Credits

Frames belong to their studios and appear here for parody. Each meme's README names the show,
episode, and year.
