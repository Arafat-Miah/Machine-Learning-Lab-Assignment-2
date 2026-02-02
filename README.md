# Machine Learning – Online Labs  
## Assignment 2: Optimization Methods

**Course:** 521289S Machine Learning (Spring 2026)  
**Platform:** MATLAB Grader  
**Language:** MATLAB  
**Author:** Arafat Miah  

---

## Overview

This repository documents my complete work for **Assignment 2** of the *Machine Learning – Online Labs* course.  
The assignment focuses on core **optimization techniques** that are fundamental to machine learning model training, including gradient-based methods, second-order optimization, and automatic differentiation.

All tasks were implemented as standalone **MATLAB functions**, strictly following the function definitions, constraints, and testing requirements specified in MATLAB Grader.

---

## Assignment Coverage

This assignment consists of **five tasks**, all of which have been completed:

1. **Global Optimization**  
   Implemented a global search strategy to explore the objective function landscape and avoid poor local minima.

2. **Coordinate Search**  
   Implemented a derivative-free optimization method that minimizes the function by iteratively optimizing one coordinate direction at a time.

3. **Gradient Descent**  
   Implemented standard gradient descent using an explicitly provided gradient function, including full tracking of cost and parameter history.

4. **Newton’s Method**  
   Implemented the regularized Newton’s method using second-order derivative information (Hessian), demonstrating faster convergence compared to first-order methods.

5. **Gradient Descent with Automatic Differentiation**  
   Extended gradient descent to compute gradients automatically using MATLAB’s automatic differentiation tools (`dlarray`, `dlgradient`, `dlfeval`), without supplying an explicit gradient function, while preserving identical optimization behavior and history tracking.

---

## What I Learned

Through this assignment, I developed a strong practical understanding of:

- Numerical optimization principles used in machine learning
- Differences between first-order and second-order optimization methods
- The role of regularization in Newton-based methods
- How automatic differentiation replaces manual gradient computation
- Writing reproducible, testable, and grader-compliant scientific code
- Tracking optimization dynamics through cost and parameter histories

This work strengthened my ability to translate **mathematical optimization theory into correct, efficient, and verifiable MATLAB implementations**, which is essential for real-world machine learning workflows.

---

## MATLAB Grader Compliance

All implementations:

- Follow the **exact function signatures** required by MATLAB Grader
- Run for a **fixed number of iterations** (`max_iter`)
- Do **not** use convergence-based stopping criteria
- Return the **final iterate**, as required by the grader
- Correctly handle vectorized inputs and history tracking

---

## Repository Purpose & Academic Integrity

This repository is created **solely to demonstrate the knowledge and practical skills I gained** in machine learning optimization during this course.

The code is:
- ❌ **Not intended for reuse, redistribution, or submission by others**
- ❌ **Not shared for the purpose of passing coursework or assessments**
- ✅ **Maintained as a personal academic and technical portfolio artifact**

Any use of this material should respect academic integrity policies and course regulations.

---

## Repository Structure

```text
Machine-Learning-Lab-Assignment-2/
│
├── task-1-global-optimization.m
├── task-2-coordinate-search.m
├── task-3-gradient-descent.m
├── task-4-newtons-method.m
├── task-5-gradient-descent-ad.m
└── README.md
