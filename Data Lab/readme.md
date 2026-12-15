# Data Lab: Machine Learning Projects

Five scikit-learn notebooks covering classification, imbalanced data, model tuning and dimensionality reduction. Each follows the same habits: split before preprocessing, evaluate on held-out data, and report limitations.

| Project | Technique | Headline result | Notebook |
|---|---|---|---|
| Titanic Survival | Random Forest and Logistic Regression in a `Pipeline` with `GridSearchCV` | 82% test accuracy (179 passengers); 84.7% best CV accuracy (Random Forest) | [`Titanic_Survival_Prediction.ipynb`](Titanic_Survival_Prediction.ipynb) |
| Drug Classification | Decision Tree (entropy, depth 4) | 98.3% test accuracy (59/60); 95% at depth 3 | [`drug_decision_tree.ipynb`](drug_decision_tree.ipynb) |
| Customer Churn | Logistic Regression + `StandardScaler` | Log loss 0.548; accuracy 0.72 | [`Customer_Churn_Logistic_Regression.ipynb`](Customer_Churn_Logistic_Regression.ipynb) |
| Credit Card Fraud | Decision Tree vs SVM on 0.17% fraud rate | See data note below | [`credit_card_fraud_detection.ipynb`](credit_card_fraud_detection.ipynb) |
| PCA | Principal Component Analysis | 95.8% of Iris variance in 2 components | [`PCA_Analysis_Abenezer_Y_Bekele.ipynb`](PCA_Analysis_Abenezer_Y_Bekele.ipynb) |

**Common stack:** Python, pandas, NumPy, scikit-learn, Matplotlib, Seaborn, Jupyter

---

## 1. Titanic Survival Prediction

End-to-end classification pipeline predicting survival from 891 passenger records (38.4% survived).

- **Leak-free preprocessing:** `ColumnTransformer` with median imputation + scaling for numeric features and mode imputation + one-hot encoding (`handle_unknown='ignore'`) for categoricals, all fitted inside the pipeline.
- **Feature decisions documented:** dropped `deck` (over 75% missing) and `alive` (target leakage).
- **Imbalance-aware validation:** stratified train/test split and `StratifiedKFold` cross-validation.
- **Two tuned models:** Random Forest (best params: depth 10, 50 trees, min split 5) and Logistic Regression; compared on the same split.
- **Interpretation:** feature importances vs coefficient magnitudes; flags multicollinearity between `sex`, `who` and `adult_male` as the reason the two rankings disagree.
- **Next steps listed:** group-median age imputation, interaction features, ROC-AUC, gradient boosting.

## 2. Drug Classification with a Decision Tree *(IBM coursework)*

Predicts which of 5 drugs (A, B, C, X, Y) suits a patient from age, sex, blood pressure, cholesterol and sodium-to-potassium ratio.

- EDA and correlation analysis identify `Na_to_K` and blood pressure as the strongest drivers.
- 70/30 split with a fixed random state; entropy criterion with `max_depth=4` to limit overfitting.
- **98.33% test accuracy** (1 error in 60); confusion matrix and a plotted tree.
- Translates the tree into plain-language rules (for example, `Na_to_K > 14.6` leads to Drug Y).
- **Depth experiment:** depth 3 drops accuracy to 95% but simplifies the model, illustrating the interpretability vs accuracy trade-off.

## 3. Telecom Customer Churn (Logistic Regression) *(IBM coursework)*

Predicts churn for 200 customers from 7 features (tenure, age, address, income, education, employment, equipment). Churn rate: 29%.

- `StandardScaler` so coefficients are comparable; stratified 80/20 split.
- **Log loss 0.548** on 40 held-out customers; accuracy 0.72.
- **Strongest coefficients:** `employ` (-0.84) and `tenure` (-0.62) lower churn risk; `equip` (+0.44) raises it.
- **Honest limitation:** churn recall is only 0.42 (precision 0.56) at the default threshold, so the model misses most churners. Threshold tuning, class weights or a larger sample are the next steps.

## 4. Credit Card Fraud Detection (Imbalanced Classification)

Compares a class-weighted Decision Tree and a class-balanced linear SVM on a dataset where fraud is about 0.17% of transactions.

- Stratified 70/30 split, `Time` and `Amount` standardized, sample weights and `class_weight='balanced'` for imbalance.
- Evaluated with ROC-AUC, precision, recall, F1, ROC curves and confusion matrices rather than accuracy.
- Compares training time as well as quality (Decision Tree 0.76s vs SVM 18.4s).

> **Data note:** the Kaggle `creditcard.csv` file (284,807 rows) is not stored in this repo. When it is missing, the notebook generates a **40,000-row synthetic dataset** with the same schema and fraud rate, and **the saved outputs come from that synthetic run** (SVM ROC-AUC 0.995 / recall 0.90; Decision Tree ROC-AUC 0.845 / recall 0.70; precision about 0.10 for both). Do not quote these as results on real card data. To reproduce on the real data, download the file from Kaggle (*mlg-ulb/creditcardfraud*), place it next to the notebook and re-run.

## 5. Principal Component Analysis *(IBM coursework)*

Builds intuition for PCA and applies it to real data.

- 2-feature synthetic example: PC1 explains 91.1% of variance; projections and component axes plotted.
- **Iris dataset (4 features):** standardized with `StandardScaler`; the first 2 components retain **95.8%** of the variance and separate the three species in a 2-D scatter plot.
- Full PCA with cumulative explained variance to choose the number of components.

---

## Skills Demonstrated

Supervised classification · `Pipeline` / `ColumnTransformer` · hyperparameter tuning (`GridSearchCV`) · stratified sampling and cross-validation · class-imbalance handling · model evaluation (accuracy, precision/recall/F1, ROC-AUC, log loss, confusion matrix) · feature importance and coefficient interpretation · dimensionality reduction · communicating limitations
