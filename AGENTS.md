# Agent Instructions

## General rules

- Never use em dashes (U+2014) or en dashes (U+2013) in any output: not in posts, commit messages, PR descriptions, or chat. Use a plain hyphen `-` with spaces around it, commas, colons, parentheses, or separate sentences instead.
- Never create a Git commit unless the user explicitly asks for it.
- Never work on `main`. Follow the global worktree location and session rules: a worktree lives at `../worktrees/v01.io/<branch>`.
- Use `content/<slug>` as the branch name for a post, and a short name for anything else.
- Keep at most ten registered worktrees. Never force a removal, and never remove a dirty or unintegrated one. If you cannot get under the limit safely, ask what to remove.
- Never start a dev server on port 1313. That port is reserved for Klaus' own Hugo server. Every worktree runs its own server on a free port of its own via the Makefile: `make serve PORT=1314` (plus `BASE_URL=https://...` when exposing via Tailscale). Always start dev servers through the Makefile instead of raw `hugo server`, because fresh worktrees do not contain the gitignored `static/css/tailwind.css` and `make serve` builds it first.

## Before writing or editing a blog post

**Re-read this `AGENTS.md` from disk first, every time.** Klaus edits it directly in his editor between turns to refine conventions (frontmatter, style rules, dash policy, categories, etc.), so the version loaded earlier in the conversation may be stale. He edits the copy in the main checkout (`~/versioned/v01.io/AGENTS.md`), so read that one, not the copy in your worktree. This applies to any task that creates or modifies files under `content/posts/`. Not required for unrelated tasks (git, layout, config, conversation).

## LinkedIn text in every reply

While working on a blog post, end every reply with the full current LinkedIn text of that post (the `linkedin` block from its frontmatter) as a copyable text block. Do this in every reply, even when the text did not change. If the post has no `linkedin` text yet, say so.

## About the site

Personal site and blog of **Klaus Breyer** (CPTO, Berlin). Built with **Hugo** + **TailwindCSS**, deployed from `main`. Base URL: `https://www.v01.io/`. Two languages: `en` (default) and `de`.

Klaus writes as an experienced B2B SaaS CPTO / startup founder. Topics: leadership, product, process, remote, engineering, open source, plus personal and travel. Tagline: *Move Fast And Break Silos.*

## Repo layout

- `content/posts/YYYY/MM/slug/` - published blog posts, one folder per post (see naming below)
- `content/posts/draft/YYYY-slug/` - drafts, not yet dated into a month (see drafts below)
- `content/pages/` - standalone pages (cv, speaking)
- `content/snippets/` - reusable fragments included via `{{% include file="..." %}}`
- `archetypes/default.md` - Hugo archetype (used by `hugo new`)
- `layouts/` - Hugo templates and shortcodes
- `static/` - static assets served at site root
- `config.toml` - site config

Permalinks are `/posts/:year/:month/:contentbasename/`, so the URL of a post is derived from `date` and the folder name, for example `content/posts/2025/06/slicing-work/` becomes `https://www.v01.io/posts/2025/06/slicing-work/`.

## Post folder & file naming

One folder per post. All assets for the post live inside that folder (images, PDFs, galleries).

Folder path pattern: `content/posts/YYYY/MM/slug/`
- Year and month are directories, taken from the publish date. The folder name itself is only the slug.
- Slug is lowercase kebab-case. It is English for English-primary posts, German for German-only posts. No need to change the folder when a post is German-only.
- Examples: `2025/01/to-think`, `2026/08/texttile`, `2025/09/polynesia`, `2018/07/bali-ein-bericht`.

Files inside the folder:
- `index.md` - English version (default language)
- `index.de.md` - German version
- If a post is **German-only**, use only `index.de.md` (no English stub). Same for English-only: just `index.md`.
- Images live alongside the markdown in the same folder, referenced with relative paths: `![alt](preview.jpg)` or `![alt](./bonbonbon.jpg)`.
- Keep every post image in its post bundle under `content/posts/...`. Never move post images to `static`, `assets`, or another shared directory.
- Preview images are shared by translations and use an unsuffixed filename such as `preview.jpg` or `preview.png`. Do not create language-suffixed preview copies such as `preview.de.jpg` for bilingual posts.
- **German-only posts are the exception**: every image or PDF in a bundle that has only `index.de.md` must carry the `.de` suffix (`preview.de.jpg`, `header.de.jpg`, `2025-slug.de.pdf`). Hugo assigns unsuffixed resources to the English version of a bundle and drops them when no English version exists. Reference the file without the suffix anyway (`image: preview.jpg`, `![alt](header.jpg)`), Hugo strips the language code from the resource name. Do not work around this with a `module.mounts` entry that mounts `content/posts` as assets: that makes the dev server treat every post edit as an asset change, so dates, moves and new posts do not show up in lists until a restart.
- PDFs for talk slides: `YYYY-slug.pdf` or `YYYY-slug.de.pdf`, rendered with the `pdf` shortcode.
- Galleries go in a `gallery/` subfolder inside the post folder (see `2025/09/polynesia/gallery/`).

