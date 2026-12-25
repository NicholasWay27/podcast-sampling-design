# Why I kept 300 observations of 283 podcast episodes

Four people can each draw 75 distinct episodes and still select some of the same ones. In our Penn State STAT 506 study, I found **17 repeat selections across draws**. Removing them would change how much weight each draw contributes to the estimate.

The four draws gave a mean of **155.947 minutes**. A second design, using 40 systematic starts, gave **157.725 minutes**. I went back to the sampling units to explain why the intervals differ.

![The systematic sample interval spans 154.86 to 160.59 minutes. Four independent draws yield 152.21 to 159.68.](figure.svg)

| Design | Selections | Distinct episodes | SE in minutes | Approximate 95% interval |
|---|---:|---:|---:|---:|
| 40 systematic starts | 400 | 400 | 1.418 | 154.86–160.59 |
| Four draws of 75 | 300 | 283 | 1.898 | 152.21–159.68 |

## Where the uncertainty comes from

**Systematic sample.** Our original interval didn’t agree with the variation between starts. I recovered each start from the episode number modulo 220, checked ten episodes per start and reproduced the selections from their seeds. With 40 of 220 possible starts sampled without replacement, the variance estimate is the variance of the 40 start means times `(1 − 40/220) / 40`. The t interval has 39 degrees of freedom.

**Four independent restarts.** Each draw sampled 75 of 2,200 episodes without replacement. A new draw made all numbers eligible again. I averaged the four means. For the variance of that average, I divided the sum of their finite-population-corrected variance estimates by 16. The interval uses a Satterthwaite approximation. If I needed 300 unique episodes next time, I’d make one draw and divide the collection work afterward.

## One duration differed by 24 minutes

The designs shared 47 episodes. For one of them, the files disagreed. Substituting the other duration would shift the systematic mean by 24/400, or **0.06 minutes**. I left both recorded values intact. Different sample sizes and overlapping episodes limit what the smaller standard error tells us about which design to use next time.

## Reproduce

Tested offline with R 4.5.3 and standard R packages. The renv lockfile records the environment. Run both commands from the repository root to regenerate the chart and report and run the tests.

```sh
Rscript --vanilla run.R
Rscript --vanilla tests.R
```

[summary.R](summary.R) contains only aggregate moments and checks. To audit authorized copies, run `Rscript --vanilla prepare.R SYSTEMATIC.csv COMPARISON.csv check.R` with external files and a new output path. Both inputs require episode_number, duration_raw in hours.minutes notation, and total_minutes. Keep the original four consecutive blocks of 75 in the comparison file. The audit verifies seeds 123 for systematic sampling and 123, 456, 789 and 321 for the four blocks.

## How we collected the data

Our team recorded durations for a sample from numbered *Joe Rogan Experience* episodes 1–2,200 using Spotify and archival supplements. Collection was shared and dates are unverified. My portfolio work focuses on the sampling audit and reconstructed intervals. I used AI to help code and check the calculations.
