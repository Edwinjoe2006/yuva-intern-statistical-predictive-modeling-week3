# Yuva Intern – Virtual R Data Analyst Internship

## Week 3: Statistical Analysis and Predictive Modeling using R

**Student:** Edwin joe.M

This repository contains my Week 3 internship project focused on statistical analysis, hypothesis testing, logistic regression, cross-validation, model diagnostics and predictive performance evaluation using R.

### Objective

The objective is to investigate statistical relationships in the Titanic passenger dataset and build a classification model to predict passenger survival.

### Dataset

The Titanic dataset contains passenger survival status, passenger class, sex, age, family information, fare and embarkation details. The cleaned dataset from Week 1 is reused so that Week 3 can focus on statistical modeling.

### Statistical Analysis

The project includes:

- Descriptive statistics
- Correlation analysis
- Shapiro-Wilk normality test
- Chi-square test of independence
- Welch two-sample t-test
- Pearson correlation test

### Hypotheses

**Chi-square test**

- H0: Sex and survival are independent.
- H1: Sex and survival are associated.

**Welch t-test**

- H0: Mean age is equal between survivors and non-survivors.
- H1: Mean age differs between survivors and non-survivors.

### Predictive Model

A **logistic regression classification model** is developed because the target variable, survival, is binary.

Predictors include:

- Passenger class
- Sex
- Age
- Siblings/spouses
- Parents/children
- Fare
- Embarkation port
- Family size
- Is-alone indicator

### Validation

The project uses:

- 80/20 train-test split
- 5-fold cross-validation
- Confusion matrix
- Accuracy
- Precision
- Recall
- F1 score
- ROC-AUC
- ROC curve
- Diagnostic analysis

### Model Performance

Using a stratified 5-fold cross-validation workflow, the classification model achieved approximately:

- Accuracy: 0.805
- Precision: 0.769
- Recall: 0.702
- F1 Score: 0.734
- ROC-AUC: 0.855
- Mean 5-fold accuracy: 0.805
- Cross-validation SD: 0.021

Exact R results can vary slightly depending on the train/test split and package versions.

### Repository Structure

```text
yuva-intern-statistical-predictive-modeling-week3/
│
├── code/
│   └── week3_statistical_predictive_modeling.R
│
├── data/
│   ├── week3_modeling_data.csv
│   ├── cross_validation_scores.csv
│   └── model_performance_metrics.csv
│
├── outputs/
│   ├── 01_confusion_matrix.png
│   ├── 02_cross_validation_accuracy.png
│   ├── 03_survival_by_sex_hypothesis.png
│   ├── 04_age_by_survival_boxplot.png
│   ├── 05_correlation_matrix.png
│   ├── 06_binned_residual_diagnostic.png
│   └── 07_roc_curve.png
│
├── report/
│   └── Week3_Statistical_Analysis_and_Predictive_Modeling_Report.docx
│
└── README.md
```

### Tools

- R
- RStudio
- tidyverse
- caret
- pROC
- glm / Logistic Regression
- GitHub

### Interpretation

The statistical tests provide evidence about associations in the dataset, while the logistic regression model provides a probability-based classification of survival. The confusion matrix and ROC-AUC show how well the model distinguishes survivors from non-survivors. Cross-validation is used to reduce dependence on one particular split and provide a more reliable estimate of predictive performance.

### Potential Improvements

Future work could compare logistic regression with Random Forest, Gradient Boosting or Support Vector Machine models. Hyperparameter tuning, feature selection, class-imbalance handling and repeated cross-validation could also be investigated.

### Internship

**Program:** Virtual R Data Analyst Internship  
**Organization:** Yuva Intern  
**Task:** Week 3 – Statistical Analysis and Predictive Modeling using R
