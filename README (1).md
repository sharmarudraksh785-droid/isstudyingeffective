# Beginner R Data Analysis Project: Student Exam Performance

A small, self-contained project for practicing the core R data analysis
workflow: **import → explore → clean → analyze → visualize → interpret.**

## Files

| File | Purpose |
|---|---|
| `student_scores.csv` | Synthetic dataset of 60 students |
| `analysis.R` | Full R script with comments, step by step |

## Dataset

Each row is one student:

- `student_id` — unique ID
- `gender` — Male / Female
- `study_hours` — hours studied per week
- `attendance_pct` — class attendance percentage
- `exam_score` — final exam score (0–100)

The data is synthetic but built so that studying more and attending more
class **both push the score up**, with some random noise, plus a few
missing values on purpose — so you get practice cleaning data like you
would with a real dataset.

## What you'll practice

1. **Importing data** with `read.csv()`
2. **Exploring** structure with `str()`, `summary()`, `head()`
3. **Cleaning** missing values with `is.na()` / `na.omit()`
4. **Descriptive stats**: mean, median, standard deviation, grouped
   summaries with `dplyr`
5. **Visualization** with `ggplot2`: histogram, scatter plot with a
   trend line, boxplot by group
6. **Correlation** between variables
7. **Simple linear regression** with `lm()` and reading a model summary

## How to run it

1. Install R (and optionally RStudio) if you haven't: https://posit.co/download/rstudio-desktop/
2. Open R/RStudio and set your working directory to this folder, or open
   the folder as an RStudio project.
3. Install the two packages used (only needed once):
   ```r
   install.packages(c("ggplot2", "dplyr"))
   ```
4. Open `analysis.R` and run it section by section (in RStudio: place
   your cursor in a line and press Ctrl+Enter / Cmd+Enter) so you can see
   what each step produces.

## Ideas to extend it (once you're comfortable)

- Instead of dropping missing rows, fill them in with the column mean
  (`students$attendance_pct[is.na(students$attendance_pct)] <- mean(students$attendance_pct, na.rm = TRUE)`).
- Add a new column, e.g. `pass = exam_score >= 60`, and make a bar chart
  of pass rate by gender.
- Try `facet_wrap(~ gender)` on the scatter plot to compare trends by
  group visually.
- Swap in a real dataset (Kaggle has many beginner-friendly CSVs) and
  reuse the same script structure.
