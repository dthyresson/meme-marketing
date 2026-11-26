# all-your-supabase-are-belong-to-us

> CATS: ALL YOUR SUPABASE ARE
> BELONG TO US

## Idea

*Zero Wing* (Toaplan) opens with the cyborg CATS announcing his conquest in the worst
translation ever shipped in a video game. "All your base are belong to us" survived because of
how total it is: the grammar collapses, the claim does not.

The swap is base for Supabase. Nothing about the threat changes — someone is telling you your
data is theirs now, and they are not asking. The mistranslation does the rest: a database that
has quietly taken over auth, storage, realtime, and the one table nobody is allowed to touch
has a way of announcing itself like this.

## Purpose

For the moment Supabase — or any platform — stops being a service you use and becomes the thing
your project *is*. The migration that ended with everything in one dashboard. The row-level
security policy that is now load-bearing. The vendor with a friendly logo and a Postgres
receipt.

Also works for any "we have been acquired by our infrastructure" moment: one more seat, one
more integration, one more table `service_role` can reach.

## Type & style

| | |
| --- | --- |
| Face | Press Start 2P, bundled at [`font/PressStart2P-Regular.ttf`](font/PressStart2P-Regular.ttf), SIL OFL 1.1 (`font/OFL.txt`) |
| Case | ALL CAPS, typed as-is |
| Fill & outline | `#FFFFFF` fill, no stroke (the original caption has no outline) |
| Size | 32px, set explicitly with `POINTSIZE` (the auto `width / 14` would be 91px here) |
| Measure | 1120px per line, auto (`width − width / 8`) |
| Placement | centered horizontally, 168px from the bottom (`INSET_BOTTOM`, the source caption's baseline); v2 used 56px top and 49px bottom |
| Breaks | explicit: `\n` before BELONG, as the source breaks it. 27 characters at 32px is 864px, inside the 1120px measure |
| Line gap | 20px added between lines (`INTERLINE`), so two rows read as a caption block rather than a tight stack |
| Metadata | none. Output carries only `IHDR`/`IDAT`/`IEND`; the 16-colour output also proves the type was drawn on whole pixels |
| Reproducible | same inputs produce byte-identical output; `sha256` recorded per version |

Why these choices:

- **The original is a bitmap face, not a weight of Impact.** The Mega Drive caption is 8px type
  on a 320px screen. Scaling the frame 4× and the type 4× puts the glyphs back on the same
  pixel grid — 32px — so the caption belongs to the screenshot instead of sitting on top of it.
- **No outline.** The source caption is plain white on black. A stroke would read as a modern
  image macro, which is the look this version was made to avoid.
- **32px, not the auto size.** Press Start 2P is monospaced at roughly one em per character, so
  a 34-character punchline at the auto 91px would be about 3094px wide. 32px is both a multiple
  of the 8px design grid and the largest size that keeps the line on one row.
- **Uppercase, top and bottom** is the house rule, and the frame is laid out for it: the black
  margins above and below the portrait hold one line each.

## Source

| File | Size | What it is |
| --- | --- | --- |
| [`source/zero-wing-cats-1991.png`](source/zero-wing-cats-1991.png) | 320×224 | The capture as downloaded, untouched. `sha256` `57dc1de5…` |
| [`source/zero-wing-cats-1991-clean.png`](source/zero-wing-cats-1991-clean.png) | 1280×896 | Used by v2. Rows 148–223 cleared to black to remove the burned-in caption, then scaled 4× nearest-neighbour. `sha256` `b708c289…` |
| [`source/zero-wing-cats-panel.png`](source/zero-wing-cats-panel.png) | 1200×600 | Used by v1 only. Portrait panel cropped `240x120+40+24` and scaled 5× nearest-neighbour. `sha256` `b75d44dc…` |

- Game: *Zero Wing* (Toaplan, 1989 arcade; Mega Drive/Genesis release 1991)
- Frame: the CATS introduction, where the mistranslation appears
- Upstream: <https://upload.wikimedia.org/wikipedia/en/0/03/Aybabtu.png>
- In frame: CATS, announcing. The original caption read "CATS : ALL YOUR BASE ARE BELONG TO US."
  and is cleared in the clean source so the new line lands in the same place.

## Font

Press Start 2P (CodeMan38 and the Press Start 2P Project Authors, 2012) stands in for the Mega
Drive bitmap face: 8×8 cells, all caps, no antialiasing at whole-pixel sizes. It is bundled
here rather than referenced so this folder stays self-contained; the OFL licence ships beside
it and travels with any copy.

## Versions

| Version | File | Date | Notes |
| --- | --- | --- | --- |
| 1 | [`out/all-your-supabase-are-belong-to-us-v1.png`](out/all-your-supabase-are-belong-to-us-v1.png) | 2026-11-26 | Impact 64px on the cropped panel. House style, wrong face for this frame. Superseded. |
| 2 | [`out/all-your-supabase-are-belong-to-us-v2.png`](out/all-your-supabase-are-belong-to-us-v2.png) | 2026-11-26 | Full frame at 4×, Press Start 2P 32px, two lines in the original's black margins. |
| 3 | [`out/all-your-supabase-are-belong-to-us-v3.png`](out/all-your-supabase-are-belong-to-us-v3.png) | 2026-11-26 | Same frame and face, one line at the bottom. |
| 4 | [`out/all-your-supabase-are-belong-to-us-v4.png`](out/all-your-supabase-are-belong-to-us-v4.png) | 2026-11-26 | Current. "CATS:" restored, break before BELONG, 20px line gap, caption raised to the source's baseline. |

Regenerate v4:

```sh
FONT=memes/all-your-supabase-are-belong-to-us/font/PressStart2P-Regular.ttf \
STROKE=0 POINTSIZE=32 INSET_BOTTOM=168 INTERLINE=20 \
scripts/render.sh \
  memes/all-your-supabase-are-belong-to-us/source/zero-wing-cats-1991-clean.png \
  memes/all-your-supabase-are-belong-to-us/out/all-your-supabase-are-belong-to-us-v4.png \
  $'CATS: ALL YOUR SUPABASE ARE\nBELONG TO US'
```

Build the clean source from the untouched capture:

```sh
magick memes/all-your-supabase-are-belong-to-us/source/zero-wing-cats-1991.png \
  -fill black -draw 'rectangle 0,148 319,223' \
  -filter point -resize 400% -strip \
  memes/all-your-supabase-are-belong-to-us/source/zero-wing-cats-1991-clean.png
```

## Next

- Bringing a top line back ("MAIN SCREEN TURN ON", "YOU HAVE NO CHANCE TO SURVIVE") belongs here
  as a new version, not an edit to a published file.