## Drafts

- Unpublished posts live in `content/posts/draft/YYYY-slug/` and carry `draft: true` in the frontmatter.
- When a draft is published, move the folder to `content/posts/YYYY/MM/slug/` (year and month from the final `date`), drop the `YYYY-` prefix from the folder name, and remove `draft: true`.

## Frontmatter pattern

Frontmatter is YAML between `---` markers. The canonical shape for a new post, based on the most recent posts (`2026/08/texttile`, `2026/08/three-people-is-a-team`, `2026/08/mexico`):

```yaml
---
title: "Post Title in Title Case"
date: 2026-08-28
categories: ["Leadership"]
image: preview.jpg
---
```

Rules and options:
- **title**: always quoted. Title case for English, sentence/title-ish for German. Colons and question marks are fine. No em or en dashes. For a new title, or when Klaus asks for title variants, follow `HEADLINE.md` in the repo root.
- **date**: either a plain `YYYY-MM-DD` or a full RFC3339 timestamp with offset (`2025-01-23T08:33:12+01:00`). Both are in use - prefer plain date unless the time of day matters. The date determines the URL, so it must match the `YYYY/MM/` folders.
- **categories**: always a YAML list with **exactly one entry**. Pick the single most fitting category. Values in use (by frequency): `Bookshelf`, `Engineering`, `Product`, `Personal`, `Process`, `Travel`, `Open Source`, `Speaking`, `Leadership`, `Productivity`, `Remote`, `AI`, `Shipped`, `Strategy`. Use `Shipped` for launch posts about something Klaus built and released (an app, a tool, a service). Only use multiple categories if Klaus explicitly asks for it.
- **image**: path to the social/preview image relative to the post folder. Often `preview.jpg` / `preview.png`, sometimes the hero image itself.
- **linkedin** (optional): planned LinkedIn post for the article as a `linkedin: |` multiline block (see `2026/08/breadboarding` and `2026/08/franken-domains`). Keep LinkedIn texts short and get to the point fast: one sharp hook, one core point in a few short lines, then the link pointer. Do not retell the whole blog post or write long bullet summaries. For bilingual posts, put the English text in `index.md` and the German text in `index.de.md`. For launch posts, `2026/08/texttile` is the reference LinkedIn text: a one-line hook, the personal problem, the one-sentence solution, the tech stack in one line, then a call to action and the links to the long version (English and German).
- **social** (optional): URL to the LinkedIn post / podcast episode / external canonical where this piece was also shared. Once the planned LinkedIn post is published, add its URL here.
- **aliases** (optional): list of old URLs that should redirect here. Used when a post is renamed or moved. Most older posts carry an alias for their pre-2025 URL such as `/posts/2026-texttile/` or `/posts/bookshelf/2022-plays-well-with-others/`. New posts do not need aliases.
- **read_year** (optional, Bookshelf only): year in which the book was read. Keep this separate from `date`, which records the book's publication year.
- **draft: true** (optional): only for posts under `content/posts/draft/`. Never set `draft: false` explicitly, absence is fine.
- **tags** (optional, rare): YAML list; most posts only use categories.

## Writing style (derived from recent posts)

- Short paragraphs. One idea per paragraph. A single sentence often stands alone.
- Frequent H2 subheads (`##`) breaking the post into scannable sections. H2 headings often phrase a thesis or a question (e.g. *"It doesn't work for software."*, *"Separating Tasks Into 'To-Do' and 'To-Think'"*).
- Bullet lists for concrete items (steps, key facts, before/after).
- First person, conversational. Personal anecdote up front - a scene, a moment, a hook - before the point.
- Bold for emphasis on the key concept, not for decoration.
- Links inline; internal posts linked via Hugo's `{{< relref "/posts/YYYY/MM/slug/" >}}` shortcode with the full content path, not raw URLs. A bare slug like `{{< relref "polynesia" >}}` works only while the slug is unique across the site, so prefer the full path.
- End with a small takeaway or a call to reflection, not a hard sell.
- German posts follow the same structure, with gendered forms (`Entwickler:innen`, `Nutzer:innen`).
- **Launch posts ("Shipped")**: `2026/08/texttile` (`index.md` and `index.de.md`) is the reference for wording and structure when Klaus ships something. Follow it closely: open with the personal scene and the concrete pain, name what existing tools got wrong in one paragraph, then "So I built X" as the turn. Sections: *What it does* (or *What it does differently*) with a short bullet list and screenshots, *What it is not* (deliberately missing features, the "nothing left to take away" philosophy), *Why <tech>* in a few sentences, *Try it* with the install command or store link. Close with a question to the reader. Plain, concrete, no marketing adjectives.
- **Never use em dash (—, U+2014) or en dash (–, U+2013) in new posts.** Use a plain hyphen `-` with spaces around it, or restructure the sentence. This applies to both English and German posts. (Older posts still contain dashes; leave existing text alone unless the user asks for a cleanup.)

