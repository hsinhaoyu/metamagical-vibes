;;; (theme sicp) — a Haunt blog theme after the typesetting of the
;;; HTML edition of SICP 2e (sarabander.github.io/sicp).
;;;
;;; What the module gives you:
;;;
;;;   sicp-reader        Markdown reader: CommonMark, plus highlighted
;;;                      code blocks, [^n] footnotes, | tables |,
;;;                      ```math blocks and captioned figures, done at
;;;                      read time so the feed gets them too.
;;;   sicp-theme         Your site's settings: tagline, author, intro,
;;;                      nav links, footer.
;;;   sicp-blog          Builder: the home page (every post, by year),
;;;                      one page per post with newer/older links, and
;;;                      a page per tag plus a tag index.
;;;   sicp-page-template For Haunt's flat-pages builder (About, etc.).
;;;   without-drafts     Wraps a builder so it skips posts marked
;;;                      "draft: yes", unless HAUNT_DRAFTS is set.

(define-module (theme sicp)
  #:use-module (haunt artifact)
  #:use-module (haunt html)
  #:use-module (haunt post)
  #:use-module (haunt reader)
  #:use-module (haunt reader commonmark)
  #:use-module (haunt site)
  #:use-module (ice-9 match)
  #:use-module (ice-9 regex)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-9)
  #:use-module (srfi srfi-11)
  #:use-module (srfi srfi-19)
  #:use-module (syntax-highlight)
  #:use-module (syntax-highlight scheme)
  #:use-module (syntax-highlight lisp)
  #:use-module (syntax-highlight c)
  #:use-module (syntax-highlight css)
  #:use-module (syntax-highlight xml)
  #:export (sicp-reader
            sicp-theme
            sicp-blog
            sicp-page-template
            without-drafts))


;;; Settings

(define-record-type <sicp-theme>
  (make-sicp-theme tagline author intro nav footer post-prefix me analytics)
  sicp-theme?
  (tagline     theme-tagline)
  (author      theme-author)
  (me          theme-me)           ; your profile elsewhere, for rel="me"
  (analytics   theme-analytics)    ; Google Analytics ID, or #f
  (intro       theme-intro)          ; list of SXML nodes, or '()
  (nav         theme-nav)            ; ((label . url) ...)
  (footer      theme-footer)         ; list of SXML nodes
  (post-prefix theme-post-prefix))   ; posts live at /PREFIX/slug.html

(define* (sicp-theme #:key
                     (tagline #f)
                     (author #f)
                     (me #f)
                     (analytics #f)
                     (intro '())
                     (nav '(("Posts" . "/")
                            ("Tags"  . "/tags.html")
                            ("About" . "/about.html")
                            ("Feed"  . "/feed.xml")))
                     (footer '("Built with " (a (@ (href "https://dthompson.us/projects/haunt.html")) "Haunt")))
                     (post-prefix "posts"))
  (make-sicp-theme tagline author intro nav footer post-prefix me analytics))


;;; SXML helpers

(define (element? node)
  (and (pair? node) (symbol? (car node))))

(define (element-parts node)
  "Split NODE into its tag, attribute list and children."
  (match node
    ((tag ('@ attrs ...) children ...) (values tag attrs children))
    ((tag children ...) (values tag '() children))))

(define (rebuild tag attrs children)
  (if (null? attrs)
      `(,tag ,@children)
      `(,tag (@ ,@attrs) ,@children)))

(define (merge-strings nodes)
  "Join runs of adjacent strings; the CommonMark parser splits text at
every bracket, which hides [^1] from a simple search."
  (fold-right (lambda (node acc)
                (if (and (string? node) (pair? acc) (string? (car acc)))
                    (cons (string-append node (car acc)) (cdr acc))
                    (cons node acc)))
              '() nodes))

(define (node-text node)
  (cond ((string? node) node)
        ((element? node)
         (let-values (((tag attrs children) (element-parts node)))
           (string-concatenate (map node-text children))))
        (else "")))


;;; Code highlighting

(define %lexers
  `(("scheme" . ,lex-scheme) ("guile" . ,lex-scheme) ("racket" . ,lex-scheme)
    ("lisp" . ,lex-lisp) ("elisp" . ,lex-lisp) ("emacs-lisp" . ,lex-lisp)
    ("clojure" . ,lex-lisp)
    ("c" . ,lex-c) ("css" . ,lex-css)
    ("xml" . ,lex-xml) ("html" . ,lex-xml)))

