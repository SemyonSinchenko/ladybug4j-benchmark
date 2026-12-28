# Results site

Static site (Docusaurus) generated from the committed, published results. CI
(`.github/workflows/site.yml`) builds it and deploys it to GitHub Pages on every push to
`main` that touches `results/published/`, `site/` or `queries/`.

```
results/raw/<run>/              raw outputs (gitignored)
   │  uv run lb4j-bench publish <run> --as <name>
   ▼
results/published/<name>/       run.json + <dataset>.json (committed; numbers from lb4j_bench.report)
   │  uv run site/build.py      jinja2 templates + gnuplot (no other Python deps)
   ▼
site/docs/**.md, **/img/*.svg   generated, gitignored
   │  cd site && npm ci && npm run build
   ▼
site/build/                     static HTML
```

- `site.toml` — engine order, colors, descriptions, run titles and order, group blurbs.
- `templates/pages/*.md.j2` — page templates (CommonMark; Docusaurus `markdown.format: md`).
- `templates/plots/*.gp.j2` — gnuplot templates, rendered to SVG at build time.
- Local preview: `uv run site/build.py && (cd site && npm ci && npm start)`.

Engine colors are the validated categorical slots in engine order (adjacent pairs pass the
CVD checks for all engines, the embedded subset and the Bolt subset). A color follows its
engine everywhere. Four of them are below 3:1 contrast on white, so every plot is paired
with a table of the same numbers.
