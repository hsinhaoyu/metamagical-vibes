title: Fixed Points, the Long Way Round
date: 2026-12-20 10:00
tags: scheme, numerics
summary: Square roots, the golden ratio and cos y = y are all one procedure wearing different hats.
draft: yes
---

Every few months I rediscover the same small idea and feel clever about it all over again: a great many numerical procedures are really one procedure wearing different hats. Square roots, cube roots, the golden ratio, the solution of *cos y = y* — each of them is a *fixed point* of some function, and once we can find fixed points in general we can find all of these in particular.

A number *x* is a fixed point of a function *f* if *f(x) = x*. For some functions we can find one by starting with a guess and applying *f* over and over until the value stops changing.[^calc]

## A general procedure

The procedure `fixed-point` takes a function and an initial guess, and keeps applying the function until two successive values are within some `tolerance` of each other:

```scheme
(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (let ((next (f guess)))
      (if (close-enough? guess next)
          next
          (try next))))
  (try first-guess))
```

Notice that `try` calls itself in tail position, so although it is written recursively, it runs as a loop: it needs no more space on the hundredth guess than on the first. Let us try it on the cosine function:

```scheme
(fixed-point cos 1.0)
=> .7390822985224023
```

## When the guesses won't settle

The square root of *x* is a fixed point of *y ↦ x/y*, but the obvious attempt never converges. Starting from a guess *y*, the next guess is *x/y*, and the one after that is *y* again: the guesses swing back and forth forever.

The cure is to stop them swinging so far, by averaging each guess with the previous one. This trick is called *average damping*, and it is worth naming, because it is just a procedure that transforms procedures:

```scheme
(define (average a b) (/ (+ a b) 2))

;; average-damp : (number -> number) -> (number -> number)
(define (average-damp f)
  (lambda (x) (average x (f x))))

(define (sqrt x)
  (fixed-point (average-damp (lambda (y) (/ x y)))
               1.0))

(sqrt 2)
=> 1.4142135623746899
```

Nothing in the language treats `average-damp` as special. Procedures are values: they can be passed in and handed back like any number.[^first-class]

> Once a pattern has a name, it is a thing we can think about, reuse, and combine with other things.

- `fixed-point` turns "find where *f* stops moving" into one reusable procedure.
- `average-damp` is a procedure that returns a procedure.
- Square roots, φ and Newton's method all fall out of these two pieces.

[^calc]: Put a calculator in radian mode and press the cos key over and over. Whatever you started with, the display soon settles on the same value.

[^first-class]: Languages that let procedures be named, passed, returned and stored are said to treat them as *first-class*. Lisp has done so from the start.
