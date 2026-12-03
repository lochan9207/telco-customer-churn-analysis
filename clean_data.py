import pandas as pd

# 1. Load raw data
df = pd.read_csv("Telco-Customer-Churn.csv")
print("Rows and columns:", df.shape)

# 2. Fix TotalCharges (text because of blank cells)
df["TotalCharges"] = pd.to_numeric(df["TotalCharges"], errors="coerce")
print("Blank TotalCharges:", df["TotalCharges"].isna().sum())
df["TotalCharges"] = df["TotalCharges"].fillna(0)  # new customers, not billed yet

# 3. Duplicate check
print("Duplicate customers:", df["customerID"].duplicated().sum())
df = df.drop_duplicates(subset="customerID")

# 4. Tenure groups
df["TenureGroup"] = pd.cut(
    df["tenure"],
    bins=[-1, 12, 24, 48, 100],
    labels=["0-12", "13-24", "25-48", "49+"]
)

# 5. Readable SeniorCitizen
df["SeniorCitizen"] = df["SeniorCitizen"].map({0: "No", 1: "Yes"})

# 6. Numeric churn flag
df["ChurnFlag"] = (df["Churn"] == "Yes").astype(int)

# 7. Validation
print("Missing values left:", df.isna().sum().sum())
print("Overall churn rate %:", round(df["ChurnFlag"].mean() * 100, 2))
print("Revenue at risk (monthly):", round(df.loc[df.ChurnFlag == 1, "MonthlyCharges"].sum(), 2))

# 8. Save
df.to_csv("telco_churn_clean.csv", index=False)
print("Saved telco_churn_clean.csv")