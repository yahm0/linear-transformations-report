# Title Page

**Title:** The Art of Linear Transformations  
**Chapter 1 – Project D**  
**Author:** Adam M. Nuccio  
**Course:** MAS 3105 – Computational Linear Algebra  
**Instructor:** [Instructor Name]  
**Term:** Fall 2025  
**Date:** October 5, 2025

---

# Table of Contents

/// Cursor: Generate automatically when converting to LaTeX using \tableofcontents

1. Abstract
2. Motivation
3. Mathematical Discussion and Solution Approach
   - 3.1 Rotation Transformations
   - 3.2 Shear Transformation
   - 3.3 Scaling Transformation
   - 3.4 Reflection/Swap Transformation
   - 3.5 Rank-1 Nilpotent Transformation
   - 3.6 Artistic Composition
4. Discussion and Conclusions
5. Nomenclature
6. References
7. Appendix

---

# Abstract

Linear transformations form the foundation of modern computational mathematics, with applications ranging from computer graphics and robotics to data science and machine learning. This project explores the geometric interpretation of linear transformations by visualizing how various 2×2 matrices transform a unit square in the Euclidean plane. Through systematic investigation of rotation, shear, scaling, reflection, and nilpotent matrices, we demonstrate the direct connection between algebraic matrix operations and geometric transformations.

Using MATLAB as the computational tool, we apply successive transformations to a unit square and observe the resulting geometric effects. The investigation reveals fundamental properties such as rotational periodicity, directional shearing, uniform scaling, coordinate reflection, and subspace collapse. These visualizations provide intuitive understanding of abstract linear algebra concepts including determinants, eigenvalues, rank, and matrix composition. The project culminates in an artistic design combining multiple transformations to illustrate the creative potential of linear algebra.

---

# Motivation

Linear transformations are ubiquitous in science and engineering. In computer graphics, transformation matrices enable rotation, scaling, and projection of 3D objects onto 2D screens. Robotics engineers use transformation matrices to model joint movements and calculate inverse kinematics. Data scientists employ linear transformations for dimensionality reduction techniques like Principal Component Analysis (PCA). Understanding the geometric interpretation of these transformations is essential for intuition and effective problem-solving.

The algebraic representation of linear transformations as matrices can seem abstract without visualization. A 2×2 matrix contains four numbers, but what do these numbers *do* to points in the plane? How does matrix multiplication translate into geometric action? This project addresses these questions by providing a visual laboratory where we can observe transformations in action.

The objective of this project is to:
1. Investigate how specific classes of 2×2 matrices transform a unit square
2. Explore the effect of repeated transformations (matrix powers)
3. Connect algebraic properties (determinant, rank, eigenvalues) to geometric behavior
4. Develop intuition for composition of transformations
5. Create an artistic design demonstrating mastery of linear transformations

By transforming a simple unit square with vertices at $(0,0)$, $(0,1)$, $(1,1)$, and $(1,0)$, we can clearly observe stretching, rotation, shearing, reflection, and other geometric effects. The unit square serves as an ideal test object because its simple geometry makes transformation effects immediately visible.

---

# Mathematical Discussion and Solution Approach

## 3.1 Rotation Transformations

A rotation matrix $R_\theta$ rotates points counterclockwise about the origin by angle $\theta$:

