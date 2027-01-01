title: Building This Blog with Haunt
date: 2026-11-02 09:00
tags: haunt, guile
summary: A static site generator you configure in the same language you write about.
draft: yes
---

This site is built with Haunt, a static site generator written in Guile Scheme. The whole configuration is a Scheme program, which means the tool that builds these pages is the same kind of thing the pages are about.

A site is one call to `site`, with a list of *builders*. Each builder is just a procedure from the site and its posts to a list of pages:

```scheme
(site #:title "Parenthetical Remarks"
      #:domain "example.com"
      #:readers (list sicp-reader)
      #:builders (list (sicp-blog %theme)
                       (atom-feed #:blog-prefix "/posts")))
```

The theme's stylesheet is ordinary CSS. The code colours come straight from the online edition of SICP:

```css
.syntax-special { color: #4070a0; }  /* define, lambda, if */
.syntax-string  { color: #985098; }
.syntax-open,
.syntax-close   { color: #989898; }  /* parentheses, quietly grey */
```

Greying out the parentheses is the single best idea in the whole design. The structure of an expression is still there, but your eye goes to the words.[^lisp]

[^lisp]: People who say Lisp is "all parentheses" are reading the wrong ink.
