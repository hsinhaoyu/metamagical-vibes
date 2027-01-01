title: The Tensor of a Sphere, in 2D and 3D
date: 2026-12-26 10:10
tags: mathematics, geometry
summary: The Riemann tensor of a globe, number by number, and of a sphere that nobody can see.
draft: yes
---

> Part 2 of 4. Part 1: [From Gauss to the curvature tensor](/posts/from-gauss-to-the-curvature-tensor.html). Part 3: [A curved space you can hold in your hand](/posts/a-curved-space-you-can-hold-in-your-hand.html). Part 4: [Curvature in Scheme](/posts/curvature-in-scheme-the-sphere-and-the-phone.html).

Part 1 followed an idea. Gauss gave each point of a surface one number. Riemann saw that in a bigger space, every *sheet* through a point has its own number, and that all these numbers describe one shape. The Riemann tensor is that shape, written down.

Now we make it concrete. We will work out the tensor of an ordinary globe, entry by entry. Then we will take the same tensor into three dimensions, to a sphere that nobody can see.

## The 2D sphere

Take the globe from Part 1, with a radius of 10 m. An ordinary sphere is called a *2D* sphere, because you need two numbers to say where you are on its surface. Gauss’s number for it is K = 1/10² = 0.01.

### What it does to an arrow

Ask the question from Part 1: carry an arrow **w** around a small loop with sides **u** and **v**. How does it change?

Use two basic arrows, 1 m east and 1 m north. Try every combination of loop and carried arrow, and write down the change:

| u | v | w | Change (east, north) |
| --- | --- | --- | --- |
| east | north | east | (0, 0.01) |
| east | north | north | (−0.01, 0) |
| north | east | east | (0, −0.01) |
| north | east | north | (0.01, 0) |
| east | east | either | (0, 0) |
| north | north | either | (0, 0) |

Row 1 says that an east arrow tips a little toward north. Row 2 says that a north arrow tips a little toward west. So the whole arrow turns, like the hand of a clock running backward.

In rows 3 and 4, we walk around the loop the other way, and the turn is reversed. In the last two rows, both sides point the same way. There is no loop, so nothing happens.

Take the first two rows, and write their answers as the columns of a matrix. Now you can see the turn at a glance:

```math
\begin{pmatrix} 0 & -0.01 \\ 0.01 & 0 \end{pmatrix}
```

This pattern, with zeros on the diagonal and opposite numbers across it, is the mark of a **small rotation**. Here the rotation is 0.01 radians.

### All sixteen entries

In Part 1, the tensor was written as R with four small letters. On the globe, each letter can be E (east) or N (north). That makes 2 × 2 × 2 × 2 = 16 entries. Here they all are, arranged as a grid of small matrices:

```math
\begin{array}{c|cc} & v=\text{E} & v=\text{N} \\ \hline u=\text{E} & \begin{pmatrix} 0 & 0 \\ 0 & 0 \end{pmatrix} & \begin{pmatrix} 0 & 0.01 \\ -0.01 & 0 \end{pmatrix} \\[1.2em] u=\text{N} & \begin{pmatrix} 0 & -0.01 \\ 0.01 & 0 \end{pmatrix} & \begin{pmatrix} 0 & 0 \\ 0 & 0 \end{pmatrix} \end{array}
```

The outer grid chooses the loop. Inside each small matrix, the column says which arrow you carry, and the row says which part of the answer you read, always in the order east, north.

**This is the whole Riemann tensor of the globe.** Twelve of its numbers are zero, and the other four are 0.01 or −0.01. The signs are opposite to those in our table because of the minus sign in Part 1’s formula, which is only a convention.

So the picture reads: *choose a loop, and get back the small turn that it causes.*

### The formula, with numbers in it

Part 1 gave a formula for the change in w:

```math
\text{change in } w^{\rho} \;=\; -\,R^{\rho}{}_{\sigma\mu\nu}\; w^{\sigma}\, u^{\mu}\, v^{\nu}
```

