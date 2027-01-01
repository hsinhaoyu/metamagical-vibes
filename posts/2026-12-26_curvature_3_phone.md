title: A Curved Space You Can Hold in Your Hand
date: 2026-12-26 10:20
tags: mathematics, geometry
summary: All the ways to hold a phone form a curved three-dimensional space, and a Lie group.
draft: yes
---

> Part 3 of 4. Part 1: [From Gauss to the curvature tensor](/posts/from-gauss-to-the-curvature-tensor.html). Part 2: [The tensor of a sphere, in 2D and 3D](/posts/the-tensor-of-a-sphere-in-2d-and-3d.html). Part 4: [Curvature in Scheme](/posts/curvature-in-scheme-the-sphere-and-the-phone.html).

Part 2 ended with a 3D sphere. We worked out its Riemann tensor completely, but we could not see it, and it was fair to ask if anything real has that shape.

Something does, and you can explore it with your hands: the space of all the ways to hold a phone. We will measure its curvature, recognize its tensor, and then discover why it is so perfectly even. The answer comes from a different part of mathematics, the theory of **Lie groups**.

## A space that is not a place

Hold your phone in front of you. You can tip it, turn it, or roll it. Each way of holding it is called an **orientation**.

In Part 1, we met Riemann’s idea that a “space” need not be a place. It can be any collection where a few numbers tell you which member you have. So let us call each orientation of the phone a *point*. All the orientations together make a space.

How many dimensions does it have? You can tip, turn and roll, so it takes three numbers to say how the phone is held. It is a **3D space**.

To do geometry, we need two more things:

- **Distance.** The distance between two orientations is the smallest single turn that takes the phone from one to the other. We measure it as an angle.
- **Straight lines.** To go straight is to keep turning steadily about one fixed axis.

Already something is odd. Go straight for 360°, and you are back where you started. No flat, endless space behaves like that.

### A map of the space

Call one orientation **Start**: the phone upright, with the screen facing you. Every other orientation can be reached from Start by a single turn. To describe that turn, you need an axis, which is a direction, and an angle, which is a distance. So draw an arrow from a center, pointing along the axis, as long as the angle.

You never need more than 180°, because 200° one way is the same as 160° the other way. So all the arrows fit inside a solid ball. The center is Start, and the edge is every turn of 180°.

The ball is only a *map*. Like a flat map of the Earth, it bends distances, and its round outline is not the curvature. There is also a trick at the edge: turning 180° to the left or to the right leaves the phone the same. So opposite points on the edge are really one point. Go out through one side, and you come in through the other.

You can try this in the [interactive demonstration](/demos/phone.html). Drag the phone, and watch its point move through the ball.

## Feel the curvature

To find the curvature, we do what Gauss did in Part 1: draw a triangle from inside the space, and measure it. This triangle is made of turns.

Hold the phone at Start, upright with the screen facing you.

1. Tip the top away from you by 90°, until the phone lies flat with its screen up.
2. From there, go to “sideways” in one smooth turn. You are now holding the phone in landscape.
3. Turn it back upright, by 90°.

![A triangle of turns whose third side is too short.](/images/curvature-turns.svg "A triangle of turns whose third side is too short.")

Two sides of the triangle are 90° long, and they meet at a right angle, because tipping and rolling use perpendicular axes. In flat space, Pythagoras would then settle the third side:

> √(90² + 90²) = 127°

But the real turn from “flat” to “sideways” is only **120°**. The third side is too short.

The angles tell the same story. They are 90°, 54.7° and 54.7°, which make about **199.5°**. A flat triangle has 180°. There is Gauss’s extra angle, in the palm of your hand.

**The space of orientations is curved, in the same way as a globe.**

## One shape, one tensor

Our triangle measured the curvature of just one *sheet* in this space, the one made by tipping and rolling. As in Part 2, there are other sheets too, and together their numbers describe one shape. Let’s find its Riemann tensor.

### The basic arrows

An arrow in this space is a direction in which the phone can start to turn. There are three basic ones, at right angles to each other. We call them X, Y and Z:

| Arrow | Turn |
| --- | --- |
| X | tip |
| Y | turn left or right, like a revolving door |
| Z | roll, like a steering wheel |

### The curvature of each sheet

A pair of arrows picks out a sheet, so there are three basic sheets: XY, YZ and ZX. Measure turns in radians (1 radian is about 57°). For a small triangle on any of them, the extra angle divided by the area comes out as 1/4. That is Gauss’s number for every basic sheet.

