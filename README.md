# Engine Size and Fuel Consumption in Canadian Vehicles

**Multiple linear regression and model diagnostics in R** · Siting Tong · Vanderbilt University, Fall 2026

## Research question

Among 2025 Canadian light-duty vehicle configurations, how is engine size associated with combined fuel consumption after accounting for vehicle class?

The dataset includes 701 complete vehicle configurations across 13 classes. The outcome is standardized combined fuel consumption in L/100 km. The main predictor is engine size in liters, with vehicle class included as a categorical covariate.

## Main results

| Metric | Original report result |
| --- | ---: |
| Class-adjusted engine-size coefficient | 1.5841 L/100 km per liter |
| Conventional standard error | 0.0628 |
| HC3 robust standard error | 0.0698 |
| R² | 0.6629 |
| Adjusted R² | 0.6565 |
| Incremental R² beyond vehicle class | 0.3125 |
| Residual standard error | 1.65 L/100 km |

Holding vehicle class fixed, an additional liter of engine size was associated with approximately 1.58 L/100 km greater rated combined fuel consumption (p < .001). This is an observational association, not the causal effect of modifying an engine. R² describes in-sample fit, not held-out predictive performance.

![Engine size and fuel consumption](figures/engine_size_scatter.png)

![Fuel consumption by vehicle class](figures/fuel_by_class.png)

## Modeling and sensitivity analysis

- Fitted a multiple linear regression with vehicle class as a factor (Compact reference level).
- Checked residuals, normality, variance, collinearity, influential observations and possible manufacturer-level dependence.
- Compared the original model with a model excluding influential observations, a manufacturer-adjusted model, HC3 robust standard errors and a quadratic engine-size term.
- Retained the simpler class-adjusted model to address the stated research question; diagnostic limitations remained.

![Residuals versus fitted values](figures/residuals_vs_fitted.png)

## Interactive report

Open the included `index.html` in a local web browser for the original interactive Plotly figures and fuel-consumption prediction explorer. For a public portfolio, GitHub Pages can serve this file from the repository root if course publication is permitted. The static HTML is the previously rendered original artifact, not a newly rendered version of the source in this package.

## Reproduce

Install R, Pandoc (included with RStudio), and the packages:

```r
install.packages(c("tidyverse", "lmtest", "car", "sandwich", "plotly", "rmarkdown", "knitr"))
```

Follow the [data instructions](data/README.md), then run from the repository root:

```bash
Rscript render.R
```

The original report and interactive R Markdown sources are in `reports/`. The figures above are extracted from the original PDF. The latest uploaded source files and HTML are preserved. The supplied CSV was independently checked using Python/statsmodels; the main coefficient, R² and HC3 standard error reproduce the original values. R is unavailable here, so the R Markdown sources have not been reknitted. The HTML is the user-supplied rendered version; byte-for-byte equivalence to a new render is not established.

## Portfolio extension: manufacturer-clustered inference

The original report notes possible within-manufacturer dependence. HC3 adjusts for heteroskedasticity, not within-manufacturer correlation. As a separate post-course sensitivity check, I compare standard errors for the same model across 39 manufacturers using a finite-sample-corrected cluster covariance estimate and a t reference distribution with 38 degrees of freedom.

| Standard error method | Engine-size slope | SE | 95% CI |
| --- | ---: | ---: | ---: |
| Conventional | 1.5841 | 0.0628 | [1.461, 1.707] |
| HC3 | 1.5841 | 0.0698 | [1.447, 1.721] |
| Manufacturer-clustered | 1.5841 | 0.1462 | [1.288, 1.880] |

The positive association persists, but uncertainty is substantially larger. Cluster inference assumes independence between manufacturers and does not eliminate confounding or establish causality. This is a portfolio addition, not a claim about instructor feedback. The original HTML does not contain this later check. `Rscript sensitivity.R` is the R implementation (not executed here); `python audit.py` reproduces the shipped `results/inference.csv` with Python and statsmodels after `python -m pip install -r requirements.txt`.

## Limitations

The data reflect laboratory ratings rather than real-world driving. Fuel type, transmission and cylinder count were not included in the retained model; within-manufacturer dependence and residual departures from assumptions may affect inference. Some vehicle classes are small. Findings are specific to the observed 2025 Canadian configurations.

## Project context

Adapted from DS 3100: Fundamentals of Data Science, Analysis Report 2. Original R Markdown and interactive report retain the course's generative AI disclosure. Portfolio documentation, the independent Python audit and the R sensitivity extension were prepared with AI assistance and should be reviewed by the author before public release. Confirm course permission before public release.
