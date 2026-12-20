# v01.io

Follow [WORKFLOW.md](WORKFLOW.md) in this repository. This file adds v01.io
blog conventions, writing rules and local overrides.

Personal site and blog of **Klaus Breyer** (CPTO, Berlin). Hugo + TailwindCSS,
two languages: `en` (default) and `de`. Topics: leadership, product, process,
remote, engineering, open source, personal and travel. Tagline: *Move Fast And
Break Silos.*

## Workflow overrides

- **Dashes:** Never use em dashes (U+2014) or en dashes (U+2013) in new posts,
  commits, PRs or chat (English or German). Use a spaced plain hyphen `-`,
  commas, colons, parentheses or separate sentences. Leave older posts alone
  unless asked.
- **Blog prose (instead of `ste-writing`):** Use `plain-english` (edit mode) on
  blog posts, not `ste-writing`.
- **LinkedIn block in every reply:** While working on a blog post, end every
  reply with the full current `linkedin` block from its frontmatter as copyable
  flush-left text, even when unchanged. Say so if none exists yet.

## Post bundles, naming and drafts

One folder per post holding all of its assets (images, PDFs, galleries):

- **Published:** `content/posts/YYYY/MM/slug/` (lowercase kebab-case; English
  for EN-primary, German for DE-only). Permalink is
  `/posts/:year/:month/:contentbasename/`.
- **Drafts:** `content/posts/draft/YYYY-slug/` with `draft: true`. When
  publishing, move to `content/posts/YYYY/MM/slug/`, drop `YYYY-` and remove
  `draft: true` (never set `draft: false`).
- **Languages:** `index.md` (EN) and/or `index.de.md` (DE). Never create an
  empty stub for an unwritten language.
- **Images and PDFs:** Copy every referenced image physically into the post
  folder first (never `static/`, `assets/` or external links) and reference via
  relative path (`![alt](preview.jpg)`). Use unsuffixed `preview.jpg` /
  `preview.png` shared across bilingual translations (no `preview.de.jpg`).
  Talk slide PDFs: `YYYY-slug.pdf` / `YYYY-slug.de.pdf`. Galleries go in
  `gallery/`.
- **German-only bundle trap:** In a bundle with only `index.de.md`, every image
  and PDF file must carry `.de` before the extension (`preview.de.jpg`,
  `header.de.jpg`, `2025-slug.de.pdf`), while Markdown references it without
  `.de` (`image: preview.jpg`). Never work around this with `module.mounts` on
  `content/posts` (breaks live list updates in Hugo dev server).

## Frontmatter

Canonical YAML shape (reference: `2026/08/texttile`, `2026/08/three-people-is-a-team`,
`2026/08/mexico`):

```yaml
---
title: "Post Title in Title Case"
date: 2026-08-28
categories: ["Leadership"]
image: preview.jpg
---
```

- **title:** Always quoted; Title Case (EN), sentence/title case (DE). Follow
  `HEADLINE.md` for new titles and before publishing a draft.
- **date:** Plain `YYYY-MM-DD` (or RFC3339 when time matters); must match the
  `YYYY/MM/` folder.
- **categories:** YAML list with **exactly one entry** unless Klaus asks for
  more: `Bookshelf`, `Engineering`, `Product`, `Personal`, `Process`, `Travel`,
  `Open Source`, `Speaking`, `Leadership`, `Productivity`, `Remote`, `AI`,
  `Shipped` (launch posts), `Strategy`.
- **image:** Relative path to preview/social image in the post folder.
- **linkedin** (optional): `linkedin: |` multiline block. Short and sharp: one
  hook, one core point in a few lines, link pointer (no full retelling or long
  bullets). EN in `index.md`, DE in `index.de.md`. Reference for launches:
  `2026/08/texttile` (hook, personal problem, one-sentence solution, one-line
  tech stack, CTA + EN/DE links).
- **social** / **aliases** / **read_year** / **tags** (optional): live social
  URL once posted / redirects only when moving old URLs / Bookshelf reading
  year separate from book publish `date` / rare tags list.

## Writing style

- Short paragraphs (one idea each; single-sentence paragraphs are fine), frequent
  `##` headings phrased as theses or questions, bullet lists for concrete items.
- First person, conversational, personal anecdote up front before the point.
  Bold for the key concept only. End with a takeaway or reflection, not a pitch.
- Internal links use `{{< relref "/posts/YYYY/MM/slug/" >}}` with full content
  path. German posts use gendered forms (`Entwickler:innen`, `Nutzer:innen`).
- **Launch posts (`Shipped`):** Match `2026/08/texttile` (`index.md` and
  `index.de.md`): personal scene + pain -> what existing tools got wrong ->
  "So I built X" -> *What it does* (short bullets + screenshots) -> *What it is
  not* -> *Why <tech>* -> *Try it* -> closing question. Plain, no hype.
- **Shortcodes (`layouts/shortcodes/`):** `{{< youtube ID >}}`,
  `{{< pdf src="file.pdf" >}}`, `{{< gallery "url,thumb|..." "classes" >}}`,
  `{{% include file="content/snippets/cv.md" %}}`, `{{< relref "..." >}}`.

## Reviewing and revising a post

Run all of these on every proofread, revision or final pass without being asked:

- Check complete sentences, spelling/typos, real German umlauts (`ä/ö/ü/ß`, no
  stray `ae/oe/ue`), consistent tense/person, and the em/en dash ban.
- Run `plain-english` in edit mode on the post.
- Read the 3 newest published posts under `content/posts/` and compare voice,
  paragraph length, lists, headings and internal links. Fix clear issues; flag
  judgment calls instead of silently rewriting voice.
- If a post is referenced on the Speaking page (`content/snippets/reel.md`),
  update its entry there and `lastmod` in `content/pages/speaking/index.md` in
  the same task.
