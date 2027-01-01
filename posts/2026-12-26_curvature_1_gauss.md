title: From Gauss to the Curvature Tensor
date: 2026-12-26 10:00
tags: mathematics, geometry
summary: How a triangle between three mountain tops grew into the symbol with four small letters.
draft: yes
---

> Part 1 of 4. Part 2: [The tensor of a sphere, in 2D and 3D](/posts/the-tensor-of-a-sphere-in-2d-and-3d.html). Part 3: [A curved space you can hold in your hand](/posts/a-curved-space-you-can-hold-in-your-hand.html). Part 4: [Curvature in Scheme](/posts/curvature-in-scheme-the-sphere-and-the-phone.html).

The Riemann curvature tensor looks complicated, but it only writes down, precisely, an idea that Riemann explained in 1854 with almost no formulas. This is the story of that idea, from a triangle on a globe to the symbol with four small letters.

## Gauss: a surface can know its own shape

In the 1820s, the great mathematician Carl Friedrich Gauss was out in the hills of northern Germany, measuring the kingdom of Hanover. The method was simple: sight from hilltop to hilltop, and measure the angles of the triangles between them.

At school we learn that the angles of a triangle add up to 180°. That is true on flat paper. On the round Earth, it is not.

The largest of Gauss’s triangles joined three mountain tops: Hohehagen, Brocken and Inselberg. He reported that its angles exceeded 180° by about [14.85 seconds of arc](https://arxiv.org/pdf/2208.12757), which is roughly 0.004°. The Earth is so big that even this huge triangle is almost flat, but not quite.

To see the effect clearly, take a triangle that covers an eighth of a globe. Start at the North Pole, go down to the equator, follow it a quarter of the way around, and go back up. Every corner is a right angle, so the angles add up to 270°. That is 90° too many.

![On a globe, the angles of a triangle add up to more than on flat paper.](/images/curvature-triangles.svg "On a globe, the angles of a triangle add up to more than on flat paper.")

### One number for each point

The extra angle tells us that a surface is curved. Can it also tell us *how strongly* it is curved?

Not by itself, because it depends on the size of the triangle. On the Earth, Gauss’s mountain triangle has almost no extra angle, while a triangle from the Pole to the equator has 90°. The Earth is equally curved in both places. The second triangle simply covers more of it.

To see how size comes in, cut the big triangle in half, from the Pole straight down to the equator.

![Cut the triangle in two, and the extra angle is shared out.](/images/curvature-cut.svg "Cut the triangle in two, and the extra angle is shared out.")

The two halves share the extra angle between them, 45° each. This is no accident. However you cut a triangle, on any surface, the extra angles of the pieces add up to the extra angle of the whole.

Now, what else behaves like that? Area does. Cut a field in two, and the two areas add up to the whole. So extra angle is not really a property of the triangle’s corners. **It is something spread over the surface, like rain over a field. A bigger triangle simply collects more of it.**

With rain, we don’t ask only how much water a field collected. We ask how much fell *on each square metre*. Let’s ask the same about the extra angle. Here are three triangles on a globe with a radius of 10 m, all running from the Pole to the equator:

| Triangle | Extra angle | Area | Extra angle per square metre |
| --- | --- | --- | --- |
| The big one | 90° | 157 m² | 0.57° |
| Half of it | 45° | 79 m² | 0.57° |
| A thin slice, a ninth of it | 10° | 17.5 m² | 0.57° |

The extra angle and the area change from triangle to triangle. The last column does not. It no longer tells us about the triangle at all. It tells us about the *globe*.

That is why we divide an angle by an area, strange as it may look at first. The result is a density: how much extra angle there is in each square metre of the surface.

```math
K = \frac{\text{extra angle}}{\text{area of the triangle}}
```

The number K is now called the **Gaussian curvature**. Two details make it precise:

- **The angle is measured in radians**, where 180° is π, or about 3.14. For the globe above, 0.57° becomes 0.01, so K = 0.01 for each square metre.
- **The triangle should be tiny.** A globe is the same everywhere, but an egg is more strongly curved at its pointed end. Shrinking the triangle around a point gives the curvature *at that point*.

So K compares surfaces, and not triangles:

- On a flat sheet, K is zero.
- On a globe, K is positive. The smaller the globe, the larger K is.
- On a saddle, K is negative, because the angles add up to *less* than 180°.

### The remarkable part

Notice what we did not need. We never looked at the globe from outside. We only measured angles and areas *on* it, as an ant could.

Gauss proved this in 1827, and was so struck by it that he named it the *Theorema Egregium*, the “remarkable theorem”. **Curvature belongs to the surface itself. You can find it without ever leaving.**

## Riemann’s lecture

Twenty-seven years later, a shy young mathematician named Bernhard Riemann wanted permission to teach at the University of Göttingen. He had to give a trial lecture, and he offered three topics. Candidates did not expect the last one to be picked. [Gauss picked it](https://www.encyclopedia.com/people%2Fscience-and-technology%2Fmathematics-biographies%2Fbernhard-riemann).

So on 10 June 1854, Riemann spoke on *the hypotheses which lie at the foundations of geometry*, with Gauss, old and ill, in the audience. Many of the listeners were not mathematicians, so he used almost no formulas.

His starting point was Gauss’s discovery. If a surface can be curved, and the ant on it can tell, then a question follows that nobody had properly asked:

**What if we are the ant? Could the space we live in be curved, too?**

## Riemann’s big ideas

### 1. Space can have any number of dimensions

On a surface, two numbers tell you where you are, such as latitude and longitude. In a room, you need three. Riemann saw no reason to stop there. He studied any collection where a fixed number of measurements pins down each member, and he called it a **manifold**.

It did not even have to be a place. Colors were one of his examples: a few numbers pin down a color, too.

### 2. Geometry comes from tiny steps

How do you measure in such a space? Riemann’s answer was to start small. Give a rule for the length of a *tiny* step at each place. Longer distances come from adding tiny steps together.

In a tiny region, everything looks flat, just as a football field looks flat on the round Earth. Curvature appears in the way the tiny flat pieces fit together. Today we call this rule for tiny steps the **metric**.

### 3. Curvature depends on which way you look

This is the idea that leads to the tensor.

Gauss’s ant has only one surface to draw triangles on. But imagine standing in a room. You can draw a triangle flat like the floor, upright like a wall, or tilted like a ramp.

Riemann’s plan was to take a point, choose a direction for a flat sheet through it, and let the sheet spread out as straight as the space allows. That gives a surface, and Gauss already told us how to find the curvature of a surface.

![At one point, each sheet can have its own curvature.](/images/curvature-sheets.svg "At one point, each sheet can have its own curvature.")

So at a single point, there is not one curvature. **There is one of Gauss’s numbers for each way the sheet can face.**

This may sound as if we are about to drown in numbers. We are not. The numbers are not independent of one another. They are many views of a single thing: the shape of space at that point. We will come back to this shortly, because it is the heart of the matter.

### 4. Our own space is a question for measurement

For two thousand years, people had assumed that space must follow Euclid’s flat geometry. Riemann said that this was a *hypothesis*. Logic alone cannot decide it. We have to go out and measure.

This changed what geometry is about. It was no longer the study of *the* space, but of all possible spaces. For that, one needs a way to describe the curvature of any space whatever.

## Many numbers, one shape

Let’s return to the worry from Riemann’s third idea. If every sheet has its own number, is curvature just a huge collection of numbers?

### A hillside

Start with something simpler. You are standing on a smooth hillside. How steep is it?

That depends on which way you walk. Say that going east, you climb 0.3 m for each metre, and going north, you climb 0.4 m. Northeast is different again, and so is every direction in between. There is one number for each direction, and there are endless directions.

Yet nobody thinks of a hillside as an endless collection of numbers. It is **one tilted piece of ground**. The numbers are what you find when you ask about that one tilt from different directions.

Because there is only one tilt, the numbers are tied together. Once you know east and north, the rest are settled:

- The steepest climb is 0.5, in the direction “3 steps east, 4 steps north”.
- At right angles to that, the ground is level.
- Northeast, the climb must be just under 0.5. It cannot be anything else.

So there are two ways to describe the hill. You could list the steepness in every direction, or you could describe the tilt itself. The second is shorter, and it is also *truer*. It tells you why the numbers are what they are.

### The shape of space

Curvature works the same way. At each point, space has one shape. When you choose a sheet, you ask about that shape from one side, and Gauss’s number is the reply. Choose another sheet, and you get another reply about **the same shape**.

So the replies cannot be arbitrary. Here is an example. Imagine a 3D space in which every level sheet is curved like a 10 m globe, while straight up is perfectly ordinary. For a sheet like the floor, Gauss’s number is 0.01. For a sheet like a wall, it is 0.

Now slowly tilt the sheet from floor to wall:

| Tilt of the sheet | Gauss’s number |
| --- | --- |
| 0° (floor) | 0.01 |
| 30° | 0.0075 |
| 45° | 0.005 |
| 60° | 0.0025 |
| 90° (wall) | 0 |

The number does not jump about. It fades smoothly, following an exact rule.

Other spaces have other values, but there is always a rule. In any 3D space, take three sheets at right angles to each other, like the floor and two walls that meet in a corner. Add their three numbers. Now turn all three sheets together, any way you like, and add again. **The total is the same.** If one sheet’s number goes up, the others must come down to match.

A bag of unrelated numbers would never do that. The numbers move together because they all describe one shape.

### What a tensor is for

This is what a tensor captures. **It is not the collection of numbers. It is the relationship that ties them together.**

Think of it as a single description of the shape of space at a point, written so that you can ask it about any sheet and get the right reply. Gauss’s numbers are the replies. The tensor is the thing being asked.

That makes it more abstract than a number, but the abstraction has a purpose. It lets us talk about the shape itself, and not just about how it looks from one side.

## From the idea to a precise question

Riemann’s third idea is easy to say in words: “one curvature for each way the sheet can face”. To calculate with it, we need to settle two things.

### How do you say which way a sheet faces?

Draw two arrows on it. Two arrows from the same point fix a sheet, just as two crossed sticks hold a kite flat. Call them **u** and **v**.

### How do you measure its curvature?

We could draw a triangle and add up its angles. But there is a handier way to get the same number, and it works in any number of dimensions.

Carry an arrow around the edge of the triangle. Never twist it: when you turn a corner, your body turns but the arrow doesn’t. On flat paper, it comes home exactly as it left. On the globe, after our triangle with three right angles, it comes home turned by 90°.

That 90° is the same as the triangle’s extra angle, and this is no accident. On any surface, **the turn of the carried arrow equals the extra angle.** So watching an arrow turn is just another way to measure Gauss’s curvature.

Call the arrow you carry **w**. For convenience, we use a small four-sided loop in place of the triangle, with u and v as its sides.

![Two arrows choose the sheet; a third is carried around it. The loop is drawn huge so that the turn shows. The real one is tiny.](/images/curvature-loop.svg "Two arrows choose the sheet; a third is carried around it. The loop is drawn huge so that the turn shows. The real one is tiny.")

Now Riemann’s idea has become a precise question:

> If I carry the arrow w around the small loop with sides u and v, how does it change?

Three arrows go in: two to choose the sheet, and one to carry. One arrow comes out: the change.

## The same idea in modern notation

Riemann had the idea, but not the notation we use today. That was developed over the following decades, mainly by Christoffel, Ricci and Levi-Civita, and Einstein made it famous.

In modern notation, the answer to our question is a single letter, **R**, the **Riemann curvature tensor**. But what kind of thing is R? Is it a number? A matrix?

### R is a function

Our question had three arrows in it: u and v choose the loop, and w is the arrow we carry. The answer was one arrow, the change in w. Something that takes inputs and gives an output is a **function**:

```math
(u,\ v,\ w) \;\longmapsto\; \text{change in } w
```

That is what R is. The squaring function is not a number either, but give it 3, and you get the number 9. In the same way, R is not a number, but give it three arrows, and you get an arrow.

### A simple example

Stand on a globe with a radius of 10 m. Feed R three arrows:

- u = 1 m east and v = 1 m north, so we walk around a small loop
- w = 1 m east, so we carry an arrow pointing east

Out comes the change in w: **0 east, 0.01 north**. The arrow comes home tipped slightly toward north. One question, one answer.

Now keep the same loop, but carry other arrows. We need to know only two answers, one for east and one for north. The rest follow by scaling and adding. So for this loop, everything R knows fits in a small matrix:

```math
\begin{pmatrix} 0 & -0.01 \\ 0.01 & 0 \end{pmatrix}
```

The first column is the answer for an east arrow, (0, 0.01). The second is the answer for a north arrow, (−0.01, 0). Multiply the matrix by any arrow, and you get its change.

And if we ask only about one part of one answer, such as the north part of the change in an east arrow, we get a single number: 0.01.

So R can look like a function, a matrix or a number. It depends on how much we have already told it:

| What we have chosen | What is left |
| --- | --- |
| Nothing | R itself, a function of three arrows |
| The loop, u and v | A matrix: arrow in, arrow out |
| The loop and the arrow w | An arrow: the change |
| The loop, the arrow, and which part of the change to read | **A number** |

### What the letters mean

The last line of the table is the key to the notation. To get a plain number out of R, we must make *four* choices. So each number in R carries four labels, one for each choice. For the number in our example, they are:

```math
R^{\,\text{north}}{}_{\text{east}\;\text{east}\;\text{north}}
```

Read it like this: the *north* part of the change, when we carry an *east* arrow around the loop *east*, *north*. The four labels are written as Greek letters when we don’t want to say which direction we mean:

```math
R^{\rho}{}_{\sigma\mu\nu}
```

| Letter | The choice it stands for | In the example |
| --- | --- | --- |
| ρ (rho) | Which part of the change do I read? | north |
| σ (sigma) | Which arrow do I carry? | east |
| μ (mu) | What is the first side of the loop? | east |
| ν (nu) | What is the second side? | north |

We can now write the whole question and its answer in one line:

```math
\text{change in } w^{\rho} \;=\; -\,R^{\rho}{}_{\sigma\mu\nu}\; w^{\sigma}\, u^{\mu}\, v^{\nu}
```

It looks complicated, but everything in it is familiar: the three arrows w, u and v, and the function R. **We have added no new idea. We are only making Riemann’s idea exact.**

When a letter appears twice, once up and once down, you add up over all the directions. This is scaling and adding again. An arrow such as (3, 4) is 3 easts and 4 norths, so its change is 3 times the answer for east plus 4 times the answer for north.

The minus sign carries no meaning of its own. It comes from a common textbook convention about which way around the loop to walk. Because of it, the entry in our example is written as −0.01, although the arrow tips by +0.01 toward north. Some books choose the other way and drop the sign.

In Part 2, we will write out all the entries for a globe, and then for a sphere with one more dimension. Here, we stay with a more basic question: why does Riemann’s idea take this form, and not a simpler one?

## Why it has to be a tensor

We said that Gauss’s numbers are tied together because they all describe one shape. We can now say what the tie is, and why a tensor is the right way to write it down.

### The rule that ties the numbers together

Hold a small loop on a ramp up to the light. It casts a shadow on the floor, and shadows on the walls. The loop on the ramp is, in a sense, built from those simpler loops. So what the ramp loop does to an arrow is built from what the simpler loops do.

For tiny loops, the building rule is as simple as it could be. Double a side of the loop, and the change doubles. Double the carried arrow, and the change doubles. Add two arrows, and their changes add.

This scale-and-add rule *is* the systematic relationship we were looking for. It is why the numbers fade smoothly as a sheet tilts, and why the three numbers in a corner always have the same total. **An object that answers every question by this rule is a tensor.**

The rule also tells us how much there is to know. On the hillside, two numbers settled every direction. For curvature at a point in a 3D space, six numbers settle every sheet. In a 4D space, it takes 20. These are what you find in the entries of R. They are not the shape itself, but just enough facts to pin it down.

### The answer must not depend on your map

You might describe a room with a square grid, and I might use a tilted one. We will write different numbers for the same arrow. But when the arrow comes home turned, it has turned for both of us.

So curvature must be written in a way that lets the numbers change with the map while the facts stay the same. A tensor does exactly this. Change the map, and the entries of R change in step with the parts of u, v and w, so that the formula still describes the same turned arrow.

One result is especially useful. **If every entry of R is zero on one map, it is zero on every map.** A space that is truly flat cannot be made to look curved by a strange choice of grid, and a curved one cannot hide.

### Nothing is lost

If you know the tensor, you can work out Gauss’s number for any sheet. It also works the other way: if you know the number for every sheet, you can work out the tensor. So we have not replaced Riemann’s idea with something else. We have found the single object that his many curvatures were describing all along.

## Gauss’s number inside the tensor

What happens if we use the tensor on an ordinary surface, like Gauss’s globe?

A surface has only one sheet at each point, which is the surface itself. So there is only one question to ask, and only one reply: Gauss’s number, K. Every entry of the tensor comes from it.

The tensor does not replace what Gauss found. **On a surface, the Riemann tensor is Gauss’s number.** In a bigger space, it is what Gauss’s number grows into.

### Isn’t this too much machinery for a globe?

Yes. For a sphere, K alone would do. Using the Riemann tensor here is like using a crane to lift a teacup.

So why build it? Because nothing in it depends on being on a surface. We chose a sheet with two arrows, carried a third around it, and asked how it changed. You can do that in 3 dimensions, in 4, or in any number. **The formula stays exactly the same. Only the number of directions that the small letters stand for changes.**

| Space | Directions | Independent numbers at each point |
| --- | --- | --- |
| Surface | 2 | 1 |
| 3D space | 3 | 6 |
| 4D space | 4 | 20 |
| 5D space | 5 | 50 |
| 10D space | 10 | 825 |

The first line of this table is Gauss. All the others are Riemann. A globe is a good place to learn how the crane works, and that is what we will do in Part 2. But the crane was built for the general case.

## What Riemann needed it for

Riemann was not trying to describe a globe. He wanted a geometry for *every* space: any number of dimensions, and any rule for the length of a tiny step. In that wide world, three things happen that Gauss’s single number cannot handle.

### Different sheets, different curvatures

Remember the space in which level sheets are curved like a globe, while straight up is perfectly ordinary. The floor has one number, the walls have another, and every ramp has something in between.

What is *the* curvature of this space? There is no such number. Only the relationship between all the sheets describes it, and that relationship is the tensor.

### Different places, different shapes

A globe is the same everywhere, but most spaces are not. An egg is strongly curved at its pointed end and more gently at its side. In a general space, the shape can change from point to point in any way at all.

So a space does not have just one Riemann tensor. It has one at *every point*, and together they are the complete record of how the space is curved.

### Flat spaces in disguise

The last problem is the most subtle. In Riemann’s geometry, a space is given by its rule for tiny steps. But the same space can be described by rules that look quite different.

Here are two rules. In both, a point is named by its distance r from a center and an angle α around it:

```math
\begin{aligned}
\text{A:}&\quad ds^2 = dr^2 + r^2\, d\alpha^2 \\
\text{B:}&\quad ds^2 = dr^2 + 100\,\sin^2\!\left(\tfrac{r}{10}\right) d\alpha^2
\end{aligned}
```

Both say that a tiny step has two parts: one outward, and one around. They differ only in how much ground you cover when you go around. Close to the center, they are almost the same. Is either of these spaces curved?

You cannot tell by looking. The rule contains r in both cases, so both seem to change from place to place. But work out the Riemann tensor, and the answer is plain:

- For rule A, every entry is zero. It is a **flat sheet of paper**, described with circles in place of squares.
- For rule B, K is 0.01. It is our **10 m globe**, with r measured from the Pole.

This is the deepest reason for the tensor. A rule for tiny steps mixes two things together: the shape of the space, and the way we chose to label its points. **The Riemann tensor separates them. It is zero exactly when the space is flat, however strange the labels may be.**

This was a question that Riemann himself worked on. In [an essay on the flow of heat](https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Geom/), written in 1861, he asked when a complicated rule for lengths can be turned into the simple rule of flat space. To answer it, he wrote down what is essentially the tensor we use today.

### Where it went from there

Riemann built his geometry for its own sake, to cover every space that could be imagined. Half a century later, Einstein found that one of these spaces was the one he needed. In his theory of gravity, space and time together form a curved four-dimensional space, and its curvature is described by Riemann’s tensor. It is the most famous use of the idea, but the idea did not need it. The mathematics was already complete.

## The words and the symbols, side by side

| The idea in words | In modern notation |
| --- | --- |
| A space where a few numbers tell you where you are | Manifold |
| A rule for the length of a tiny step | Metric, g |
| A sheet facing some way | Two arrows, u and v |
| Draw a triangle and find its extra angle | Carry an arrow w around a loop and see it turn |
| One of Gauss’s numbers for a single sheet | What R replies when you ask about that sheet |
| The one shape behind all those numbers | The Riemann tensor, R |
| Space is flat | Every entry of R is zero |

The left column is what Riemann told a mixed audience in 1854. The right column is what you will find in a modern textbook on geometry. They tell the same story.

When the symbol with four small letters looks intimidating, read it as a sentence: *choose a sheet, carry an arrow around it, and tell me how it changed.*

## What comes next

We have the idea and the notation, and we know why the tensor has to be what it is. But we have seen only a glimpse of one. In [Part 2](/posts/the-tensor-of-a-sphere-in-2d-and-3d.html), we write out the tensor of a globe, number by number, and then take it to a sphere with one more dimension. In [Part 3](/posts/a-curved-space-you-can-hold-in-your-hand.html), we find that second sphere in real life.

In [Part 4](/posts/curvature-in-scheme-the-sphere-and-the-phone.html), we go through all of it once more in Scheme, and let the computer do the algebra.

## Sources

- Gauss’s Hanover survey and the Hohehagen–Brocken–Inselberg triangle: [Clairaut, Euler and the figure of the Earth](https://arxiv.org/pdf/2208.12757)
- Gauss’s paper of 1827 in English: [General Investigations of Curved Surfaces](https://Gutenberg.org/files/36856/36856-pdf.pdf)
- The three topics, Gauss’s choice and the date of the lecture: [Riemann, Dictionary of Scientific Biography](https://www.encyclopedia.com/people%2Fscience-and-technology%2Fmathematics-biographies%2Fbernhard-riemann)
- Riemann’s lecture, in German and in Clifford’s English translation: [Trinity College Dublin](https://www.maths.tcd.ie/pub/HistMath/People/Riemann/Geom/)
