# Does Caffeine Really Affect Sleep? A Statistical Analysis

Testing whether coffee and caffeine predict sleep duration, or whether stress and lifestyle matter more, using hypothesis tests, regression and ANOVA in R.

Graduate statistics coursework, University of Central Oklahoma (Fall 2025).

## Data
Synthetic dataset of **10,000 adults** from several countries, covering:
- **Sleep:** hours per night (response), sleep quality
- **Caffeine:** daily coffee cups, caffeine (mg)
- **Health and lifestyle:** stress level, health issues, BMI, heart rate, physical activity, smoking, alcohol
- **Demographics:** age, gender, occupation

## Research questions
1. Do smokers and non-smokers sleep different amounts?
2. Do people who drink alcohol sleep different amounts?
3. Does caffeine predict sleep duration?
4. Do health and lifestyle factors improve the prediction beyond caffeine?
5. Does sleep differ across health-issue levels (None, Mild, Moderate, Severe)?
6. Does the spread of sleep duration differ across those groups?

## Methods
- **Welch two-sample t-tests** for smoking and alcohol
- **Multiple linear regression** with global F-tests: a caffeine-only model, then a full model adding stress, BMI, heart rate and activity
- **One-way ANOVA** across health-issue groups
- Tests of equal variance across groups

## Results
- **Smoking and alcohol:** no significant difference in sleep (p = 0.42 and p = 0.74).
- **Caffeine:** statistically significant but explained only **3.6%** of the variation in sleep (adjusted R² = 0.036).
- **Adding lifestyle factors** raised that to **64%** (adjusted R² = 0.64).
- **Stress was the main driver.** Low-stress people slept about 2.8 hours more per night than high-stress people, holding other factors constant.

**Takeaway:** caffeine is statistically linked to sleep but matters very little in practice. Stress matters far more.

## Tools
R, R Markdown

## Files
- `Project_Report_Stat.Rmd`: code
- `Project_Report_Stat.html`: rendered report
