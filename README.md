# Metamagical Vibes

A Haunt blog whose theme follows the typesetting of the online edition of
SICP: Libertinus Serif / Libertinus Sans / Inconsolata (open stand-ins for
Linux Libertine, Linux Biolinum and Inconsolata LGC), greyed parentheses,
drop caps, and pop-up footnotes.

    haunt build          # writes the site to ./site
    haunt serve --watch  # preview at http://localhost:8080, rebuilds on change

## Layout

    haunt.scm            site settings (title, tagline, nav, footer)
    theme/sicp.scm       the theme: reader, templates, builder
    posts/*.md           blog posts
    pages/*.md           standalone pages (about.md -> /about.html)
    assets/css/          sicp.css (the look), fonts.css (generated)
    assets/fonts/        web fonts, shipped with the site
    assets/js/           footnote pop-ups, math
    assets/katex/        KaTeX, for formulas
    assets/images/       figures
    assets/demos/        interactive pages that posts link to
    tools/fetch-fonts.py re-downloads fonts and regenerates fonts.css
    mock/                the original static mock-up, for reference

## Publishing

Commit, then run `tools/deploy.sh`. It builds without drafts, pushes to GitHub
and uploads `site/` to Azure Static Web Apps. It needs `az login` and Node.
`tools/deploy.sh --check` builds and checks without uploading anything.

## Writing a post

Name the file with the post's date, then words joined by underscores:
`posts/2026-12-31_my_new_post.md`. The name is only for sorting; the date shown
comes from the `date:` line, and the web address from the title.

```
title: Fixed Points, the Long Way Round
date: 2026-12-20 10:00
tags: scheme, numerics
summary: One line shown under the title on the home page (optional).
dropcap: no          (optional: turn off the drop cap)
draft: yes           (optional: leave the post out of the site)
image: /images/x.jpg (optional: preview picture when the post is shared; an
                     8-bit JPEG or PNG, 1200 x 630 pixels, not WebP or SVG)
image-alt: A cat.    (optional: describes that picture)
---

Text in Markdown.
```

### Before publishing: the sharing picture

Social networks show a picture with a shared link only if the post names one.
It is not picked up from the figures, so for every new post:

1. Make a 1200 x 630 JPEG. This fits a figure onto the page's background colour:

       magick figure.png -resize 1200x630 -background '#f8f8f8' -gravity center \
         -extent 1200x630 -strip -depth 8 -quality 88 assets/images/my-post-share.jpg

   Very wide figures come out tiny; crop them first.
2. Add these lines to the top of the post:

       summary: One line, shown as the description in the preview.
       image: /images/my-post-share.jpg
       image-alt: What the picture shows.

3. After deploying, check the link with https://www.linkedin.com/post-inspector/
   or https://developers.facebook.com/tools/debug/. This also refreshes an old
   preview. The theme writes the Open Graph tags (`og:image` and so on) itself.

### Features

- **Drafts**: a post marked `draft: yes` is left out of the home page, tags and
  feeds, and gets no page. Delete the line to publish it. To preview drafts, run
  `HAUNT_DRAFTS=1 haunt serve --watch`, then `haunt build` again before publishing.
- **Code**: fence it with a language — `scheme`, `guile`, `racket`, `lisp`,
  `elisp`, `clojure`, `c`, `css`, `xml`/`html` are coloured; others are plain.
- **REPL results**: in Lisp code, a line starting with `=> ` is shown as a
  result, in green italics, as in the book.
- **Footnotes**: `text[^name]` in the body, and `[^name]: The note.` as its
  own paragraph anywhere. Notes are numbered in order of first use.
- **Tables**: `| piped | rows |` with a `| --- | --- |` line under the headings.
- **Math**: a fenced block marked `math`, written in TeX, is set as a formula
  (by KaTeX, served from the site and loaded only on pages that need it).
- **Figures**: an image alone in its paragraph,
  `![description](/images/x.svg "The caption.")`, becomes a numbered figure.
  Add `#small` to the address (`/images/x.svg#small`) to show it smaller, or `#wide`
  to let it run past the text column (on a phone it then scrolls sideways).
- Quotes and `--` / `---` are turned into curly quotes and dashes (not in code).
