title: From Sphere to Saddle
date: 2027-01-01 12:00
tags: mathematics, geometry, art
summary: In Escher's Metamorphosis prints, the pattern changes. Here, the geometry does.
image: /images/from-sphere-to-saddle-share.jpg
image-alt: A strip of interlocking bats and angels, cut into two rows. It goes from large red creatures, through black, to small blue ones.
---

M. C. Escher was fascinated by non-Euclidean geometry. He drew one motif, interlocking angels and devils, on three kinds of surface: a flat plane, a sphere, and the hyperbolic plane, in *Circle Limit IV* (1960).

I thought it would be cool to show a single pattern on a surface whose Gaussian curvature changes continuously. The idea came from Escher's *Metamorphosis* woodcuts ([I](https://en.wikipedia.org/wiki/Metamorphosis_I), [II](https://en.wikipedia.org/wiki/Metamorphosis_II), [III](https://en.wikipedia.org/wiki/Metamorphosis_III)), long strips in which one pattern gradually morphs into another. In my version, the pattern stays the same. It's the geometry that changes.

![Three long strips tiled with bats and angels, lizards, and fish. The creatures are large on the left and become small and crowded on the right.](/images/curvature-strip-creatures.webp#wide "Three Escher-like patterns. The curvature α goes from 1 on the left (a sphere), through 0 (a flat plane), to −1 on the right (the hyperbolic plane).")

Here they are up close. The fish with the white lines are a nod to Escher's [*Circle Limit III*](https://en.wikipedia.org/wiki/Circle_Limit_III).

![Nine close-ups in a grid. Bats and angels, lizards, and fish, each shown at the sphere end, in the flat middle and at the hyperbolic end.](/images/curvature-strip-closeups.webp "Close-ups of the three strips, all at the same magnification.")

Plain triangles show what is going on. On the sphere, 10 triangles meet at a point. On the flat sheet there are 12, and on the saddle 14.

![A strip tiled with triangles, above a tiled sphere, a tiled flat sheet and a tiled saddle.](/images/curvature-strip-triangles.webp#wide "The same idea with triangles, and the three surfaces the strip passes through.")

Other patterns work too. In the honeycomb, for example, most cells have 5 sides on the left, 6 in the middle, and 7 on the right.

![Five strips, one above the other: a checkerboard, a honeycomb, plain triangles, triangles mixed with polygons, and wheels of triangles. Each goes from red on the left, through black, to blue on the right.](/images/curvature-strip-tilings.webp "Five simple patterns on the same kind of strip.")

## How can you tell?

At first glance, these are just complicated patterns. How do you know that the geometry is really different from one end to the other?

Count the triangles in a wheel. The corners that meet at the center always share 360°, so the more triangles there are, the sharper each one has to be. With 12 triangles, each corner is 30°. With 10 it is 36°, and with 14 it is about 26°.

The other two corners hardly change. They stay close to 60° and 90°. So the number of triangles in the wheel decides what the three angles add up to. With 12, the sum is 30° + 60° + 90° = 180°, just as we learned in school. But that rule only holds on a flat surface. With 10 triangles the sum is about 186°, which is only possible on something like a sphere. With 14 it is about 176°, which takes a saddle.

![Three triangles, each shown inside its tiling and then enlarged. Near the red end the angles are 45°, 60° and 90°. In the flat middle they are 30°, 60° and 90°. Near the blue end they are 22.5°, 60° and 90°.](/images/curvature-strip-corners.webp#small "The numbers in the circles count the triangles that meet at each corner. The angles add up to 195° on the sphere, 180° on the flat sheet, and 172.5° on the saddle.")

Figure 5 shows the same thing with wheels of 8, 12 and 16, where the difference is easier to see.

The white lines in the fish strip are another clue. Each one is very nearly a straight path on the surface, like the path of an ant that never turns left or right. On paper, two straight lines can cross only once. On the left, follow the line through the red fish and the one through the blue fish. They cross, drift apart, and then cross again, just as two great circles do on a globe. In the middle, lines in the same direction run side by side. On the right, they bend away from each other.

## A bit of history

The flat part is ancient. Euclid wrote down its rules around 300 BC. The sphere came a bit later. Greek astronomers needed it to map the sky, and around 100 AD [Menelaus](https://en.wikipedia.org/wiki/Menelaus_of_Alexandria) wrote a book about triangles on a sphere, whose angles add up to more than 180°.

The saddle is the most interesting part, because it took another 1,700 years. One of Euclid's rules says that through a point next to a line, there is exactly one parallel line. For centuries people tried to prove it from the other rules, and failed.

Gauss realized that you could drop the rule and still get a perfectly good [geometry](https://en.wikipedia.org/wiki/Hyperbolic_geometry). He told a few friends but never published it, because he was afraid of the uproar. The first to publish was [Nikolai Lobachevsky](https://en.wikipedia.org/wiki/Nikolai_Lobachevsky), in 1829, in a local journal in Kazan, Russia. [János Bolyai](https://en.wikipedia.org/wiki/J%C3%A1nos_Bolyai), a young Hungarian, found the same geometry on his own and published it in 1832. Hardly anyone noticed.

Gauss also gave us the α in my strips. In 1827 [he showed](https://en.wikipedia.org/wiki/Theorema_Egregium) that you can find the curvature of a surface just by measuring distances on it, without ever looking at it from outside. But it wasn't until 1868 that [Eugenio Beltrami](https://en.wikipedia.org/wiki/Eugenio_Beltrami) connected the two ideas: Lobachevsky's strange geometry is what you get on a surface with constant negative curvature, one that is [saddle-shaped everywhere](https://en.wikipedia.org/wiki/Pseudosphere).

## How it works

I didn't write the program myself, but I found the AI's solution very interesting. It never decides in advance how many triangles should meet at a point. The geometry decides.

It starts with a rule for measuring distance. Let *x* be the position along the center line of the strip, and *y* the distance from that line. The length *ds* of a small step is given by

```math
ds^2 = dy^2 + G^2\,dx^2,
\qquad
G = \begin{cases}
\cos(\sqrt{\alpha}\,y) & \alpha > 0 \\
1 & \alpha = 0 \\
\cosh(\sqrt{-\alpha}\,y) & \alpha < 0.
\end{cases}
```

These are the familiar metrics of the sphere, the plane and the hyperbolic plane. (The appendix explains where they come from.) The trick is to let α fall steadily from 1 to −1 along *x*, which joins all three into one surface.

Next, the program scatters dots on this surface, mostly at random, and pushes them apart until each has about the same area around it. Joining neighboring dots gives a net of triangles. A dot typically has 5 neighbors near the sphere end, 6 where the surface is flat, and 7 near the hyperbolic end, because there is more room around a point as the curvature falls. Cutting each triangle into six smaller ones doubles those numbers to the 10, 12 and 14 in Figure 3. A second optimization then nudges the corners to make the lines as straight as possible.

The creatures are built on nets made the same way. Each motif is drawn once, then bent to fit every tile. The bats and angels need four-sided tiles, so their net takes an extra step that merges the triangles in pairs.

Finally, the surface is flattened onto the page with a conformal map, which keeps angles true but not sizes. That is why the creatures on the right look so small near the edges. On the surface itself, they are about as big as the ones in the middle.

## The view from outside

So far, everything in this post could be worked out by an ant living on the strip. It can measure distances and angles, count triangles, and walk in straight lines, without ever knowing that there is an outside. This is called *intrinsic* geometry.

We can also ask how the surface sits in the 3D space around it. That is *extrinsic* geometry, and it's a different question. Roll a sheet of paper into a tube. To us it looks completely different, but the ant notices nothing. No distance along the paper has changed, and the angles of a triangle drawn on it still add up to 180°.

So what does my strip look like from outside?

![A checkered ribbon in space. The red end curls into a ball, the dark middle is a smooth band, and the blue end folds into large ruffles.](/images/curvature-strip-3d.webp "The whole strip of triangles as a surface in 3D space. The sphere end is red and the hyperbolic end is blue.")

To make this, the program started with a nearly flat sheet, built from a fine mesh. It slowly changed the length of every edge in the mesh to match the metric above, and let the sheet bend freely. Nobody told it to curl or ruffle. At the red end, the edges of the strip are shorter than its center line, which pulls it into a ball. At the blue end they are about 9 times as long, and the only way to fit in that much edge is to ruffle, like a lettuce leaf.

Nothing is flattened onto a page here, so the sizes are true as well as the angles. The tiny triangles on the right of the flat strip are back to their normal size.

This is not the only possible shape. A different start would give different ruffles, but all the distances would be the same. The ant couldn't tell.

## Appendix: where the metric comes from

The formula for *ds* above may look like it came out of nowhere. It's actually what is left of Gauss's general formula once you pick good coordinates and say what curvature you want.

Gauss's formula works for any surface, with any coordinates *x* and *y*:

```math
ds^2 = A\,dx^2 + 2B\,dx\,dy + C\,dy^2
```

*A*, *B* and *C* can change from point to point. (Gauss called them *E*, *F* and *G*, but I'm using *G* for something else.)

Now choose the coordinates to fit a strip. Draw a straight center line, and let *x* be the distance along it. From every point on the line, send an ant straight out at a right angle, and let *y* be the distance it has walked. Since *y* is a true distance, *C* = 1. Gauss also proved that the ants' paths stay perpendicular to the lines of constant *y*, however far they walk, so *B* = 0. Only *A* is left. Write it as *G*², and you get

```math
ds^2 = dy^2 + G^2\,dx^2.
```

*G* has a simple meaning. Two ants that start a tiny distance *dx* apart are *G dx* apart after walking a distance *y*.

Next comes the curvature. Gauss's theorem says that it can be worked out from the metric alone. In general the formula is a monster, but for this metric it's very short:

```math
\text{curvature} = -\frac{1}{G}\,\frac{\partial^2 G}{\partial y^2}
```

We want the curvature to be α, so

```math
\frac{\partial^2 G}{\partial y^2} = -\alpha\,G.
```

On the center line, *G* = 1, because *x* is a true distance there. The slope of *G* is 0, because the center line is straight. That is all we need to solve the equation:

- When α is positive, *G* is a cosine. The ants get closer together, like meridians leaving the equator.
- When α is 0, *G* stays 1. The ants stay side by side, and the metric is just Pythagoras.
- When α is negative, *G* is a cosh. The ants drift apart, faster and faster.

These are the three cases in the formula.

The best part is that the equation only involves changes along *y*. Each ant solves its own equation and doesn't care what α is for the others. So α can be different at every *x*, and the solution still works. That is why the trick of letting α fall along the strip is allowed. The curvature at every point is exactly the α we asked for, not an approximation.