Now build the matrix of sheets from Part 2, with one row and one column for each basic sheet:

```math
\begin{pmatrix} 1/4 & 0 & 0 \\ 0 & 1/4 & 0 \\ 0 & 0 & 1/4 \end{pmatrix}
```

### We have seen this before

The same number all along the diagonal, and zeros everywhere else: this is the matrix of the **3D sphere**. In Part 2 the number was 0.01, for a radius of 10. Here it is 1/4.

In index notation, it is the same formula once more, with K = 1/4:

```math
R_{\rho\sigma\mu\nu} = \tfrac{1}{4}\left(g_{\rho\mu}\,g_{\sigma\nu} - g_{\rho\nu}\,g_{\sigma\mu}\right)
```

For a sphere of radius *a*, K is 1/a². So a K of 1/4 means a radius of 2. **The space of all the ways to hold a phone is curved exactly like a 3D sphere of radius 2.** The ghost from Part 2 has been in your hand all along.

There is only one difference between the two, and it is the trick at the edge of the map. We will come back to it.

Why should it be so perfectly even? No one polished it. To find the reason, we need to look at the same space in another way.

## The same space as a Lie group

So far, we have thought of orientations as *points*. But each one is also something you can *do*: the turn that gets you there from Start.

Things you can do have an algebra:

- You can do one turn and then another. The result is again a turn.
- You can do nothing.
- You can undo any turn.

Mathematicians call such a collection a **group**.

Some groups come in separate steps. The turns that fit a square back onto itself are 90°, 180°, 270° and none at all, with nothing in between. But the phone can turn by *any* amount, and tiny turns add up smoothly to big ones. So its turns are a group and a smooth space at the same time. That is a **Lie group**, named after the Norwegian mathematician Sophus Lie (say “Lee”).

You already know some others:

| Lie group | Its shape | Does the order matter? |
| --- | --- | --- |
| Sliding across a floor | A flat plane | No |
| Turning a dial | A circle | No |
| Turning a phone | Curved like a 3D sphere | Yes |

Keep an eye on the last column. It will turn out to be the key to the curvature.

On a hillside, you can only stand at a point. In a Lie group, you can also *multiply* by it. That has a powerful effect on the geometry.

### Every point is like every other

Take our triangle of turns. Before you begin, hold the phone in some other way, and then make the same three turns. The sides are still 90°, 120° and 90°. The starting position made no difference.

This always works. A first turn carries the whole space along with it, and no distance changes. So any point can be moved to any other without disturbing the geometry.

**That is why the curvature is the same everywhere.** Find it at one point, and you know it at all of them. The group has done the polishing.

What about the different sheets? Turn your own head, and what was “tip” becomes “roll”. The space does not care which axis you call X, so no direction is special either.

## Where the curvature comes from

The group explains why the curvature is even. It also explains why there is any curvature at all.

### The order of turns matters

Hold the phone at Start. We will use two moves: *tip* the top away by 90°, and *roll* clockwise by 90°, as seen by you. The axes belong to you, not to the phone.

- **Tip, then roll.** The phone ends up standing on its long edge, with the screen facing right.
- **Roll, then tip.** The phone ends up lying flat, with the screen facing up.

![The same two turns, in a different order, end differently.](/images/curvature-order.svg "The same two turns, in a different order, end differently.")

The same two moves in a different order give a different result. Walking on a flat floor is not like that: 3 steps east and 4 north take you to the same place in either order.

### Measuring the difference

For tiny turns, there is an exact way to say how much the order matters. It is called the **bracket**. For our three basic arrows, it gives:

```math
[X,Y] = Z, \qquad [Y,Z] = X, \qquad [Z,X] = Y
```

The first one says that swapping a tiny X and a tiny Y leaves a small difference, and the difference is a turn of type Z. If the order did not matter, the brackets would all be zero.

The basic arrows, together with this bracket, are called the **Lie algebra** of the group. It is the group seen from very close to Start, where turns are tiny. It holds just three arrows and one rule for combining them, yet it is enough to tell us the curvature of the whole space.

### From the bracket to the tensor

Now comes the remarkable part. In this space, the Riemann tensor is made of brackets and nothing else:

```math
R(X,Y)\,W = -\tfrac14\,\big[[X,Y],\,W\big]
```

In words: choose the sheet made by X and Y, find how much their order matters, and let that act on the arrow W you are carrying.

Let’s try it. Take W to be X itself:

- &#91;X, Y\] = Z
- &#91;Z, X\] = Y
- So R(X, Y) X = −¼ Y

