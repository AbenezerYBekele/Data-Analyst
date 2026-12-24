"""Rebuild the three CSV files the Power BI project loads, repairing the account keys.

Usage:
    python build_data.py "../Bi projects.pbix"     # needs: pip install pandas pbixray
    python build_data.py "C:/path/Plant_DTS.xls"   # needs: pip install pandas xlrd

In the source `Accounts` sheet the Account_id column was de-duplicated on its own, so
from the first duplicate onwards each Account_id sits next to another customer's
details. The key is really "<Master_id>-<Postal_code>-<Street_number>" (postal code left
empty when it is 0), so it is rebuilt here from the customer's own columns.

The .pbix only kept the first 949 account rows, so some accounts have no details in it
and are written as "Unknown". Running this on the workbook should fill them in.
"""
import sys
from pathlib import Path

import pandas as pd

OUT = Path(__file__).resolve().parent
RENAMES = {"latitude2": "latitude", "country2": "country", "Produt_Type": "Product_Type"}
ACCOUNT_COLUMNS = ["Account_id", "Master_id", "Account", "country_code", "country",
                   "Postal_code", "street_name", "Street_number", "latitude", "longitude"]


def read_source(path):
    if path.suffix.lower() == ".pbix":
        from pbixray import PBIXRay
        model = PBIXRay(str(path))
        frames = [model.get_table(t) for t in ("Dim_Accounts", "Fact_Sales", "Dim_Product")]
    else:
        frames = [pd.read_excel(path, sheet_name=s, dtype={"Postal_code": str, "Account_id": str})
                  for s in ("Accounts", "Plant_FACT", "Plant_Hierarchy")]
    return [f.rename(columns=RENAMES) for f in frames]


def repair_accounts(accounts, fact):
    details = accounts.drop(columns="Account_id").dropna(subset=["Master_id"]).drop_duplicates()
    details["Postal_code"] = details["Postal_code"].fillna("").astype(str).replace("0", "")
    details["Account_id"] = (details["Master_id"].astype(int).astype(str) + "-"
                             + details["Postal_code"] + "-"
                             + details["Street_number"].astype(int).astype(str))
    details = details.drop_duplicates("Account_id")

    used = pd.DataFrame({"Account_id": sorted(fact["Account_id"].unique())})
    result = used.merge(details, on="Account_id", how="left")

    missing = result["Master_id"].isna()
    master = result["Account_id"].str.split("-").str[0].astype(int)
    result["Master_id"] = master
    # A Master_id always has one account name, so a sister site can supply it. Its
    # country can differ between sites, so the country is never guessed.
    names = details.drop_duplicates("Master_id").set_index("Master_id")["Account"]
    fallback = master.map(names).fillna("Unknown (Master " + master.astype(str) + ")")
    result["Account"] = result["Account"].fillna(fallback)
    result["country"] = result["country"].fillna("Unknown")
    return result[ACCOUNT_COLUMNS], missing


def main(path):
    accounts, fact, products = read_source(path)
    fact["Date_Time"] = pd.to_datetime(fact["Date_Time"]).dt.strftime("%Y-%m-%d")
    fixed, missing = repair_accounts(accounts, fact)

    assert fixed["Account_id"].is_unique
    assert products["Product_Name_id"].is_unique
    assert fact["Account_id"].isin(fixed["Account_id"]).all()
    assert fact["Product_id"].isin(products["Product_Name_id"]).all()

    for name, frame in (("Dim_Accounts", fixed), ("Fact_Sales", fact), ("Dim_Product", products)):
        frame.to_csv(OUT / f"{name}.csv", index=False, encoding="utf-8", lineterminator="\n")
        print(f"{name}.csv: {len(frame)} rows")
    unknown = fact["Account_id"].isin(fixed.loc[missing, "Account_id"])
    print(f"Accounts without details: {missing.sum()} of {len(fixed)} "
          f"({fact.loc[unknown, 'Sales_USD'].sum() / fact['Sales_USD'].sum():.1%} of sales)")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(Path(sys.argv[1]))
