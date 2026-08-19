# Week 3 Task: Statistical Analysis and Predictive Modeling using R
# Yuva Intern - Virtual R Data Analyst Internship
# Student: Edwin joe.M
# Dataset: Titanic Passenger Dataset

library(tidyverse)
library(caret)
library(pROC)

set.seed(42)

# 1. Load the Week 1 cleaned dataset
titanic <- read.csv("../data/week3_modeling_data.csv", stringsAsFactors = FALSE)

# Convert categorical variables to factors
titanic$sex <- factor(titanic$sex)
titanic$embarked <- factor(titanic$embarked)
titanic$survived <- factor(titanic$survived, levels = c(0,1),
                            labels = c("No","Yes"))

# 2. Exploratory statistical analysis
summary(titanic)
str(titanic)

# Correlation between numerical variables
numeric_data <- titanic %>%
  select(pclass, age, sibsp, parch, fare, family_size, is_alone)

cor(numeric_data, use = "complete.obs")

# Normality check for Age
# Shapiro-Wilk is used on a sample when the dataset is large.
set.seed(42)
age_sample <- sample(titanic$age, min(500, nrow(titanic)))
shapiro.test(age_sample)

# 3. Hypothesis test 1: Chi-square test
# H0: Sex and survival are independent.
# H1: Sex and survival are associated.
sex_survival_table <- table(titanic$sex, titanic$survived)
chi_result <- chisq.test(sex_survival_table)
chi_result

# 4. Hypothesis test 2: Welch two-sample t-test
# H0: Mean age is equal for survivors and non-survivors.
# H1: Mean age differs between the two groups.
t_test_result <- t.test(age ~ survived, data = titanic)
t_test_result

# 5. Correlation test
# H0: Pearson correlation between age and survival is zero.
# Note: survived is binary, so this is a descriptive point-biserial-equivalent
# correlation; it is used only as an exploratory association measure.
cor.test(titanic$age, as.numeric(titanic$survived == "Yes"),
         method = "pearson")

# 6. Train/test split
set.seed(42)
train_index <- createDataPartition(titanic$survived, p = 0.80, list = FALSE)
train <- titanic[train_index, ]
test <- titanic[-train_index, ]

# 7. Logistic regression
model <- glm(
  survived ~ pclass + sex + age + sibsp + parch +
    fare + embarked + family_size + is_alone,
  data = train,
  family = binomial
)

summary(model)

# 8. Five-fold cross-validation on training data
control <- trainControl(
  method = "cv",
  number = 5,
  classProbs = TRUE,
  savePredictions = "final",
  summaryFunction = twoClassSummary
)

set.seed(42)
cv_model <- train(
  survived ~ pclass + sex + age + sibsp + parch +
    fare + embarked + family_size + is_alone,
  data = train,
  method = "glm",
  family = binomial,
  metric = "ROC",
  trControl = control
)

cv_model
cv_model$results

# 9. Test-set prediction
test_prob <- predict(model, newdata = test, type = "response")
test_pred <- ifelse(test_prob >= 0.5, "Yes", "No")
test_pred <- factor(test_pred, levels = c("No","Yes"))

confusionMatrix(test_pred, test$survived, positive = "Yes")

# 10. ROC-AUC
roc_obj <- roc(
  response = test$survived,
  predictor = test_prob,
  levels = c("No","Yes"),
  direction = "<"
)
auc(roc_obj)
plot(roc_obj, main = "ROC Curve - Logistic Regression")

# 11. Diagnostic plots
par(mfrow = c(2,2))
plot(model)

# 12. Export summary outputs
write.csv(as.data.frame(cv_model$results),
          "../data/cross_validation_results_R.csv",
          row.names = FALSE)