(define %lisps '("scheme" "guile" "racket" "lisp" "elisp" "emacs-lisp" "clojure"))

(define (literal? str)
  (or (string->number str)
      (member str '("#t" "#f" "#true" "#false" "#nil" "nil" "t"))))

(define (retag-literals tree)
  "The lexers report numbers and booleans as plain symbols; tag them
so they can be coloured green like literals in the book."
  (match tree
    (('span ('@ ('class "syntax-symbol")) (? string? str))
     (if (literal? str) `(span (@ (class "syntax-number")) ,str) tree))
    ((items ...) (map retag-literals items))
    (other other)))

(define (string-split-lines str)
  (string-split (string-trim-right str #\newline) #\newline))

(define (highlight-code lang text)
  "Return SXML for TEXT in LANG.  In Lisp code, a line starting with
\"=> \" is a REPL result and is set in italics, as in the book."
  (let ((lexer (assoc-ref %lexers lang))
        (repl? (member lang %lisps)))
    (define (render-code lines)
      (if lexer
          (retag-literals (highlights->sxml (highlight lexer (string-join lines "\n"))))
          (list (string-join lines "\n"))))
    (define (result-line? line)
      (and repl? (string-prefix? "=> " line)))
    (let loop ((lines (string-split-lines text)) (out '()))
      (if (null? lines)
          (cdr (append-map (lambda (part) (cons "\n" part)) (reverse out)))
          (let-values (((run rest)
                        (if (result-line? (car lines))
                            (span result-line? lines)
                            (break result-line? lines))))
            (loop rest
                  (cons (if (result-line? (car run))
                            (cdr (append-map (lambda (line)
                                               `("\n" (span (@ (class "repl-result")) ,(substring line 3))))
                                             run))
                            (render-code run))
                        out)))))))

(define (highlight-blocks nodes)
  (map (lambda (node)
         (match node
           (('pre ('code ('@ ('class "language-math")) text ...))   ; typeset by /js/math.js
            `(pre (@ (class "math")) ,(string-concatenate (map node-text text))))
           (('pre ('code ('@ ('class (? (lambda (c) (string-prefix? "language-" c)) cls))) text ...))
            (let ((lang (string-downcase (substring cls 9))))
              `(div (@ (class "code"))
                    (pre (@ (class ,(string-append "src src-" lang)))
                         (code ,@(highlight-code lang (string-concatenate (map node-text text))))))))
           ((? element?)
            (let-values (((tag attrs children) (element-parts node)))
              (if (memq tag '(pre code))
                  node
                  (rebuild tag attrs (highlight-blocks children)))))
           (other other)))
       nodes))


;;; Footnotes:  text[^id]  …  [^id]: The note.

(define %fn-def (make-regexp "^\\[\\^([^]]+)\\]:[ \t]*"))
(define %fn-ref (make-regexp "\\[\\^([^]]+)\\]"))

