# Statistical Hypothesis Testing and Classification Metrics

## 1. General 7-Step Procedure for Hypothesis Tests
1. Select test statistic \(T\).
2. Define null hypothesis \(H_0\) and alternative \(H_1\).
3. Find the sampling distribution of \(T\) under \(H_0\).
4. Choose significance level \(\alpha\) (e.g., 0.05, 0.01).
5. Compute test statistic \(t\) from sample data.
6. Determine the p-value.
7. Make a decision: reject or fail to reject \(H_0\).

## 2. Errors in Hypothesis Testing
- **Type I error (\(\alpha\))**: \(\alpha = P(\text{reject } H_0 \mid H_0 \text{ true})\).
- **Type II error (\(\beta\))**: \(\beta = P(\text{fail to reject } H_0 \mid H_0 \text{ false})\).
- **Power**: \(1 - \beta = P(\text{reject } H_0 \mid H_0 \text{ false})\).

## 3. Significance Level (\(\alpha\))
- Probability of rejecting \(H_0\) when \(H_0\) is true.
- Defines the tail area(s) of the sampling distribution beyond the critical value(s).
- Used to set critical values, control Type I error, and decide whether \(p \le \alpha\).

## 4. Two-Sample t-Test Simulation
- Compares two normal samples: \(\mu_1=0.3, \sigma_1=0.5\) vs \(\mu_2=0.7, \sigma_2=0.9\).
- Repeated for \(n = 10, 50, 100\).
- Smaller \(n\): low power, may fail to reject \(H_0\).
- Larger \(n\): higher power, narrower confidence intervals, stronger evidence against \(H_0\).

## 5. Confusion Matrix Metrics
Given \(TN = 50\), \(FP = 10\), \(FN = 5\), \(TP = 100\):

- **Sensitivity (TPR)** \(= \frac{TP}{TP + FN} = \frac{100}{105} \approx 0.9524\) (95.24%)
- **Specificity (TNR)** \(= \frac{TN}{TN + FP} = \frac{50}{60} \approx 0.8333\) (83.33%)
- **Precision (PPV)** \(= \frac{TP}{TP + FP} = \frac{100}{110} \approx 0.9091\) (90.91%)

## 6. Prevalence and PPV
- **Prevalence** \(= \frac{TP + FN}{N} = \frac{105}{165} \approx 0.6364\) (63.64%).
- **PPV depends on prevalence**:

$$
\mathrm{PPV} = \frac{\text{Sensitivity} \times \text{Prevalence}}{\text{Sensitivity} \times \text{Prevalence} + (1 - \text{Specificity}) \times (1 - \text{Prevalence})}
$$

- As prevalence decreases, false positives dominate true positives, lowering PPV even with fixed sensitivity and specificity.