title: Curvature in Scheme: The Sphere and the Phone
date: 2026-12-26 10:30
tags: scheme, mathematics, geometry
summary: The whole story once more, with Scheme doing the algebra.
draft: yes
---

> Part 4 of 4. Part 1: [From Gauss to the curvature tensor](/posts/from-gauss-to-the-curvature-tensor.html). Part 2: [The tensor of a sphere, in 2D and 3D](/posts/the-tensor-of-a-sphere-in-2d-and-3d.html). Part 3: [A curved space you can hold in your hand](/posts/a-curved-space-you-can-hold-in-your-hand.html).

The first three parts told their story in the language of mathematics. This part tells it again in a language that runs.

Tensor calculus has a frightening reputation, and one reason is the bookkeeping. The Riemann tensor of a three-dimensional space has 81 entries. By hand, they take pages of algebra, and one lost minus sign ruins everything. But the bookkeeping is not the mathematics. A computer can do it, and then the ideas are left standing in plain view.

We use **Scmutils**, a library written by Gerald Sussman and Jack Wisdom at MIT for their book *Functional Differential Geometry*. It works with formulas and not only with numbers, and in it a tensor is just a procedure: you hand it arrows, and it answers.

We begin with the globe, move on to the 3D sphere, and end with the phone.

*Draft note: the replies shown here were worked out by hand and have not yet been checked by running the code. The real ones may be arranged a little differently.*

## How to read the code

- In Scheme, the operation comes first. `(+ 1 2)` means 1 + 2.
- `define` gives something a name.
- `up` bundles numbers together. `(up 3 4)` is the arrow with parts 3 and 4.
- `pe` means *print expression*. It simplifies an answer and shows it.
- The computer’s reply follows each expression, set in green italics.

## The globe

### Describe it

A point on a globe is named by two angles: `theta`, measured down from the North Pole, and `phi`, measured around.

```scheme
(define-coordinates (up theta phi) S2-spherical)
(define globe-basis (coordinate-system->basis S2-spherical))
```

Besides the two angles, this creates two arrows. `d/dtheta` is a step south, and `d/dphi` is a step east. It also creates two readers, `dtheta` and `dphi`, which tell how much of each step an arrow contains.

So far, we have only named the points. The geometry comes from the metric, Riemann’s rule for the length of a tiny step. For a sphere, the rule is:

```scheme
(define ((sphere radius) u v)
  (* (square radius)
     (+ (* (dtheta u) (dtheta v))
        (* (square (sin theta)) (dphi u) (dphi v)))))

(define globe (sphere 10))
```

`globe` is the metric of our 10 m globe. It takes two arrows and measures how much of one lies along the other. This is the only thing we tell the computer about the globe. We never say that it is curved.

### Stand somewhere

We need a place to stand, and arrows of a sensible length. We leave the two angles as letters, so the place could be almost anywhere.

```scheme
(define p ((point S2-spherical) (up 'theta0 'phi0)))

(define east  (* (/ 1 (* 10 (sin theta))) d/dphi))
(define north (* -1/10 d/dtheta))
```

The metric confirms that these are 1 m long and at right angles:

```scheme
(pe ((globe east east) p))
=> 1
(pe ((globe north north) p))
=> 1
(pe ((globe east north) p))
=> 0
```

### The Riemann tensor

Part 1 boiled curvature down to one question: *if I carry an arrow w around a small loop with sides u and v, how does it change?* Here is that question as a program.

```scheme
(define (curvature metric basis)
  (Riemann-curvature
    (covariant-derivative
      (Christoffel->Cartan
        (metric->Christoffel-2 metric basis)))))

(define ((change-around metric basis) u v w)
  (* -1 (((curvature metric basis) u v) w)))
```

The first procedure is a recipe, read from the inside out. From the rule for lengths, find how the grid directions turn from place to place (`metric->Christoffel-2`). Extend that to steps in any direction (`Christoffel->Cartan`). Use it to say what “carry without twisting” means (`covariant-derivative`). Then go around a loop (`Riemann-curvature`).

The second procedure puts the question in our own words. The −1 is the sign convention from Part 1.

Notice that nothing here mentions a globe. The same two procedures will serve us to the end of the article.

For the globe, we want answers in the form (east, north):

```scheme
(define globe-change (change-around globe globe-basis))

(define (east-north arrow)
  (pe (up ((globe arrow east) p)
          ((globe arrow north) p))))
```

### What it does to an arrow

Walk around a loop, first east and then north, carrying an arrow that points east:

```scheme
(east-north (globe-change east north east))
=> (up 0 1/100)
```

The arrow comes home tipped 0.01 toward north. **This is the first row of the table in Part 2, and nobody typed 0.01.** It came out of the rule for lengths. The reply does not mention `theta0` either: the answer is the same wherever we stand.

An arrow pointing north tips the other way:

```scheme
(east-north (globe-change east north north))
=> (up -1/100 0)
```

Walk around the loop backward, and the sign flips. Let both sides point the same way, and there is no loop, so nothing happens:

```scheme
(east-north (globe-change north east east))
=> (up 0 -1/100)
(east-north (globe-change east east north))
=> (up 0 0)
```

The arrow (3, 4) shows the scale-and-add rule at work:

```scheme
(east-north (globe-change east north (+ (* 3 east) (* 4 north))))
=> (up -1/25 3/100)
```

That is (−0.04, 0.03), as we found by hand.

### Gauss’s number

To get the curvature of a sheet, compare how far an arrow turns with the area of the loop. The bottom line of this procedure is that area, squared:

```scheme
(define (sheet metric basis u v)
  (/ (metric (((curvature metric basis) u v) v) u)
     (- (* (metric u u) (metric v v))
        (square (metric u v)))))

(pe ((sheet globe globe-basis east north) p))
=> 1/100
```

There is Gauss’s number for the globe. If we give the radius as a letter, the computer shows the law behind it:

```scheme
(pe ((sheet (sphere 'a) globe-basis d/dtheta d/dphi) p))
=> (/ 1 (expt a 2))
```

This is K = 1/a², for every sphere at once.

### The whole tensor in one line

Part 2 gave one rule for a sphere. The part of w along u is pushed toward v, and the part along v is pushed back, away from u. As a program:

```scheme
(define ((sphere-rule K metric) u v w)
  (* K (- (* (metric w u) v)
          (* (metric w v) u))))
```

Take three crooked arrows, and compare the rule with the full calculation:

```scheme
(define u1 (+ east (* 2 north)))
(define v1 (- (* 3 east) north))
(define w1 (+ (* 5 east) (* 7 north)))

(east-north (- (globe-change u1 v1 w1)
               ((sphere-rule 1/100 globe) u1 v1 w1)))
=> (up 0 0)
```

The difference is zero. The rule and the calculation agree.

## The 3D sphere

Now we go where no picture can follow. A point in the 3D sphere is named by three angles: how far `out` it is from us, and then `tilt` and `spin`, which say in which direction, just like the two angles on a globe.

```scheme
(define-coordinates (up out tilt spin) R3-rect)
(define space-basis (coordinate-system->basis R3-rect))
(define s ((point R3-rect) (up 'out0 'tilt0 'spin0)))
```

`R3-rect` only says that three plain numbers name a point. Once again, the geometry is in the metric:

```scheme
(define ((sphere-3d radius) u v)
  (* (square radius)
     (+ (* (dout u) (dout v))
        (* (square (sin out))
           (+ (* (dtilt u) (dtilt v))
              (* (square (sin tilt)) (dspin u) (dspin v)))))))

(define space (sphere-3d 10))
```

It can be read from Part 2. When we fly outward, we see bigger and bigger globes around us. The last two lines are the metric of such a globe. Its size is given by `(sin out)`, which grows until we are halfway and then shrinks again.

Here are three arrows of 1 m, at right angles to each other:

```scheme
(define e1 (* 1/10 d/dout))
(define e2 (* (/ 1 (* 10 (sin out))) d/dtilt))
(define e3 (* (/ 1 (* 10 (sin out) (sin tilt))) d/dspin))
```

### The same question

We already have the program. We only hand it a different metric.

```scheme
(define space-change (change-around space space-basis))

(define (in-space arrow)
  (pe (up ((space arrow e1) s)
          ((space arrow e2) s)
          ((space arrow e3) s))))
```

Walk around a loop with sides `e1` and `e2`, carrying each of the three arrows in turn:

```scheme
(in-space (space-change e1 e2 e1))
=> (up 0 1/100 0)
(in-space (space-change e1 e2 e2))
=> (up -1/100 0 0)
(in-space (space-change e1 e2 e3))
=> (up 0 0 0)
```

The first two replies are the globe’s. The third is what is new in three dimensions: `e3` is the axis of the turn, so it does not move.

### Every sheet

The three basic sheets, and then a tilted one:

```scheme
(pe ((sheet space space-basis e1 e2) s))
=> 1/100
(pe ((sheet space space-basis e2 e3) s))
=> 1/100
(pe ((sheet space space-basis e3 e1) s))
=> 1/100

(pe ((sheet space space-basis (+ e1 e3) (- e2 e3)) s))
=> 1/100
```

This is the 3 × 3 matrix of Part 2, with 0.01 all along its diagonal. No sheet is special.

### The same rule

Part 2 said that the formula for the 3D sphere is the globe’s formula, letter for letter. In Scheme, that is literally true. We reuse `sphere-rule` without touching it:

```scheme
(define u2 (+ e1 (* 2 e2)))
(define v2 (- e3 e1))
(define w2 (+ e1 e2 (* 4 e3)))

(in-space (- (space-change u2 v2 w2)
             ((sphere-rule 1/100 space) u2 v2 w2)))
=> (up 0 0 0)
```

We wrote these programs for a globe. They have just worked out the curvature of a space that nobody can see, and they did not notice the difference.

## The phone

For the two spheres, we had to supply the metric. For the phone, we will not even do that. We will describe how a phone turns, and the metric will come out by itself.

### Three turns

To say how a phone is held, fix three arrows to it.

![Three arrows fixed to the phone say how it is held. The numbers are (right, up, toward you).](/images/curvature-marks.svg "Three arrows fixed to the phone say how it is held. The numbers are (right, up, toward you).")

```scheme
(define right  (up 1 0 0))
(define top    (up 0 1 0))
(define screen (up 0 0 1))
```

Each basic turn is a procedure that takes an arrow and returns the turned arrow. *Tip* sends the top away from you. *Turn* swings the phone like a revolving door. *Roll* goes clockwise, like a steering wheel.

```scheme
(define ((tip-by a) q)
  (let ((x (ref q 0)) (y (ref q 1)) (z (ref q 2)))
    (up x
        (+ (* (cos a) y) (* (sin a) z))
        (- (* (cos a) z) (* (sin a) y)))))

(define ((turn-by b) q)
  (let ((x (ref q 0)) (y (ref q 1)) (z (ref q 2)))
    (up (- (* (cos b) x) (* (sin b) z))
        y
        (+ (* (sin b) x) (* (cos b) z)))))

(define ((roll-by c) q)
  (let ((x (ref q 0)) (y (ref q 1)) (z (ref q 2)))
    (up (+ (* (cos c) x) (* (sin c) y))
        (- (* (cos c) y) (* (sin c) x))
        z)))
```

This is school trigonometry, and everything else will follow from it. For example, here is where the top of the phone points after a tip by an angle `a`:

```scheme
(pe ((tip-by 'a) top))
=> (up 0 (cos a) (* -1 (sin a)))
```

At 0° this is (0, 1, 0), straight up. At 90° it is (0, 0, −1), pointing directly away from you.

### The triangle

In Part 3, we measured a triangle of turns. The distance between two positions is the smallest single turn from one to the other. It can be found by comparing where the three arrows point:

```scheme
(define (dot3 p q)
  (+ (* (ref p 0) (ref q 0))
     (* (ref p 1) (ref q 1))
     (* (ref p 2) (ref q 2))))

(define (degrees d) (/ (* d :pi) 180))
(define (in-degrees x)              ; to one decimal place
  (/ (round (* x (/ 1800 :pi))) 10))

(define (distance P Q)
  (let ((sum (+ (dot3 (P right)  (Q right))
                (dot3 (P top)    (Q top))
                (dot3 (P screen) (Q screen)))))
    (in-degrees (acos (/ (- sum 1) 2)))))

(define (start q) q)
(define flat     (tip-by  (degrees 90)))
(define sideways (roll-by (degrees 90)))
```

The two sides that meet at a right angle are 90° long. Pythagoras would make the third side 127.3°.

```scheme
(distance start flat)
=> 90.
(distance start sideways)
=> 90.
(distance flat sideways)
=> 120.
```

The third side is too short, so the space of turns is curved.

The order of turns matters as well. `compose` does one turn after another, and the last one written happens first:

```scheme
(distance (compose sideways flat)      ; tip, then roll
          (compose flat sideways))     ; roll, then tip
=> 120.
```

The same two turns in a different order end 120° apart. We will meet this fact again.

### The phone supplies its own metric

Every position can be reached by a tip, then a turn, then a roll. So three numbers name each point:

```scheme
(define-coordinates (up tip turn roll) R3-rect)
(define phone-basis (coordinate-system->basis R3-rect))
(define h ((point R3-rect) (up 'a 'b 'c)))
```

