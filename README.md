# Numerical Analysis Portfolio

MATLAB implementations of core numerical methods completed as part of an undergraduate Numerical Analysis course (Math 135A). Includes three shorter assignments focused on foundational algorithms and three projects that extend these concepts to more complex problems.

---

## Files

- **horners_alg.mlx(.m)** – Implements Horner’s method for efficient polynomial evaluation and the Complete Horner’s Algorithm for generating Taylor series coefficients about a point. Demonstrates both accuracy and computational efficiency compared to naive polynomial evaluation.

- **math135a_project_1.mlx(.m)** – Applies the Complete Horner’s Algorithm to generate Taylor series coefficients for a given polynomial around a point, and implements a custom decimal-to-octal conversion algorithm using successive division and multiplication. Demonstrates both numerical analysis concepts and number base transformations.

- **math135a_project_2.mlx(.m)** – Implements Gaussian elimination with scaled partial pivoting to solve general linear systems and a specialized tridiagonal solver for banded matrices. Demonstrates the impact of pivoting strategies on stability and highlights efficiency gains when exploiting matrix structure.

- **math135a_project_3.mlx(.m)** – Compares multiple root-finding algorithms—Bisection, Newton–Raphson, Secant, and Fixed-Point iteration—applied to nonlinear equations. Outputs iteration tables to illustrate differences in convergence behavior, sensitivity to initial guesses, and numerical stability.

- **naive_gaussian_elim.mlx(.m)** – Implements naive Gaussian elimination without pivoting to solve systems of linear equations, followed by back substitution. Demonstrates the basic elimination process and highlights potential numerical issues when pivoting is not applied.

- **newton_root_finding_demo.mlx(.m)** – Implements the Newton–Raphson method for solving nonlinear equations, with safeguards for small derivatives and convergence checks. Demonstrates quadratic convergence and sensitivity to initial guesses by testing multiple starting points on a complex function.


---

## Run

1. Open any `.mlx` file in MATLAB.  
2. Run all sections to see worked examples and iteration outputs.  
3. Each script prints iteration tables and/or solution vectors to illustrate convergence behavior, stability, and algorithm performance.  
