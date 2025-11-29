# Compound-Poisson-process
## ⚛️ Compound Poisson-Exponential Process Simulator (S(t))

This repository hosts an interactive **R Shiny application** that simulates and analyzes the **Compound Poisson Process** ($S(t)$). This is a critical stochastic model used when the total accumulated value depends on both the **timing** (frequency) and **magnitude** of random events.

In this specific implementation, both the interarrival times and the jump sizes are governed by exponential distributions.

---

### 🔬 The Mathematical Model

The total accumulated process value $S(t)$ is defined as the sum of a random number of independent jump sizes:

$$S(t) = \sum_{i=1}^{N(t)} X_i$$

| Component | Role | Distribution | Governing Parameter |
| :--- | :--- | :--- | :--- |
| **$N(t)$** (Jump Count) | **Frequency** of events. | $\text{Poisson}(\lambda t)$ | **$\lambda$** (Interarrival Time Rate) |
| **$X_i$** (Jump Size) | **Magnitude** of each event. | $\text{Exponential}(\gamma)$ | **$\gamma$** (Jump Size Rate) |

---

### 💡 Understanding the Parameters

The parameters $\lambda$ and $\gamma$ directly determine the behavior of the process $S(t)$:

* **$\lambda$ (Interarrival Time Rate):** $\lambda$ controls the **frequency** of jumps. Increasing $\lambda$ makes jumps occur more often, significantly increasing the expected total value.
* **$\gamma$ (Jump Size Rate):** $\gamma$ controls the **magnitude** of each jump. The average jump size is $1/\gamma$. Increasing $\gamma$ means the jumps become smaller, decreasing the expected total value.

---

### ✨ Key Features & Learning Outcomes

The application is designed to be a powerful tool for visual and analytical learning.

#### 1. Central Limit Theorem (CLT) Demonstration

By increasing the **Time Horizon ($t$)**, users can observe the **Central Limit Theorem** in action: the histogram of $S(t)$ transitions from a highly skewed shape to a symmetric **Normal Distribution** (shown by the red overlay).

#### 2. Parameter Sensitivity

Users can instantly manipulate the parameters $\lambda$ and $\gamma$ to see their impact on the distribution:

* **Increasing $\lambda$ or $t$**: **Increases** the Mean $E[S(t)] = \lambda t / \gamma$ and Variance, causing the distribution to shift right and widen.
* **Increasing $\gamma$**: **Decreases** the Mean and Variance, as the average jump size becomes smaller.

#### 3. Analytical Validation

The dedicated analysis tab displays the theoretical moments, confirming the simulation results:

* **Mean:** $E[S(t)] = \frac{\lambda t}{\gamma}$
* **Variance:** $Var[S(t)] = \frac{2\lambda t}{\gamma^2}$

---

### 🌍 Real-Life Applications

The Compound Poisson Process is a widely used model for aggregating risk:

* **Actuarial Science:** Modeling the **total aggregate claims** paid out by an insurer.
* **Finance:** Modeling the **total impact of random price shocks or events** over a given period (e.g., in jump-diffusion models).
* **Reliability Engineering:** Modeling the total accumulated downtime or service required for a complex system.

