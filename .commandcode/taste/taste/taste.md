# Taste
- Wants each unit of work (e.g. a meme) fully self-contained in its own folder — sources, outputs, and its own record together — with no files shared or crossing between units, so any single folder can be zipped/shared and stand alone. Confidence: 0.75
- Wants generated image outputs stripped of all metadata — no profiles, comments, timestamps, resolution, or text chunks — not merely opportunistically clean. Confidence: 0.6
- Prefers original source material kept at its native dimensions and format — keep the untouched download alongside derived/cleaned copies instead of cropping or reformatting the source into a more convenient aspect ratio; a request to work from a source means keep its frame, not reframe it. Confidence: 0.6
- Taste files must always be tracked in git and included in commits — never gitignored, even when the surrounding agent/tool state directory is excluded. Confidence: 0.85
- Wants design decisions — font choice, styling, exact values like sizes/colors/insets — written up in the README rather than left implicit in scripts or commits, with a short rationale plus a per-artifact table of the concrete values used. Confidence: 0.65
- Meme captions should be all-uppercase impact-style text, split into a setup line centered at the top and a punchline centered at the bottom — not lowercase or stacked as multiple lines at the bottom. Confidence: 0.7
