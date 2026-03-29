# Parameter Estimation for a Stochastic Delay-Differential Equation (SDDE)

## Overview
This project demonstrates simulation-based recovery of drift and volatility parameters for a stochastic delay-differential equation (SDDE) from noisy sample paths.

The goal is to infer latent dynamics from stochastic data and validate the inferred model via forward simulation.

We consider the SDDE
\[
dX(t) = (\mu_0 X(t) + \mu_1 X(t-τ))\,dt + \sigma\,dW(t),
\]
with known delay τ and unknown parameters μ₀, μ₁, σ.

---

## Method
1. **Data generation**  
   Multiple sample paths are simulated using an Euler–Maruyama discretisation with fixed delay.

2. **Volatility estimation**  
   The volatility parameter σ is estimated via quadratic variation of the process increments.

3. **Drift estimation**  
   Drift coefficients (μ₀, μ₁) are estimated using least-squares regression on the discretised dynamics.

4. **Validation**  
   The learned parameters are validated by simulating the corresponding deterministic delayed system and comparing:
   - the recovered trajectory,
   - the original dynamics,
   - uncertainty bands induced by the estimated volatility.

---

## Results
The inferred parameters closely match the ground truth across multiple stochastic trials.  
Forward simulations using the learned model reproduce the qualitative behaviour of the original system, including delayed feedback effects and stochastic spread.

The figure below shows:
- simulated stochastic trajectories,
- deterministic dynamics using true parameters,
- deterministic dynamics using learned parameters,
- volatility-based uncertainty bands.

![Parameter recovery and validation](ML_SDDE_100.png)

---

## Why This Matters
This experiment mirrors a common quantitative research workflow:
- infer latent model structure from noisy data,
- separate signal from stochastic variability,
- stress-test learned dynamics via simulation.

The same principles apply broadly to problems involving noisy time-series data, delayed response, and model validation under uncertainty.

---

## Implementation Notes
- Language: MATLAB
- Numerical method: Euler–Maruyama
- Emphasis is on robustness and interpretability rather than optimisation or machine learning.

---

## Files
- `sdde_parameter_estimation.m` — main simulation and estimation script
- `ML_SDDE_100.png` — visual comparison of true vs learned dynamics
