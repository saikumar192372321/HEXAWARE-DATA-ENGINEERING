import pandas as pd
from pandas.core import indexes

marks = pd.Series([85,90,95,80,101])
print(marks)
print(marks.iloc[1])
print(marks.sum())
print(marks.mean())
print(marks.max())
print(marks.min())
print(marks.count())

import pandas as pd

data = {
    "ProductId": [1, 2, 3, 4, 5],
    "ProductName": [
        "Laptop",
        "Mouse",
        "Keyboard",
        "Monitor",
        "Headphones"
    ],
    "Price": [65000, 800, 1500, 12000, 2500],
    "Stock": [10, 50, 25, 15, 30]
}

df = pd.DataFrame(data)

print(df)

print(df.head[2])

print(df.tail)

print(df.shape)

print(df.column)

print(df.dtypes)

df.info()

print(df.describe())