## Reviewing / revising a post

Whenever going through an article again (re-reading, revising, polishing, or on request from Klaus), always check for:
- **Correct, complete sentences** - no fragments left from an edit, no dangling clauses, subject and verb agree, punctuation closes cleanly.
- **Spelling and typos** - in both English and German. Check German umlauts (ä/ö/ü/ß) are correct and not mangled (e.g. no stray `ae`/`oe`/`ue` where the umlaut belongs).
- Consistency of tense and person within a paragraph.
- The dash rule above still holds.
- **Plain English pass**: run the `plain-english` skill in edit mode on the post (passive voice, abstract subjects, banned LLM vocabulary, hedge stacks, reflex lists).
- **Style comparison**: read the three most recent published posts under `content/posts/` (by date) and compare voice, paragraph length, use of lists, headings, and how own posts are linked. Align the new post to them. Report differences that are a judgment call instead of silently changing voice.

Do both of these every time, for every proofread, revision, or final pass before a post is done, without being asked.

- **Sync Speaking entries**: whenever you edit a post that is referenced on the Speaking page (in `content/snippets/reel.md`), update its entry in `content/snippets/reel.md` (title, URL, language) and `lastmod` in `content/pages/speaking/index.md` in the same task.

Fix what's clearly wrong. Flag anything ambiguous instead of silently rewriting voice.

## Common shortcodes

Defined in `layouts/shortcodes/`:
- `{{< youtube VIDEO_ID >}}` - embed YouTube
- `{{< pdf src="file.pdf" >}}` - embed a PDF viewer
- `{{< gallery "url1,thumb1|url2,thumb2" "extra-classes" >}}` - image gallery
- `{{% include file="content/snippets/cv.md" %}}` - include a snippet (note `%` for markdown-rendered includes)
- `{{< relref "/posts/YYYY/MM/slug/" >}}` - link to another post by content path

## Build / dev commands

- `make start` - run Hugo dev server + Tailwind watch (uses port 1313, which is reserved for Klaus)
- `make serve PORT=1314` - build `static/css/tailwind.css` and start Hugo dev server on a custom port (supports `BASE_URL=https://...` and `BIND=...`; always use this in worktrees and previews instead of raw `hugo server`)
- `make build` - build Tailwind CSS + production Hugo build (`HUGO_ENVIRONMENT=production hugo --minify`)
- `make watch` - Tailwind watch only
- `make tailwind-build` - minified Tailwind one-shot
- `hugo-install` / `tailwind-install` install shared binaries into `~/.local/bin` once per machine so worktrees reuse them without re-downloading.

## Conventions when adding a new post

1. Create folder `content/posts/YYYY/MM/slug/` for a post with a publish date, or `content/posts/draft/YYYY-slug/` with `draft: true` if it is not ready yet.
2. Put images in that same folder. Use `preview.jpg` or `preview.png` for the social card when possible.
   - **Any image referenced in a post must physically live inside that post's folder.** When an image comes from somewhere else (Downloads, the Obsidian vault, a slide export), copy the file into the post folder first, then reference it with a relative path. Never link to a file outside the folder.
3. Create `index.md` (English) and/or `index.de.md` (German). Do not create empty stubs for a language that isn't written.
4. Use the frontmatter shape above. Always quote the title. Categories is always a list with one entry.
5. Reference images with relative paths (`![alt](preview.jpg)`), internal posts with `{{< relref "/posts/YYYY/MM/slug/" >}}`.
6. Don't set `draft: false` unless there's a reason - absence is fine.
7. Before finishing, do the plain English pass and the style comparison from "Reviewing / revising a post".
8. Before a draft is published, check its title against `HEADLINE.md` and offer better variants if the title is only a label.
