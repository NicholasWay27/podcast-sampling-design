# How long is a typical podcast episode?

How much precision do we lose if four people draw episodes separately, and what changes when the same episode appears twice?

**The estimated mean is 157.725 minutes using repeated systematic sampling.** A second design yields 155.947 minutes. The point estimates differ by less than two minutes, while the designs differ in sample size and precision.

![The systematic sample interval spans 154.86 to 160.59 minutes. Four independent draws yield 152.21 to 159.68.](figure.svg)

| Design | Selections | Distinct episodes | SE in minutes | Approximate 95% interval |
|---|---:|---:|---:|---:|
| 40 systematic starts | 400 | 400 | 1.418 | 154.86–160.59 |
| Four draws of 75 | 300 | 283 | 1.898 | 152.21–159.68 |

## What the audit changed

The original systematic interval was inconsistent with the start-level variation. I recovered the 40 starts from episode numbers modulo 220, checked ten episodes per start and reproduced the selections from the seeds. For an equal-probability sample of 40 out of 220 starts, the variance of the mean is the sample variance of start means times (1 − 40/220) / 40. The interval uses 39 degrees of freedom.

Each comparison draw selected 75 distinct numbers from 2,200 without replacement. Different draws could overlap. Keep the 17 extra selections to preserve the estimator. Under independent restarts, the variance of the four-draw average is the sum of the four finite-population-corrected draw variances divided by 16. The interval uses a Satterthwaite approximation. For a new study requiring 300 unique episodes, make a single draw and distribute the work.

The files share 47 episodes. One duration differs by 24 minutes. The discrepant value could move the systematic estimate by 0.06 minutes if replaced. Both files retain their recorded values. The two designs have unequal budgets and shared measurement issues, so the smaller SE alone cannot establish a universally better design.

## Reproduce

Run `Rscript --vanilla run.R` followed by `Rscript --vanilla tests.R` from the repository root. Tested with R 4.5.3. Only standard R packages are used. The local renv lockfile records the environment. The build runs offline and regenerates the chart and numerical report.

[summary.R](summary.R) contains only aggregate moments and checks. To audit authorized copies, run `Rscript --vanilla prepare.R SYSTEMATIC.csv COMPARISON.csv check.R` with external files and a new output path. Both inputs require episode_number, duration_raw in hours.minutes notation, and total_minutes. Keep the original four consecutive blocks of 75 in the comparison file. The audit verifies seeds 123 for systematic sampling and 123, 456, 789 and 321 for the four blocks.

## Source and contribution

This is an AI-assisted reanalysis of a Penn State STAT 506 team study. The team recorded durations of numbered Joe Rogan Experience episodes using Spotify and archival supplements. The frame covers numbers 1–2,200. Recording dates were not verified. The sampling audit and interval reconstruction are new. Individual collection credit is shared. No episode-level records, media or class submission are distributed.
