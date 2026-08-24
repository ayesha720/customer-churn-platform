# Customer Churn Prediction

An end-to-end machine learning project for predicting customer churn using customer demographics, service information, contract details, and billing behavior.

The project includes data cleaning, SQL analysis, exploratory data analysis (EDA), feature preprocessing, multicollinearity analysis, model training, hyperparameter tuning, threshold analysis, and model comparison.

## Project Objective

The goal of this project is to identify customers who are at risk of leaving a telecommunications company.

Because missing a potential churner can be costly for a business, model evaluation focuses not only on accuracy but also on **Recall and F1-score for the churn class**.

---

## Dataset

The dataset contains **7,043 customers** and includes information about:

- Customer demographics
- Tenure
- Internet and phone services
- Contract type
- Payment method
- Monthly charges
- Total charges
- Customer churn status

### Target Variable

`Churn Value`

- `0` = Customer did not churn
- `1` = Customer churned

---

## Data Cleaning

The main preprocessing and cleaning steps included:

- Checked missing values
- Checked duplicate customers
- Converted `Total Charges` to a numerical format
- Handled blank values in `Total Charges`
- Removed unnecessary/leakage-related columns
- Preserved `CustomerID` for customer identification but excluded it from model training

After cleaning:

- **7,043 unique customers**
- **No missing values**

---

## Exploratory Data Analysis

### Categorical Features

Churn rates were analyzed across categorical customer characteristics.

Important patterns included:

- Month-to-month customers showed higher churn.
- Electronic check users showed relatively high churn.
- Fiber optic customers showed higher churn.
- Customers without tech support showed higher churn.
- Customers without a partner showed higher churn.

### Numerical Features

The numerical analysis focused on:

- `Tenure Months`
- `Monthly Charges`
- `Total Charges`

Key observations:

- Churned customers generally had shorter tenure.
- Churned customers had higher average monthly charges.
- Churned customers had lower average total charges.
- Total Charges showed a right-skewed distribution.

---

## Correlation Analysis

Important numerical correlations included:

| Relationship | Correlation |
|---|---:|
| Tenure Months vs Churn | -0.35 |
| Monthly Charges vs Churn | +0.19 |
| Total Charges vs Churn | -0.20 |
| Tenure Months vs Total Charges | +0.83 |

`Tenure Months` and `Total Charges` showed strong correlation, so multicollinearity was investigated before final model development.

---

## Multicollinearity Analysis

Variance Inflation Factor (VIF) was used to investigate multicollinearity.

| Feature | VIF |
|---|---:|
| Tenure Months | 5.84 |
| Monthly Charges | 3.22 |
| Total Charges | 9.51 |

A second Logistic Regression model was tested without `Total Charges`.

Removing the feature did not improve predictive performance, so it was retained while considering the multicollinearity when interpreting the Logistic Regression model.

---

## Machine Learning Pipeline

The preprocessing pipeline uses:

### Categorical Features

`OneHotEncoder`

### Numerical Features

`StandardScaler`

The preprocessing steps and models were combined using Scikit-learn pipelines to reduce the risk of data leakage.

The dataset was split into:

- **80% Training Data**
- **20% Test Data**

Stratified splitting was used to preserve the churn class distribution.

---

## Models Evaluated

The following classification models were evaluated:

1. Logistic Regression
2. Random Forest
3. XGBoost

Hyperparameter tuning was performed using `GridSearchCV` with stratified cross-validation.

The primary tuning metric was **F1-score**.

---

## Model Performance

| Model | Accuracy | Precision | Recall | F1 |
|---|---:|---:|---:|---:|
| Logistic Regression - Baseline | 80.20% | 64.35% | 56.95% | 60.43% |
| Logistic Regression - Tuned | 74.45% | 51.24% | 77.27% | 61.62% |
| Random Forest - Tuned | 76.30% | 53.76% | 76.47% | 63.13% |
| **XGBoost - Tuned** | **76.08%** | **53.35%** | **78.88%** | **63.65%** |

---

## Best Model: Tuned XGBoost

The tuned XGBoost model provided the strongest overall performance for detecting churned customers.

### Final Performance

- **Accuracy:** 76.08%
- **Precision:** 53.35%
- **Recall:** 78.88%
- **F1-score:** 63.65%

### Confusion Matrix

```text
[[777, 258],
 [ 79, 295]]
```

This means:

- 777 non-churn customers were correctly identified.
- 295 churned customers were correctly identified.
- 258 customers were incorrectly predicted as churners.
- Only 79 actual churners were missed.

The model correctly detected **295 out of 374 churned customers**.

---

## Threshold Analysis

Different classification thresholds were evaluated for the tuned XGBoost model.

| Threshold | Accuracy | Precision | Recall | F1 |
|---:|---:|---:|---:|---:|
| 0.30 | 69.84% | 46.42% | 88.50% | 60.90% |
| 0.40 | 73.17% | 49.68% | 84.22% | 62.50% |
| **0.50** | **76.08%** | **53.35%** | **78.88%** | **63.65%** |
| 0.60 | 77.22% | 55.75% | 68.72% | 61.56% |
| 0.70 | 79.06% | 61.19% | 57.75% | 59.42% |

Among the evaluated thresholds, **0.50 achieved the highest F1-score**, so the default threshold was retained.

---

## Business Interpretation

The results demonstrate the trade-off between identifying more churners and generating false-positive churn alerts.

Although the baseline Logistic Regression achieved higher overall accuracy, it detected only about 57% of actual churners.

The tuned XGBoost model detected approximately **79% of churned customers**, making it more suitable when the business priority is identifying customers at risk of leaving.

These predictions could potentially support customer-retention strategies such as targeted offers, proactive support, or contract incentives.

---

## Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Scikit-learn
- XGBoost
- Statsmodels
- SQL
- Jupyter Notebook
- Git
- GitHub

---

## Future Improvements

Future work may include:

- Feature importance analysis
- SHAP-based model interpretation
- More advanced feature engineering
- Additional boosting models
- Cross-validated threshold optimization
- Model deployment using FastAPI
- Interactive dashboard using Streamlit
- Docker containerization