The carried arrow X is turned within the sheet, by an amount set by 1/4. That is Gauss’s number again, this time found by algebra alone, with no triangle.

**If the order of turns did not matter, the brackets would be zero, the tensor would be zero, and the space would be flat.** The curvature you felt in the triangle and the fact that turns do not commute are one and the same thing.

## The precise version

Here is how the same facts are stated in mathematics.

| In your hand | In mathematics |
| --- | --- |
| All the ways to hold a phone | The rotation group, SO(3) |
| One orientation | A 3 × 3 rotation matrix |
| Tip, turn, roll | A basis X, Y, Z of the Lie algebra so(3) |
| The smallest turn between two orientations | The distance given by the bi-invariant metric |
| A steady turn about one axis | A geodesic |

**The space.** SO(3) is the set of matrices that preserve lengths and angles and do not produce a mirror image:

```math
SO(3) = \{\,A : A^{T}A = I,\ \det A = 1\,\}
```

**The distance.** The smallest turn from A to B is:

```math
d(A,B) = \arccos\frac{\operatorname{tr}(A^{T}B) - 1}{2}
```

For “flat” and “sideways”, the trace is 0, which gives arccos(−1/2) = 120°.

**The sphere.** A turn by an angle θ about a unit axis **n** can be written as four numbers, called a unit quaternion:

```math
q = \left(\cos\tfrac{\theta}{2},\ \sin\tfrac{\theta}{2}\,\mathbf{n}\right)
```

The squares of these four numbers add up to 1. So q is a point at distance 1 from a center in *four* dimensions. That is just how Part 2 defined a 3D sphere, which mathematicians call the **3-sphere** and write as S³. (The θ/2 halves every distance, which is why its radius is 1 here and 2 when we measure by the turn itself.)

Now for the one difference. The quaternions q and −q describe the same turn. So opposite points of the 3-sphere are really one point:

```math
SO(3) \cong S^3/\{\pm1\}
```

This is the trick at the edge of our map. It also explains the 360°. The full way around a sphere of radius 2 is 4π radians, or 720°. But halfway around, you reach the opposite point, and that is where you started.

Remember the row of globes in Part 2, which grew to a biggest one and then shrank again. The solid ball on our map is the first half of that row, from you out to the biggest globe. There, opposite points are joined, and the second half is not needed. Up close, though, nothing is different. At every point, the curvature is that of the 3D sphere.

### A choice we made

Curvature belongs to a space together with its metric. We chose the most natural one, called **bi-invariant**, in which every axis counts the same.

A real phone is easier to spin about some axes than others. If we let the metric take account of that, the space becomes lopsided. Different sheets then have different curvatures, and the full tensor is needed. The straight lines of that lopsided space describe something you can see: a phone tumbling freely through the air.

## Every curved space contains these turns

The rotation group is not just one example of a curved space. It appears inside all of them.

Take any curved 3D space. Carry an arrow around a small loop, without twisting it, and it comes home turned. In Part 2, we wrote such a turn as a matrix, with zeros on the diagonal and opposite numbers across it. That matrix is a tiny rotation. In other words, it is a combination of our X, Y and Z.

So there is a new way to say what the Riemann tensor is:

> It is a machine that takes a small loop and gives back a tiny rotation.

This joins the two halves of our story. The *loop* belongs to geometry, and the *tiny rotation* belongs to the Lie algebra of the rotation group. The Riemann tensor is the bridge between them.

In general relativity, which we met at the end of Part 1, the bridge is the same, but the group is larger. In spacetime, an arrow can come home not only turned but also with a changed speed. Turns and changes of speed together form another Lie group, the **Lorentz group**.

Physicists later found that other groups can take its place. Carry a different kind of object around a loop, one that has its own way of turning, and you can describe electricity and magnetism, and the nuclear forces too. In each case, the force shows itself as a kind of curvature.

## Looking back

We started with Gauss, who measured triangles between mountain tops and gave each point of a surface one number. Riemann saw that in a bigger space, many such numbers describe one shape, and the tensor gave us a way to write that shape down. We worked it out for the globe, and it carried us without a hitch to a 3D sphere that we could not see. Then we found that sphere in the turning of a phone.

Through all of it, the question never changed: *go around a small loop, and see what has turned.*

## Read more

- [Curvature in Scheme: the sphere and the phone](/posts/curvature-in-scheme-the-sphere-and-the-phone.html): Part 4 of this series, where the computer works out everything in Parts 2 and 3
- [Curved space in your hand](/demos/phone.html): an interactive demonstration of the experiments in this article