Let u be east, let v be north, and carry the arrow w = (3, 4), which is 3 east and 4 north. The letters μ and ν pick the loop, which is the matrix in the top right corner. For the north part of the change, take the row for north, multiply it by w, add, and apply the minus sign. For the east part, do the same with the row for east:

```math
\begin{aligned} \text{north:}\quad & -\left(-0.01 \times 3 + 0 \times 4\right) = 0.03 \\ \text{east:}\quad & -\left(0 \times 3 + 0.01 \times 4\right) = -0.04 \end{aligned}
```

The arrow changes by (−0.04, 0.03). That is all the formula ever does. It picks a matrix, multiplies it by an arrow, and adds.

### The rule behind it

Sixteen numbers, but only one idea. A single sentence covers them all:

> The part of w along u is pushed toward v. The part of w along v is pushed back, away from u. The size of the push is K.

Take the arrow (3, 4) once more. The 3 gives a push of 0.03 toward north, and the 4 gives a push of 0.04 toward west. The change is (−0.04, 0.03), as before, and this time we needed no matrix.

In index notation, the same sentence looks like this:

```math
R_{\rho\sigma\mu\nu} = K\left(g_{\rho\mu}\,g_{\sigma\nu} - g_{\rho\nu}\,g_{\sigma\mu}\right)
```

The two terms are the two pushes. The letter g is the metric, Riemann’s rule for the length of a tiny step. It also measures how much of one arrow lies along another, which is just what our sentence needs. So the formula says: *Gauss’s number, together with the rule for measuring lengths.*

### The shape itself

The rotation matrix shows what the curvature *does* to an arrow. We can also ask what the curvature *is*, sheet by sheet. Make a matrix with one row and one column for each basic sheet.

A surface has only one sheet, east–north. So this matrix has a single entry:

```math
\begin{pmatrix} 0.01 \end{pmatrix}
```

That is the whole shape: Gauss’s number, alone. It looks almost silly to put one number in a matrix. But the matrix is ready to grow, and now we need it to.

## What is a 3D sphere?

Spheres come in a family. Each one is made of all the points at the same distance from a center:

| Sphere | Its center lies in | You can move in |
| --- | --- | --- |
| Circle | a 2D plane | 1 dimension |
| Globe | 3D space | 2 dimensions |
| **3D sphere** | 4D space | **3 dimensions** |

We cannot picture four dimensions, so we cannot see a 3D sphere from outside. But Gauss’s ant couldn’t see its globe from outside, either. Like the ant, we can live inside and look around.

### First, the ant

The ant stands at the North Pole and draws bigger and bigger circles around itself. At first they grow. But they grow more slowly than on flat ground, and the equator is the largest of all. Beyond it, the circles *shrink*, until the last one closes up at the South Pole.

### Now, us

You float in a 3D sphere with a radius of 10 m. Around you, mark every point that is 5 m away. This time the points form not a circle but a globe. Do it again at 10 m, and further out.

![Flying out through a 3D sphere of radius 10 m. Each globe is every point at that distance from you. They grow, and then they shrink.](/images/curvature-globes.svg "Flying out through a 3D sphere of radius 10 m. Each globe is every point at that distance from you. They grow, and then they shrink.")

At first the globes grow, but more slowly than in ordinary space. Compare their surface areas:

| Distance from you | Area in flat space | Area in the 3D sphere |
| --- | --- | --- |
| 5 m | 314 m² | 289 m² |
| 10 m | 1,257 m² | 890 m² |
| 15.7 m | 3,100 m² | 1,257 m² |
| 31.4 m | 12,400 m² | 0 |

Halfway out, you reach the biggest globe. After that they shrink, and at 31.4 m they close up into a single point. You have reached the far side, although you never turned. Keep going straight, and you will come home from behind.

Nothing looks bent. There is just less room out there than you expect. **That missing room is the curvature.**

## The tensor of the 3D sphere

We cannot picture this space. But we can work out its tensor, because nothing in our method needs a picture.

There are now three basic directions: east, north and up. They give three basic sheets:

