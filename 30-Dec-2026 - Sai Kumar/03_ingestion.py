import pandas as pd
df=pd.read_csv("transactions.csv")
print(df)

df.info()

print(df.describe())

print(df.shape)

print(df.dtypes)

print(df.head(3))

print(df.tail(1))

# import pandas as pd

# df = pd.read_csv("transactions.csv")

import pandas as pd

df = pd.read_csv("transactions.csv",dtype={
        "TransactionId": "int32",
        "CustomerId": "int32",
        "ProductId": "int32",
        "Quantity": "Int32",
        "PaymentMode": "string" },
    parse_dates=["TransactionDate"]
)

print(df)

print(df.dtypes)

# Quality of Data

print(df.isnull().sum())

print(df.duplicated().sum())

print(df[df["Quantity"] <= 0])

print(df["PaymentMode"].unique())