Now turn the phone by a tiny amount. The ends of its three arrows move, and the further they move, the bigger the turn. That is a rule for the length of a tiny step, which is all a metric is.

```scheme
; where a mark points when the phone is held at m
(define ((mark q) m)
  ((compose (roll-by (roll m)) (turn-by (turn m)) (tip-by (tip m))) q))

; compare how two tiny turns move the marks
(define ((phone-from-marks u v) m)
  (define (motion step q) ((step (mark q)) m))
  (* 1/2
     (+ (dot3 (motion u right)  (motion v right))
        (dot3 (motion u top)    (motion v top))
        (dot3 (motion u screen) (motion v screen)))))
```

The three basic steps all have length 1:

```scheme
(pe ((phone-from-marks d/dtip d/dtip) h))
=> 1
(pe ((phone-from-marks d/dturn d/dturn) h))
=> 1
(pe ((phone-from-marks d/droll d/droll) h))
=> 1
```

So far, this looks like flat space. The angles between the steps tell a different story:

```scheme
(pe ((phone-from-marks d/dtip d/dturn) h))
=> 0
(pe ((phone-from-marks d/dturn d/droll) h))
=> 0
(pe ((phone-from-marks d/dtip d/droll) h))
=> (sin b)
```

Tipping and rolling are at right angles only when `b`, the amount of turn, is zero. As the phone turns, they lean toward each other, and at 90° they become the same motion. Pilots and animators know this as *gimbal lock*.

These six replies are the whole metric. Written out neatly:

```scheme
(define (phone u v)
  (+ (* (dtip u) (dtip v))
     (* (dturn u) (dturn v))
     (* (droll u) (droll v))
     (* (sin turn)
        (+ (* (dtip u) (droll v))
           (* (droll u) (dtip v))))))
```

Without the last term, this would be Pythagoras.

### The same question, once more

Our programs are waiting. The three basic sheets, and a tilted one:

```scheme
(pe ((sheet phone phone-basis d/dtip d/dturn) h))
=> 1/4
(pe ((sheet phone phone-basis d/dturn d/droll) h))
=> 1/4
(pe ((sheet phone phone-basis d/droll d/dtip) h))
=> 1/4

(pe ((sheet phone phone-basis
            (+ d/dtip (* 2 d/dturn))
            (- d/droll d/dturn))
     h))
=> 1/4
```

The letters `a`, `b` and `c` have disappeared. The curvature is 1/4 for every sheet, in every position of the phone.

We have seen a space like that. A 3D sphere of radius 2 should give the same number, and it does:

```scheme
(pe ((sheet (sphere-3d 2) space-basis d/dout d/dtilt) s))
=> 1/4
```

**The space of all the ways to hold a phone is curved like a 3D sphere.** In Part 3 we recognized it by its matrix. Here, two programs that know nothing of each other return the same answer. The rule for spheres agrees as well:

```scheme
(define phone-change (change-around phone phone-basis))

(define (compare V W)              ; the difference between two arrows
  (pe (up (((- V W) tip) h)
          (((- V W) turn) h)
          (((- V W) roll) h))))

(compare (phone-change d/dtip d/droll d/dturn)
         ((sphere-rule 1/4 phone) d/dtip d/droll d/dturn))
=> (up 0 0 0)
(compare (phone-change d/dtip d/droll d/dtip)
         ((sphere-rule 1/4 phone) d/dtip d/droll d/dtip))
=> (up 0 0 0)
```

### Where the curvature lives

Because the metric is just a program, we can change it and watch what happens. Take away the term with `(sin turn)`:

```scheme
(define (plain u v)
  (+ (* (dtip u) (dtip v))
     (* (dturn u) (dturn v))
     (* (droll u) (droll v))))

(pe ((sheet plain phone-basis d/dtip d/droll) h))
=> 0
```

The curvature vanishes. All of it lived in that one term.

Now put the lean back, but freeze it at a fixed amount:

```scheme
(define (skewed u v)
  (+ (plain u v)
     (* 1/2 (+ (* (dtip u) (droll v))
               (* (droll u) (dtip v))))))

(pe ((sheet skewed phone-basis d/dtip d/droll) h))
=> 0
```

Still flat. A crooked grid does not make a curved space. What matters is how the lean *changes* from place to place.

Last, a lopsided space, in which turning and rolling behave like the two angles on a globe, while tipping is perfectly ordinary:

