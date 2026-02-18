# What to upload to GitHub (recommended)

Create these folders in your repo (if they don't exist):
- `docs/`
- `slides/`
- `assets/` (optional)

Then add the files from this package:

## Slides
- `slides/EV_Charging_Optimization_Project.pptx`

## Brief project document
- `PROJECT_BRIEF.md` (repo root)
- `docs/Project_Brief_EV_Charging_Optimization.pdf`

## Images (used in slides)
- `assets/pipeline.png`

## Suggested git commands
```bash
mkdir -p docs slides assets
cp /path/to/EV_Charging_Optimization_Project.pptx slides/
cp /path/to/Project_Brief_EV_Charging_Optimization.pdf docs/
cp /path/to/PROJECT_BRIEF.md .
cp /path/to/pipeline.png assets/

git add PROJECT_BRIEF.md docs slides assets
git commit -m "Add presentation deck and project brief"
git push
```