- east–north, like the floor
- north–up, like one wall
- up–east, like the other wall

### What it does to an arrow

Walk around a loop on the floor sheet, with u = 1 m east and v = 1 m north. There are three basic arrows to carry:

| Arrow w | Change (east, north, up) |
| --- | --- |
| east | (0, 0.01, 0) |
| north | (−0.01, 0, 0) |
| up | (0, 0, 0) |

The first two rows are the globe’s. The third is new: an arrow pointing up does not change. It sits on the axis of the turn, like the axle of a wheel.

Our rule already said so. The arrow is pushed according to its parts along u and v. “Up” has no part along either, so there is no push.

As a matrix, the turn is:

```math
\begin{pmatrix} 0 & -0.01 & 0 \\ 0.01 & 0 & 0 \\ 0 & 0 & 0 \end{pmatrix}
```

The globe’s 2 × 2 matrix sits in the corner, and the zeros around it are the axle. The two walls work in the same way. A loop on the north–up sheet turns arrows about the east axis, and a loop on the up–east sheet turns them about the north axis.

### The shape itself

Now let the other matrix grow. With three sheets, it has three rows and three columns:

```math
\begin{pmatrix} 0.01 & 0 & 0 \\ 0 & 0.01 & 0 \\ 0 & 0 & 0.01 \end{pmatrix}
```

The diagonal holds Gauss’s number for the floor and the two walls. The entries off the diagonal would tell us if a tilted sheet did something that the floor and walls do not suggest. Here they are all zero.

The matrix mirrors across its diagonal, so it has six separate entries. These are the six numbers that Part 1 promised for a 3D space.

In a 3D sphere, they boil down to one. **Every sheet has the same number, 0.01, whichever way it faces.** Tilt it as you like, and nothing changes. This is what makes the space a sphere: no place and no direction is special.

### The formula did not change

Here is the tensor of the 3D sphere in index notation:

```math
R_{\rho\sigma\mu\nu} = K\left(g_{\rho\mu}\,g_{\sigma\nu} - g_{\rho\nu}\,g_{\sigma\mu}\right)
```

It is the formula for the globe, letter for letter. The only difference is that each index now runs over three directions, not two. We walked from a surface into a space that nobody can see, and the tensor did not even notice.

This is what the machinery is for.

## Not every 3D space is so even

Part 1 described a lopsided space, in which level sheets are curved like a 10 m globe but straight up is perfectly ordinary. Put its matrix next to the sphere’s:

```math
\text{lopsided: } \begin{pmatrix} 0.01 & 0 & 0 \\ 0 & 0 & 0 \\ 0 & 0 & 0 \end{pmatrix} \qquad \text{3D sphere: } \begin{pmatrix} 0.01 & 0 & 0 \\ 0 & 0.01 & 0 \\ 0 & 0 & 0.01 \end{pmatrix}
```

Both spaces have a floor that curves like a globe. If you only measured the floor, you could not tell them apart. The matrix shows at once that they are different shapes: one is curved in a single way, and the other in every way.

This is why one number is enough for a surface but not for a space, and why the 3D sphere is special. It is the most evenly curved 3D space there is.

## The two spheres, side by side

|  | 2D sphere | 3D sphere |
| --- | --- | --- |
| Directions at a point | 2 | 3 |
| Basic sheets | 1 | 3 |
| A small loop turns an arrow | about a point | about an axis |
| Matrix of sheets | 1 × 1 | 3 × 3 |
| Gauss’s number for every sheet | 1/radius² | 1/radius² |
| Formula for R | the same | the same |

## Has anyone ever met one?

We now know everything about the curvature of a 3D sphere. We know what it does to every arrow, on every sheet, at every point. Yet it may still feel like a ghost: a perfect set of numbers with nothing behind it.

Is there anything real with this shape?

There is, and it is within reach of your hand. In [Part 3](/posts/a-curved-space-you-can-hold-in-your-hand.html), we will explore a space you already know well, measure its curvature with a triangle, and find this very matrix waiting for us.