```scheme
(define (lopsided u v)
  (+ (* (dtip u) (dtip v))
     (* (dturn u) (dturn v))
     (* (square (sin turn)) (droll u) (droll v))))

(pe ((sheet lopsided phone-basis d/dturn d/droll) h))
=> 1
(pe ((sheet lopsided phone-basis d/dtip d/dturn) h))
=> 0
(pe ((sheet lopsided phone-basis (+ d/dtip d/dturn) d/droll) h))
=> 1/2
```

One sheet is curved, one is flat, and the one halfway between them gives a half. Here a single number is not enough. But the numbers are not unrelated either: they are views of one shape, and the tensor is that shape.

## The Lie group

Part 3 claimed that the phone’s space is curved *because* the order of turns matters. This can be computed, too.

### Three better arrows

We need X, Y and Z: tiny turns about *your* axes, however the phone happens to be held. Roll comes last, so Z is simply `d/droll`. The others are combinations:

```scheme
(define X
  (+ (* (/ (cos roll) (cos turn)) d/dtip)
     (* (sin roll) d/dturn)
     (* -1 (/ (* (sin turn) (cos roll)) (cos turn)) d/droll)))

(define Y
  (+ (* -1 (/ (sin roll) (cos turn)) d/dtip)
     (* (cos roll) d/dturn)
     (* (/ (* (sin turn) (sin roll)) (cos turn)) d/droll)))

(define Z d/droll)
```

These look awkward, but the computer can vouch for them. A tiny tip about your axis moves an arrow (x, y, z) by (0, z, −y). Here is the difference between that and what X does to the top of the phone:

```scheme
(define (tiny-tip q) (up 0 (ref q 2) (* -1 (ref q 1))))

(pe (- ((X (mark top)) h)
       (tiny-tip ((mark top) h))))
=> (up 0 0 0)
```

X really is a tiny tip. The new arrows also have length 1 and stand at right angles, in every position:

```scheme
(pe ((phone X X) h))
=> 1
(pe ((phone X Y) h))
=> 0
```

### The bracket

For tiny turns, the difference between the two orders is the bracket, which Scmutils calls the `commutator`. Three zeros mean that two arrows are the same:

```scheme
(compare (commutator X Y) Z)
=> (up 0 0 0)
(compare (commutator Y Z) X)
=> (up 0 0 0)
(compare (commutator Z X) Y)
=> (up 0 0 0)
```

Swap a tiny tip and a tiny turn, and what is left over is a tiny roll. These three lines are the whole Lie algebra of Part 3: \[X, Y\] = Z, \[Y, Z\] = X, \[Z, X\] = Y.

### Geometry meets algebra

Part 3 ended its argument with this equation:

```math
R(X,Y)\,W = -\tfrac14\,\big[[X,Y],\,W\big]
```

The left side is geometry: carry W around a loop. The right side is algebra: how much the order of turns matters. We have a program for each side. Since \[X, Y\] = Z, we can write the right side with Z:

```scheme
(define R (curvature phone phone-basis))

(compare ((R X Y) X) (* -1/4 (commutator Z X)))
=> (up 0 0 0)
(compare ((R X Y) Y) (* -1/4 (commutator Z Y)))
=> (up 0 0 0)
(compare ((R X Y) Z) (* -1/4 (commutator Z Z)))
=> (up 0 0 0)
```

The two sides agree for every basic arrow. In the last line, both are zero, because Z is the axis of the turn.

The left side was computed from lengths, and the right side from the order of turns. **That they are equal is the discovery of Part 3, and here it is as three lines of zeros.**

## What the programs show

Three spaces went through the same few programs:

| Space | What we supplied | Gauss’s number for every sheet |
| --- | --- | --- |
| Globe, radius 10 | its metric | 1/100 |
| 3D sphere, radius 10 | its metric | 1/100 |
| Phone | how a phone turns | 1/4 |

`curvature`, `change-around` and `sheet` are only a few lines each, and they never changed. They work for any metric in any number of dimensions. This is what it means to say that the Riemann tensor is *one* idea.

The notation of tensors can make that idea hard to see, because so much of it is bookkeeping. A program does the bookkeeping out of sight. What is left is what Riemann described in 1854: give a rule for tiny lengths, choose a sheet, and find out how it curves.

## Where the code runs

The code is written for Scmutils on MIT Scheme. Both are free, and MIT has an [installation page](https://groups.csail.mit.edu/mac/users/gjs/6946/installation.html). The older version of Scmutils for Guile uses different names for some of the procedures.

The experiments with the phone can also be seen in motion, without any code, in [Curved space in your hand](/demos/phone.html).
