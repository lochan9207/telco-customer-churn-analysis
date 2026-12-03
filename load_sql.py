import pandas as pd
import sqlite3

df = pd.read_csv("telco_churn_clean.csv")
con = sqlite3.connect("churn.db")
df.to_sql("churn", con, index=False, if_exists="replace")
con.close()
print("Loaded", len(df), "rows into churn.db")