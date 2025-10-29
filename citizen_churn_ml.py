import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score, classification_report

# Load dataset
df = pd.read_csv("citizen_health_data.csv")

# Debug: print exact column names and their lengths
print("Column names in the CSV:")
for col in df.columns:
    print(f"'{col}'  → length = {len(col)}")

# Encode categorical columns
df = pd.get_dummies(df, drop_first=True)

# Clean column names (remove extra spaces)
df.columns = df.columns.str.strip()

print("\nFinal columns before splitting:")
print(df.columns.tolist())

# Use the correct target column after encoding
X = df.loc[:, df.columns != "Churned_Yes"]
y = df["Churned_Yes"]

# Train-test split
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Model training
model = RandomForestClassifier(random_state=42)
model.fit(X_train, y_train)

# Predictions
y_pred = model.predict(X_test)

# Evaluation
print("\n✅ Model Accuracy:", accuracy_score(y_test, y_pred))
print("\n📊 Classification Report:\n", classification_report(y_test, y_pred))



