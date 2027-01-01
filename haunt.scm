;;; Site configuration.  Build with `haunt build`, preview with `haunt serve`.
(use-modules (haunt site)
             (haunt builder assets)
             (haunt builder atom)
             (haunt builder flat-pages)
             (theme sicp))

(define %theme
  (sicp-theme
   #:tagline "AI non-slop: generative AI used for interesting, meaningful stuff"
   #:author "Hsin-Hao Yu"
   #:me "https://mastodon.social/@hhyu"    ; lets Mastodon verify this site
   #:analytics "G-FWS768ZXQ4"              ; Google Analytics; #f turns it off
   #:intro '((p "Recreational and exploratory vibe coding, vibe mathing, and vibe
writing about math, physics, programming, and probably other topics.
The " (a (@ (href "/about.html")) "About page") " explains the idea behind this blog."))
   #:footer '("© Hsin-Hao Yu")))

(site #:title "Metamagical Vibes"
      #:domain "meta.hhyu.org"
      #:default-metadata '((author . "Hsin-Hao Yu"))
      #:readers (list sicp-reader)
      #:builders (list (without-drafts (sicp-blog %theme))
                       (flat-pages "pages" #:template (sicp-page-template %theme))
                       (without-drafts (atom-feed #:blog-prefix "/posts"))
                       (without-drafts (atom-feeds-by-tag #:blog-prefix "/posts"))
                       (static-directory "assets/css" "css")
                       (static-directory "assets/fonts" "fonts")
                       (static-directory "assets/js" "js")
                       (static-directory "assets/images" "images")
                       (static-directory "assets/katex" "katex")
                       (static-directory "assets/demos" "demos")))