(define (footnote-definition node)
  "If NODE is a paragraph defining a footnote, return (id . children)."
  (match node
    (('p first rest ...)
     (let* ((children (merge-strings (cons first rest)))
            (m (and (string? (car children)) (regexp-exec %fn-def (car children)))))
       (and m (cons (match:substring m 1)
                    (cons (match:suffix m) (cdr children))))))
    (_ #f)))

(define (footnotes nodes)
  (let* ((defs (filter-map footnote-definition nodes))
         (body (remove footnote-definition nodes))
         (order '()))                   ; ids in order of first reference
    (define (number-for id)
      (or (list-index (lambda (x) (string=? x id)) (reverse order))
          (begin (set! order (cons id order)) (- (length order) 1))))
    (define (split-refs str)
      (let loop ((start 0) (out '()))
        (let ((m (regexp-exec %fn-ref str start)))
          (cond ((not m) (reverse (cons (substring str start) out)))
                ((assoc (match:substring m 1) defs)
                 (let ((n (number->string (+ 1 (number-for (match:substring m 1))))))
                   (loop (match:end m)
                         (cons `(a (@ (class "footnote_link") (id ,(string-append "fnref-" n))
                                      (href ,(string-append "#fn-" n)))
                                   (sup ,n))
                               (cons (substring str start (match:start m)) out)))))
                (else   ; no such note: leave the text alone
                 (loop (match:end m) (cons (match:substring m 0)
                                           (cons (substring str start (match:start m)) out))))))))
    (define (walk nodes)
      (append-map (lambda (node)
                    (cond ((string? node) (split-refs node))
                          ((element? node)
                           (let-values (((tag attrs children) (element-parts node)))
                             (if (memq tag '(pre code))
                                 (list node)
                                 (list (rebuild tag attrs (walk (merge-strings children)))))))
                          (else (list node))))
                  nodes))
    (let ((body (walk body)))
      (if (null? order)
          body
          (append
           body
           `((div (@ (class "footnote"))
                  (hr)
                  (h4 (@ (class "footnotes-heading")) "Footnotes")
                  ,@(map (lambda (id i)
                           (let ((n (number->string i)))
                             `(div (@ (id ,(string-append "fn-" n)))
                                   (p (a (@ (class "footnote_backlink")
                                            (href ,(string-append "#fnref-" n)))
                                         (sup ,n))
                                      " "
                                      ,@(walk (assoc-ref defs id))))))
                         (reverse order)
                         (iota (length order) 1)))))))))


;;; Tables and figures.  A paragraph of | piped | rows, with a row of
;;; dashes under the headings, is a table; an image alone in a paragraph
;;; is a figure, and its title is the caption.

(define %table-rule (make-regexp "^[ \t]*\\|?[ \t:|-]*-[ \t:|-]*$"))

(define (split-nodes nodes ch)
  "Split a list of strings and elements at every CH in the strings."
  (let loop ((nodes (merge-strings nodes)) (part '()) (parts '()))
    (cond ((null? nodes) (reverse (cons (reverse part) parts)))
          ((and (string? (car nodes)) (string-index (car nodes) ch))
           => (lambda (i)
                (let ((str (car nodes)))
                  (loop (cons (substring str (+ i 1)) (cdr nodes))
                        '()
                        (cons (reverse (cons (substring str 0 i) part)) parts)))))
          (else (loop (cdr nodes) (cons (car nodes) part) parts)))))

(define (blank? nodes)
  (every (lambda (n) (and (string? n) (string-null? (string-trim-both n)))) nodes))

(define (table-cells line)
  "The cells of one | a | b | row, without the empty ends."
  (let* ((cells (split-nodes line #\|))
         (cells (if (blank? (car cells)) (cdr cells) cells)))
    (if (and (pair? cells) (blank? (last cells))) (drop-right cells 1) cells)))

(define (paragraph->table children)
  "Return SXML for a table if CHILDREN, a paragraph's contents, is one."
  (let ((lines (split-nodes children #\newline)))
    (define (row tag line)
      `(tr ,@(map (lambda (cell) `(,tag ,@cell)) (table-cells line))))
    (and (pair? (cdr lines))
         (every string? (cadr lines))
         (string-index (string-concatenate (cadr lines)) #\|)
         (regexp-exec %table-rule (string-concatenate (cadr lines)))
         `(table (thead ,(row 'th (car lines)))
                 (tbody ,@(map (lambda (line) (row 'td line)) (cddr lines)))))))

(define (image->figure attrs)
  (let ((title (assq-ref attrs 'title)))
    `(figure (img (@ ,@(remove (lambda (a) (eq? (car a) 'title)) attrs)))
             ,@(if title `((figcaption ,@title)) '()))))

(define (tables-and-figures nodes)
  (map (lambda (node)
         (match node
           (('p ('img ('@ attrs ...))) (image->figure attrs))
           (('p (? (lambda (c) (not (and (pair? c) (eq? (car c) '@))))
                   children) ...)
            (or (paragraph->table children) node))
           ((? element?)
            (let-values (((tag attrs children) (element-parts node)))
              (if (memq tag '(pre code))
                  node
                  (rebuild tag attrs (tables-and-figures children)))))
           (other other)))
       nodes))


;;; Typographer's quotes and dashes (CommonMark leaves them straight)

(define (smarten str prev)
  "Curl the quotes in STR and turn -- and --- into dashes.  PREV is the
character just before STR in the paragraph, or #f at its start."
  (define (opening? before after)
    (and (or (not before) (char-whitespace? before) (memv before '(#\( #\[ #\{ #\— #\–)))
         after (not (char-whitespace? after))))
  (let* ((str (regexp-substitute/global #f "---" str 'pre "—" 'post))
         (str (regexp-substitute/global #f "--" str 'pre "–" 'post))
         (n (string-length str)))
    (list->string
     (let loop ((i 0) (before prev) (out '()))
       (if (= i n)
           (reverse out)
           (let* ((c (string-ref str i))
                  (after (and (< (+ i 1) n) (string-ref str (+ i 1))))
                  (c* (case c
                        ((#\") (if (opening? before after) #\“ #\”))
                        ((#\') (if (opening? before after) #\‘ #\’))
                        (else c))))
             (loop (+ i 1) c (cons c* out))))))))

(define (smart-quotes nodes)
  (define prev #f)                      ; last character seen, across siblings
  (define (walk nodes)
    (map (lambda (node)
           (cond ((string? node)
                  (let ((out (smarten node prev)))
                    (unless (string-null? node)
                      (set! prev (string-ref node (- (string-length node) 1))))
                    out))
                 ((element? node)
                  (let-values (((tag attrs children) (element-parts node)))
                    (cond ((memq tag '(pre code))   ; code is left alone
                           (let ((text (node-text node)))
                             (unless (string-null? text)
                               (set! prev (string-ref text (- (string-length text) 1))))
                             node))
                          ((memq tag '(p li h1 h2 h3 h4 h5 h6 blockquote td th figcaption))
                           (set! prev #f)
                           (rebuild tag attrs (walk (merge-strings children))))
                          (else (rebuild tag attrs (walk (merge-strings children)))))))
                 (else node)))
         nodes))
  (walk nodes))


;;; Reader

(define sicp-reader
  (make-reader (reader-matcher commonmark-reader)
               (lambda (file)
                 (let-values (((metadata body) ((reader-proc commonmark-reader) file)))
                   (values metadata (smart-quotes (highlight-blocks (tables-and-figures (footnotes body)))))))))


;;; Page furniture

(define (has-math? node)
  (match node
    (('pre ('@ ('class "math")) . _) #t)
    ((? pair?) (or (has-math? (car node)) (has-math? (cdr node))))
    (_ #f)))

(define* (social-tags site title #:key path description image image-alt)
  "Tags that social networks read to build the preview of a shared link.
PATH and IMAGE are addresses within the site, like \"/images/x.jpg\"."
  (define (absolute path)
    (string-append (symbol->string (site-scheme site)) "://" (site-domain site) path))
  (define (og name content)
    `(meta (@ (property ,(string-append "og:" name)) (content ,content))))
  `(,(og "site_name" (site-title site))
    ,(og "title" (or title (site-title site)))
    ,(og "type" (if (and path (not (string=? path "/"))) "article" "website"))
    ,@(if path (list (og "url" (absolute path))) '())
    ,@(if description
          `((meta (@ (name "description") (content ,description)))
            ,(og "description" description))
          '())
    ,@(if image (list (og "image" (absolute image))) '())
    ,@(if (and image image-alt) (list (og "image:alt" image-alt)) '())
    (meta (@ (name "twitter:card")
             (content ,(if image "summary_large_image" "summary"))))))

(define* (layout cfg site title body #:key current path description image image-alt)
  `((doctype "html")
    (html (@ (lang "en"))
     (head
      (meta (@ (charset "utf-8")))
      (meta (@ (name "viewport") (content "width=device-width, initial-scale=1")))
      (title ,(if title
                  (string-append title " — " (site-title site))
                  (site-title site)))
      ,@(social-tags site title #:path path #:description description
                     #:image image #:image-alt image-alt)
      (link (@ (rel "preload") (href "/fonts/libertinus-serif-latin-400-normal.woff2")
               (as "font") (type "font/woff2") (crossorigin "anonymous")))
      (link (@ (rel "preload") (href "/fonts/libertinus-sans-latin-400-normal.woff2")
               (as "font") (type "font/woff2") (crossorigin "anonymous")))
      ,@(if (theme-me cfg) `((link (@ (rel "me") (href ,(theme-me cfg))))) '())
      (link (@ (rel "icon") (type "image/png") (href "/images/logo.png")))
      (link (@ (rel "stylesheet") (href "/css/fonts.css")))
      (link (@ (rel "stylesheet") (href "/css/sicp.css")))
      (link (@ (rel "alternate") (type "application/atom+xml")
               (title ,(site-title site)) (href "/feed.xml")))
      (script (@ (src "/js/footnotes.js") (defer "defer")) "")
      ,@(if (theme-analytics cfg)
            `((script (@ (src "/js/analytics.js") (defer "defer")
                         (data-id ,(theme-analytics cfg))
                         (data-host ,(site-domain site))) ""))
            '())
      ,@(if (has-math? body)            ; only pages with formulas load KaTeX
            '((link (@ (rel "stylesheet") (href "/katex/katex.min.css")))
              (script (@ (src "/katex/katex.min.js") (defer "defer")) "")
              (script (@ (src "/js/math.js") (defer "defer")) ""))
            '()))
     (body
      (header (@ (class "site-header"))
              (a (@ (class "site-title") (href "/"))
                 (img (@ (class "logo") (src "/images/logo.png") (alt ""))) ,(site-title site))
              (nav ,@(map (match-lambda
                            ((label . url)
                             `(a (@ (href ,url)
                                    ,@(if (equal? label current) '((aria-current "page")) '()))
                                 ,label)))
                          (theme-nav cfg))))
      (main ,@body)
      (footer (@ (class "site-footer"))
              (p ,@(theme-footer cfg)))))))

(define (title-of post)
  (smarten (or (post-ref post 'title) "Untitled") #f))

(define (post-url cfg site post)
  (string-append "/" (theme-post-prefix cfg) "/" (site-post-slug site post) ".html"))

(define (tag-url tag)
  (string-append "/tags/" tag ".html"))

(define (long-date date)
  (string-append (number->string (date-day date)) " " (date->string date "~B ~Y")))

(define (short-date date)
  (string-append (date->string date "~b") " " (number->string (date-day date))))

(define (tag-links tags)
  (cdr (append-map (lambda (tag) `(", " (a (@ (href ,(tag-url tag))) ,tag))) tags)))

(define (post-meta post)
  `(p (@ (class "post-meta"))
      (time (@ (datetime ,(date->string (post-date post) "~Y-~m-~d")))
            ,(long-date (post-date post)))
      ,@(if (null? (post-tags post))
            '()
            `((span (@ (class "sep")) "·") ,@(tag-links (post-tags post))))))

(define (post-list cfg site posts)
  "Posts grouped under their year, newest first, set like a book's contents."
  (define (year post) (date-year (post-date post)))
  (let loop ((posts posts) (groups '()))
    (if (null? posts)
        `(ul (@ (class "toc"))
             ,@(map (match-lambda
                      ((y . ps)
                       `(li (span (@ (class "year")) ,(number->string y))
                            (ul ,@(map (lambda (post)
                                         `(li (span (@ (class "num")) ,(short-date (post-date post)))
                                              (span (@ (class "entry"))
                                                    (a (@ (href ,(post-url cfg site post)))
                                                       ,(title-of post))
                                                    ,@(let ((s (post-ref post 'summary)))
                                                        (if s `((span (@ (class "summary")) ,(smarten s #f))) '())))))
                                       ps)))))
                    (reverse groups)))
        (let-values (((same rest) (span (lambda (p) (= (year p) (year (car posts)))) posts)))
          (loop rest (cons (cons (year (car posts)) same) groups))))))


;;; Pages

(define (post-page cfg site post newer older)
  (define (link label p)
    `(,label ": " (a (@ (href ,(post-url cfg site p)))
                     ,(title-of p))))
  (define dropcap? (not (member (post-ref post 'dropcap) '("no" "false" "off"))))
  `((article (@ (class "post"))
             (h1 (@ (class "post-title")) ,(title-of post))
             ,(post-meta post)
             (div (@ (class ,(if dropcap? "post-body lead" "post-body")))
                  ,@(post-sxml post)))
    (nav (@ (class "header bottom"))
         (p ,@(if newer (link "Newer" newer) '())
            ,@(if (and newer older) '(", ") '())
            ,@(if older (link "Older" older) '())
            "   [" (a (@ (href "/")) "All posts") "]"))))

(define (home-page cfg site posts)
  `((div (@ (class "titlepage"))
         (h1 (@ (class "titlefont")) ,(site-title site))
         ,@(if (theme-tagline cfg) `((p (@ (class "subtitle")) ,(theme-tagline cfg))) '())
         ,@(if (theme-author cfg) `((p (@ (class "author")) ,(theme-author cfg))) '())
         (p (@ (class "ornament")) "❦"))
    ,@(if (null? (theme-intro cfg)) '() `((div (@ (class "lead")) ,@(theme-intro cfg))))
    ,(post-list cfg site posts)))

(define (tag-page cfg site tag posts)
  `((h1 (@ (class "post-title")) "Posts tagged " (em ,tag))
    (p (@ (class "post-meta")) ,(number->string (length posts))
       ,(if (= 1 (length posts)) " post" " posts")
       (span (@ (class "sep")) "·") (a (@ (href "/tags.html")) "all tags"))
    ,(post-list cfg site posts)))

(define (tags-page cfg site groups)
  `((h1 (@ (class "post-title")) "Tags")
    (div (@ (class "index-entries"))
         ,@(map (match-lambda
                  ((tag . posts)
                   `(p (a (@ (href ,(tag-url tag))) ,tag) " "
                       (span (@ (class "count")) ,(number->string (length posts))))))
                (sort groups (lambda (a b) (string<? (car a) (car b))))))))


;;; Builders

(define (sicp-blog cfg)
  "Builder for the home page, every post, and the tag pages."
  (lambda (site posts)
    (define sorted (posts/reverse-chronological posts))
    (define groups (posts/group-by-tag sorted))
    (define (page file title body . opts)
      (serialized-artifact file (apply layout cfg site title body opts) sxml->html))
    (append
     (list (page "index.html" #f (home-page cfg site sorted) #:current "Posts"
                 #:path "/" #:description (theme-tagline cfg))
           (page "tags.html" "Tags" (tags-page cfg site groups) #:current "Tags"))
     (if (null? sorted) '() (map (lambda (post newer older)
            (page (string-append (theme-post-prefix cfg) "/" (site-post-slug site post) ".html")
                  (title-of post)
                  (post-page cfg site post newer older)
                  #:path (post-url cfg site post)
                  #:description (let ((s (post-ref post 'summary))) (and s (smarten s #f)))
                  #:image (post-ref post 'image)
                  #:image-alt (post-ref post 'image-alt)))
          sorted
          (cons #f (drop-right sorted 1))
          (append (drop sorted 1) '(#f))))
     (map (match-lambda
            ((tag . ps)
             (page (string-append "tags/" tag ".html") tag
                   (tag-page cfg site tag (posts/reverse-chronological ps))
                   #:current "Tags")))
          groups))))

(define (draft? post)
  (member (post-ref post 'draft) '("yes" "true" "on")))

(define (without-drafts builder)
  "Wrap BUILDER so that it never sees draft posts.  Setting the
environment variable HAUNT_DRAFTS (to anything) includes them, for previews."
  (lambda (site posts)
    (builder site (if (getenv "HAUNT_DRAFTS") posts (remove draft? posts)))))

(define (sicp-page-template cfg)
  "Template for Haunt's flat-pages builder."
  (lambda (site title body)
    (layout cfg site title
            `((article (@ (class "post"))
                       (h1 (@ (class "post-title")) ,title)
                       (div (@ (class "post-body lead")) ,@body)))
            #:current title)))