$$
R_\theta = \begin{bmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{bmatrix}
$$

This matrix has determinant $\det(R_\theta) = \cos^2\theta + \sin^2\theta = 1$, indicating that rotation preserves area. The eigenvalues are $e^{\pm i\theta}$, reflecting the rotational nature of the transformation.

### Rotation by θ = π/6 (30 degrees)

We first investigate rotation by $\theta = \pi/6$ radians:

$$
A = \begin{bmatrix} \cos(\pi/6) & -\sin(\pi/6) \\ \sin(\pi/6) & \cos(\pi/6) \end{bmatrix} = \begin{bmatrix} \sqrt{3}/2 & -1/2 \\ 1/2 & \sqrt{3}/2 \end{bmatrix}
$$

**MATLAB Implementation:**

```matlab
% Define unit square
B = [0, 0, 1, 1;
     0, 1, 1, 0];

% Rotation matrix for theta = pi/6
A = [cos(pi/6), -sin(pi/6);
     sin(pi/6),  cos(pi/6)];

% Plot original square
figure;
patch(B(1,:), B(2,:), 'c')
hold on
axis([-2, 2, -2, 2])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Rotation by \theta = \pi/6 (30°)')

% Apply successive rotations
colors = ['y', 'r', 'g', 'b', 'm', 'k', 'c', 'y', 'r', 'g', 'b', 'm'];
for k = 1:12
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k))
end
hold off
```

**Observations:** Applying the rotation matrix successively rotates the square by 30° each time. After 12 applications ($12 \times 30° = 360°$), the square returns to its original position, demonstrating the periodic nature of rotation. The pattern forms a "flower" or "mandala" shape with 12 petals.

![Rotation π/6 Figure](images/rotation_pi6.png)

/// Cursor: Figure shows unit square rotated 12 times by 30° intervals

### Rotation by θ = π/4 (45 degrees)

Modifying the angle to $\theta = \pi/4$:

$$
A = \begin{bmatrix} \cos(\pi/4) & -\sin(\pi/4) \\ \sin(\pi/4) & \cos(\pi/4) \end{bmatrix} = \begin{bmatrix} \sqrt{2}/2 & -\sqrt{2}/2 \\ \sqrt{2}/2 & \sqrt{2}/2 \end{bmatrix}
$$

**Prediction:** Since $8 \times 45° = 360°$, we expect the square to return to its original orientation after 8 iterations.

```matlab
% Rotation matrix for theta = pi/4
A = [cos(pi/4), -sin(pi/4);
     sin(pi/4),  cos(pi/4)];
     
% Apply successive rotations (8 times)
% ... [similar code structure]
```

**Observations:** The square completes a full rotation in 8 steps, creating an 8-petaled pattern. Each application rotates by 45°.

![Rotation π/4 Figure](images/rotation_pi4.png)

### Rotation by θ = π/12 (15 degrees)

For a smaller rotation angle $\theta = \pi/12$:

$$
A = \begin{bmatrix} \cos(\pi/12) & -\sin(\pi/12) \\ \sin(\pi/12) & \cos(\pi/12) \end{bmatrix}
$$

**Prediction:** Since $24 \times 15° = 360°$, we expect 24 iterations for a complete cycle.

```matlab
% Rotation matrix for theta = pi/12
A = [cos(pi/12), -sin(pi/12);
     sin(pi/12),  cos(pi/12)];
     
% Apply successive rotations (24 times)
% ... [similar code structure]
```

**Observations:** The square requires 24 applications to complete a full rotation, producing a denser circular pattern with 24 overlapping squares.

![Rotation π/12 Figure](images/rotation_pi12.png)

---

## 3.2 Shear Transformation

A shear transformation "slants" the shape while keeping one axis fixed:

$$
A = \begin{bmatrix} 1 & 2 \\ 0 & 1 \end{bmatrix}
$$

This is an upper triangular matrix with determinant $\det(A) = 1$, indicating area preservation. The eigenvalues are both $\lambda = 1$ (repeated), and the transformation shears horizontally.

**Geometric Interpretation:** Points are displaced horizontally in proportion to their vertical coordinate: $(x_1, x_2) \mapsto (x_1 + 2x_2, x_2)$. The $x_2$-axis remains fixed.

```matlab
% Shear matrix
A = [1, 2;
     0, 1];

% Plot original and successive transformations
figure;
patch(B(1,:), B(2,:), 'c')
hold on
axis([-10, 10, -2, 2])
axis equal
grid on

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k))
end
hold off
title('Shear Transformation')
```

**Observations:** Repeated shear transformations increasingly slant the square. After $k$ applications, the shear factor becomes $2k$. The unit square transforms into progressively more elongated parallelograms, all with the same base on the $x_2$-axis but increasingly displaced horizontally at the top.

![Shear Figure](images/shear.png)

---

## 3.3 Scaling Transformation

A uniform scaling matrix shrinks or expands uniformly in all directions:

$$
A = \begin{bmatrix} 1/2 & 0 \\ 0 & 1/2 \end{bmatrix}
$$

This diagonal matrix scales each coordinate by factor $1/2$. The determinant is $\det(A) = 1/4$, indicating that areas are reduced by a factor of 4. Eigenvalues are $\lambda_1 = \lambda_2 = 1/2$.

**Geometric Interpretation:** Each point $(x_1, x_2)$ is mapped to $(x_1/2, x_2/2)$, moving closer to the origin.

```matlab
% Scaling matrix
A = [1/2, 0;
     0,   1/2];

% Plot successive scalings
figure;
patch(B(1,:), B(2,:), 'c')
hold on
axis([0, 1.5, 0, 1.5])
axis square
grid on

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k))
end
hold off
title('Scaling Transformation (factor = 1/2)')
```

**Observations:** Each application shrinks the square by half in each dimension. After $k$ iterations, the square has side length $(1/2)^k$. The squares nest inside one another, converging toward the origin as $k \to \infty$.

![Scaling Figure](images/scale.png)

---

## 3.4 Reflection/Swap Transformation

The swap matrix exchanges the $x_1$ and $x_2$ coordinates:

$$
A = \begin{bmatrix} 0 & 1 \\ 1 & 0 \end{bmatrix}
$$

This matrix reflects points across the line $x_2 = x_1$. The determinant is $\det(A) = -1$, indicating area preservation with orientation reversal. Eigenvalues are $\lambda_1 = 1$ and $\lambda_2 = -1$.

**Geometric Interpretation:** Points $(x_1, x_2)$ are mapped to $(x_2, x_1)$, swapping horizontal and vertical positions.

```matlab
% Swap/Reflection matrix
A = [0, 1;
     1, 0];

% Plot transformation
figure;
patch(B(1,:), B(2,:), 'c')
hold on
axis([-0.5, 1.5, -0.5, 1.5])
axis square
grid on

% First application
C = A * B;
patch(C(1,:), C(2,:), 'y')

% Second application (returns to original)
C = A * A * B;
patch(C(1,:), C(2,:), 'r', 'FaceAlpha', 0.5)

hold off
title('Reflection across x_2 = x_1')
```

**Observations:** The first application reflects the square across the diagonal line $x_2 = x_1$. Since $A^2 = I$, a second application returns the square to its original position. This transformation is an involution (self-inverse).

![Swap Figure](images/swap.png)

---

## 3.5 Rank-1 Nilpotent Transformation

A rank-1 nilpotent matrix collapses the plane onto a one-dimensional subspace:

$$
A = \begin{bmatrix} 2 & 1 \\ -4 & -2 \end{bmatrix}
$$

This matrix has rank 1 and is nilpotent of index 2, meaning $A^2 = 0$. The determinant is $\det(A) = 0$, indicating that the transformation collapses area to zero.

**Algebraic Properties:**
- Rank$(A) = 1$: All output vectors lie on a one-dimensional line
- Eigenvalues: $\lambda_1 = \lambda_2 = 0$
- Nullspace: $\text{span}\{(1, -2)^T\}$
- Column space: $\text{span}\{(2, -4)^T\}$ or equivalently $\text{span}\{(1, -2)^T\}$

**Geometric Interpretation:** All points in the plane are projected onto the line through the origin with direction vector $(1, -2)^T$.

```matlab
% Rank-1 nilpotent matrix
A = [2,   1;
    -4, -2];

% Plot transformation
figure;
patch(B(1,:), B(2,:), 'c')
hold on
axis([-1, 3, -6, 2])
axis equal
grid on

% First application: collapses to line
C = A * B;
patch(C(1,:), C(2,:), 'y', 'EdgeColor', 'k', 'LineWidth', 2)

% Second application: collapses to origin
C2 = A * A * B;
plot(C2(1,:), C2(2,:), 'ro', 'MarkerSize', 10, 'LineWidth', 2)

hold off
title('Rank-1 Nilpotent Transformation')
legend('Original square', 'After A*B (line segment)', 'After A^2*B (origin)')
```

**Observations:** The first application transforms the unit square into a line segment along the direction $(1, -2)^T$. The square "collapses" from a 2D region to a 1D segment. The second application maps everything to the origin (since $A^2 = 0$), representing complete collapse to zero dimension.

![Nilpotent Figure](images/nilpotent.png)

---

## 3.6 Artistic Composition

To demonstrate creative application of linear transformations, we compose rotation and shear transformations to create a spiral pattern.

**Design Concept:** Combine a small rotation with a slight scaling and shear to create an expanding spiral of squares.

```matlab
% Artistic composition: Rotation + Scaling + Shear
theta = pi/16;  % Small rotation (11.25°)
R = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

S = [1.1, 0.2;   % Scale + shear
     0,   1.1];

A = S * R;  % Composition

% Create spiral design
figure;
axis([-15, 15, -15, 15])
axis square
hold on
grid on

colors = ['c', 'y', 'r', 'g', 'b', 'm', 'k'];
for k = 0:40
    C = A^k * B;
    color_idx = mod(k, 7) + 1;
    patch(C(1,:), C(2,:), colors(color_idx), 'EdgeColor', 'k')
end
hold off
title('Artistic Composition: Spiral Pattern')
```

**Description:** By composing a rotation matrix with a scaling-shear matrix, each iteration rotates the square slightly while expanding and shearing it. This creates an outward spiral pattern reminiscent of a nautilus shell or galaxy spiral. The eigenvalues of the composition $A = SR$ have magnitude greater than 1, causing the pattern to grow outward rather than converging to the origin.

![Artistic Design](images/artistic_spiral.png)

/// Cursor: This demonstrates how linear transformations can be composed to create visually striking patterns

---

# Discussion and Conclusions

This investigation has revealed the intimate connection between algebraic matrix operations and geometric transformations. Through visualization of transformation effects on a unit square, we have developed intuition for how matrix entries govern geometric behavior.

## Summary of Observed Effects

**Rotation Transformations:** Rotation matrices preserve shape, size, and orientation relationships. Successive rotations by angle $\theta$ exhibit periodicity—after $n = 2\pi/\theta$ iterations, the shape returns to its original position. The number of "petals" in the resulting pattern equals $n$. This reflects the fact that rotation matrices form a one-parameter group with $R_\theta R_\phi = R_{\theta+\phi}$.

**Shear Transformations:** Shear matrices preserve area (determinant = 1) but distort angles and shape. Repeated shearing causes unbounded growth in one direction while preserving the other. Unlike rotations, shearing does not exhibit periodic behavior. The eigenvalue $\lambda = 1$ indicates that vectors along the invariant axis remain fixed.

**Scaling Transformations:** Uniform scaling matrices expand or contract shapes proportionally in all directions. For scaling factor $0 < r < 1$, repeated applications cause the shape to shrink toward the origin. For $r > 1$, the shape grows unboundedly. The determinant $r^2$ quantifies the area change factor.

**Reflection/Swap Transformation:** This transformation is an involution ($A^2 = I$), meaning two applications return to the original configuration. The negative determinant indicates orientation reversal. The eigenvalues $\pm 1$ correspond to vectors that are preserved or negated by the transformation.

**Nilpotent Transformation:** The rank-1 nilpotent matrix demonstrates dimension reduction. The first application projects the 2D square onto a 1D line segment, collapsing one degree of freedom. The second application maps everything to the origin. This illustrates how matrices with zero eigenvalues eliminate information irreversibly.

## Algebraic-Geometric Connections

Several algebraic properties manifest geometrically:

- **Determinant:** The determinant measures area scaling. $|\det A| = 1$ preserves area, $|\det A| < 1$ shrinks area, $|\det A| > 1$ expands area, and $\det A = 0$ collapses area to zero. The sign indicates orientation preservation (+) or reversal (−).

- **Eigenvalues:** Complex eigenvalues with unit magnitude indicate rotation. Real eigenvalues greater than 1 indicate expansion along eigenvector directions. Eigenvalues between 0 and 1 indicate contraction. Zero eigenvalues indicate collapse of dimension.

- **Rank:** Full rank (rank = 2) transformations are invertible and preserve dimension. Rank-deficient transformations project onto lower-dimensional subspaces, losing information irreversibly.

- **Matrix Powers:** Repeated application of a matrix corresponds to exponentiation $A^k$. The long-term behavior depends on eigenvalues: $|\lambda| < 1$ implies convergence to origin, $|\lambda| = 1$ implies bounded behavior (often periodic for rotation), $|\lambda| > 1$ implies unbounded growth.

## Recommendations and Extensions

This project could be extended in several directions:

1. **3D Transformations:** Extend to 3×3 matrices transforming a unit cube, exploring rotations about different axes, shears, and projections.

2. **Non-linear Transformations:** Investigate transformations that cannot be represented as matrix multiplication, such as translations (requiring affine coordinates) or perspective projections.

3. **Eigenvalue Visualization:** Create visualizations showing eigenvectors as invariant directions under transformation.

4. **Animation:** Generate animated sequences showing smooth interpolation between transformations or continuous rotation.

5. **Artistic Applications:** Explore iterated function systems (IFS) and fractal generation using affine transformations.

The visual approach employed in this project provides valuable intuition that complements formal algebraic manipulation. By seeing abstract matrices in action, we develop geometric insight that aids problem-solving in applications ranging from computer graphics to quantum mechanics.

---

# Nomenclature

| Symbol | Description |
|--------|-------------|
| $\mathbb{R}^2$ | Two-dimensional Euclidean space |
| $A$ | 2×2 transformation matrix |
| $B$ | Matrix storing unit square vertices (2×4 matrix) |
| $C$ | Transformed vertex matrix |
| $R_\theta$ | Rotation matrix by angle $\theta$ |
| $\theta$ | Rotation angle (radians) |
| $I$ | Identity matrix |
| $\det(A)$ | Determinant of matrix $A$ |
| $A^k$ | Matrix $A$ raised to power $k$ |
| $\lambda$ | Eigenvalue |
| rank$(A)$ | Rank of matrix $A$ (dimension of column space) |
| $(x_1, x_2)$ | Coordinates in the plane |
| $\text{span}\{v\}$ | Set of all scalar multiples of vector $v$ |

---

# References

1. **Project Assignment:** "The Art of Linear Transformations (Chapter 1 – Project D)," MAS 3105 Computational Linear Algebra, Fall 2025.

2. Lay, D. C., Lay, S. R., & McDonald, J. J. (2016). *Linear Algebra and Its Applications* (5th ed.). Pearson. Chapter 1: Linear Equations in Linear Algebra; Chapter 2: Matrix Algebra.

3. "Linear transformation" (2025). In *Wikipedia*. Retrieved October 5, 2025, from https://en.wikipedia.org/wiki/Linear_transformation

4. "Transformation matrix" (2025). In *Wikipedia*. Retrieved October 5, 2025, from https://en.wikipedia.org/wiki/Transformation_matrix

5. "Rotation matrix" (2025). In *Wikipedia*. Retrieved October 5, 2025, from https://en.wikipedia.org/wiki/Rotation_matrix

6. Strang, G. (2016). *Introduction to Linear Algebra* (5th ed.). Wellesley-Cambridge Press. Chapter 2: Solving Linear Equations; Chapter 6: Eigenvalues and Eigenvectors.

---

# Appendix: Complete MATLAB Code

Below is the complete MATLAB script used to generate all visualizations for this project. The code is organized into sections corresponding to each transformation type.

```matlab
%% The Art of Linear Transformations - Project D
% MAS 3105 Computational Linear Algebra
% Author: Adam M. Nuccio
% Date: Fall 2025

%% Setup: Define Unit Square
% The unit square has vertices at (0,0), (0,1), (1,1), (1,0)
% First row = x1 coordinates, second row = x2 coordinates
B = [0, 0, 1, 1;
     0, 1, 1, 0];

%% Section 1: Rotation by theta = pi/6 (30 degrees)
fprintf('=== Rotation by pi/6 ===\n');

% Define rotation matrix
theta = pi/6;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

fprintf('Rotation matrix:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Eigenvalues: %.4f + %.4fi, %.4f - %.4fi\n', ...
    real(eig(A)), imag(eig(A)));

% Visualize successive rotations
figure(1);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Rotation by \theta = \pi/6 (30°)')

colors = ['y', 'r', 'g', 'b', 'm', 'k', 'c', 'y', 'r', 'g', 'b', 'm'];
for k = 1:12
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k')
end
hold off

fprintf('After 12 rotations, angle = %d degrees\n', 12*30);
fprintf('Press any key to continue...\n\n');
pause;

%% Section 2a: Rotation by theta = pi/4 (45 degrees)
fprintf('=== Rotation by pi/4 ===\n');

theta = pi/4;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

fprintf('Expected full rotation after %d iterations\n', round(2*pi/theta));

figure(2);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Rotation by \theta = \pi/4 (45°)')

colors = ['y', 'r', 'g', 'b', 'm', 'k', 'c', 'y'];
for k = 1:8
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k')
end
hold off

fprintf('Press any key to continue...\n\n');
pause;

%% Section 2b: Rotation by theta = pi/12 (15 degrees)
fprintf('=== Rotation by pi/12 ===\n');

theta = pi/12;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

fprintf('Expected full rotation after %d iterations\n', round(2*pi/theta));

figure(3);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Rotation by \theta = \pi/12 (15°)')

colors = 'ymrgbck';
for k = 1:24
    C = A^k * B;
    color_idx = mod(k-1, 7) + 1;
    patch(C(1,:), C(2,:), colors(color_idx), 'EdgeColor', 'k')
end
hold off

fprintf('Press any key to continue...\n\n');
pause;

%% Section 3a: Shear Transformation
fprintf('=== Shear Transformation ===\n');

A = [1, 2;
     0, 1];

fprintf('Shear matrix:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Eigenvalues: %.4f, %.4f\n', eig(A));

figure(4);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 1.5)
hold on
axis([-2, 15, -0.5, 1.5])
axis equal
grid on
xlabel('x_1')
ylabel('x_2')
title('Shear Transformation')

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k', 'LineWidth', 1.5)
    fprintf('Iteration %d: Top-right corner at (%.1f, %.1f)\n', ...
        k, C(1,3), C(2,3));
end
hold off

fprintf('Press any key to continue...\n\n');
pause;

%% Section 3b: Scaling Transformation
fprintf('=== Scaling Transformation ===\n');

A = [1/2, 0;
     0,   1/2];

fprintf('Scaling matrix:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Scale factor: %.2f\n', A(1,1));

figure(5);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 1.5)
hold on
axis([0, 1.2, 0, 1.2])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Scaling Transformation (factor = 1/2)')

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k', 'LineWidth', 1.5)
    fprintf('Iteration %d: Side length = %.4f\n', k, (0.5)^k);
end
hold off

fprintf('Press any key to continue...\n\n');
pause;

%% Section 3c: Swap/Reflection Transformation
fprintf('=== Swap/Reflection Transformation ===\n');

A = [0, 1;
     1, 0];

fprintf('Swap matrix:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Eigenvalues: %.4f, %.4f\n', eig(A));
fprintf('Note: A^2 = I (involution)\n');

figure(6);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 2)
hold on
axis([-0.2, 1.2, -0.2, 1.2])
axis square
grid on
xlabel('x_1')
ylabel('x_2')
title('Reflection across x_2 = x_1')

% Draw reflection line
plot([0, 1.2], [0, 1.2], 'r--', 'LineWidth', 2)

% First reflection
C = A * B;
patch(C(1,:), C(2,:), 'y', 'EdgeColor', 'k', 'LineWidth', 2)

% Second reflection (returns to original)
C2 = A * A * B;
patch(C2(1,:), C2(2,:), 'r', 'EdgeColor', 'k', ...
    'LineWidth', 2, 'FaceAlpha', 0.3)

legend('Original', 'Line x_2=x_1', 'After A*B', 'After A^2*B', ...
    'Location', 'northwest')
hold off

fprintf('Press any key to continue...\n\n');
pause;

%% Section 3d: Rank-1 Nilpotent Transformation
fprintf('=== Rank-1 Nilpotent Transformation ===\n');

A = [2,   1;
    -4, -2];

fprintf('Nilpotent matrix:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Rank: %d\n', rank(A));
fprintf('Eigenvalues: %.4f, %.4f\n', eig(A));
fprintf('Checking A^2:\n');
disp(A^2);

figure(7);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 2)
hold on
axis([-1, 3, -6, 2])
axis equal
grid on
xlabel('x_1')
ylabel('x_2')
title('Rank-1 Nilpotent Transformation')

% First application: collapse to line
C = A * B;
patch(C(1,:), C(2,:), 'y', 'EdgeColor', 'r', 'LineWidth', 3)

% Draw column space direction
plot([0, 2], [0, -4], 'g--', 'LineWidth', 2)

% Second application: collapse to origin
C2 = A * A * B;
plot(C2(1,:), C2(2,:), 'ro', 'MarkerSize', 15, ...
    'LineWidth', 3, 'MarkerFaceColor', 'r')

legend('Original square', 'After A*B (line)', 'Column space', ...
    'After A^2*B (origin)', 'Location', 'southeast')
hold off

fprintf('The square collapses to a line, then to the origin.\n');
fprintf('Press any key to continue...\n\n');
pause;

%% Section 4: Artistic Composition
fprintf('=== Artistic Composition: Spiral Pattern ===\n');

% Combine rotation with scaling and shear
theta = pi/16;  % 11.25 degree rotation
R = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

S = [1.08, 0.15;   % Slight scaling + shear
     0.05, 1.08];

A = S * R;  % Composition

fprintf('Composition matrix A = S * R:\n');
disp(A);
fprintf('Determinant: %.4f\n', det(A));
fprintf('Eigenvalues: %.4f ± %.4fi\n', real(eig(A)(1)), imag(eig(A)(1)));
fprintf('Magnitude of eigenvalues: %.4f\n', abs(eig(A)(1)));

figure(8);
clf;
axis([-20, 20, -20, 20])
axis square
hold on
grid on
xlabel('x_1')
ylabel('x_2')
title('Artistic Composition: Expanding Spiral')

colors = 'cymrgbk';
for k = 0:50
    C = A^k * B;
    color_idx = mod(k, 7) + 1;
    patch(C(1,:), C(2,:), colors(color_idx), 'EdgeColor', 'k')
    
    % Stop if squares get too large
    if max(abs(C(:))) > 25
        fprintf('Stopping at iteration %d (squares too large)\n', k);
        break;
    end
end
hold off

fprintf('Spiral created by composing rotation with expansion.\n');
fprintf('\n=== End of Program ===\n');
```

/// Cursor: This complete MATLAB script generates all figures and demonstrates all transformations systematically. The code includes comments explaining each section and prints diagnostic information to the console.

---

**End of Report**

/// NOTES FOR LATEX CONVERSION:
/// - Convert section headers to \section{}, \subsection{} commands
/// - Wrap math in \( ... \) for inline and \[ ... \] or equation environment for display
/// - Use listings package for MATLAB code blocks
/// - Use graphicx package for figures with \includegraphics
/// - Generate nomenclature with nomencl package or manual tabular
/// - Use biblatex or manual thebibliography for references
/// - Add proper page numbering and formatting

