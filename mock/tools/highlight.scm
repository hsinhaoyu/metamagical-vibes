;; Read Scheme source on stdin, print highlighted HTML on stdout.
;; Uses the same library Haunt uses, then re-tags numbers and booleans
;; (which the lexer reports as plain symbols) so they can be coloured
;; like literals in SICP.  The same post-pass belongs in the Haunt theme.
(use-modules (syntax-highlight) (syntax-highlight scheme)
             (sxml simple) (ice-9 match) (ice-9 textual-ports))

(define (literal? s)
  (or (string->number s) (member s '("#t" "#f" "#true" "#false"))))

(define (retag tree)
  (match tree
    (('span ('@ ('class "syntax-symbol")) (? string? s))
     (if (literal? s)
         `(span (@ (class "syntax-number")) ,s)
         tree))
    ((items ...) (map retag items))
    (x x)))

(sxml->xml (retag (highlights->sxml (highlight lex-scheme (get-string-all (current-input-port))))))
