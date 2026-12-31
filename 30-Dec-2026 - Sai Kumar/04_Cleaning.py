import pandas as pd

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Rahul", "Arjun"],
    "Age": [22, None, 24, 23, 22, 25],
    "Marks": [85, 90, None, 95, 85, 80],
    "City": [" hyderabad ", "MUMBAI", "chennai",
             None, " hyderabad ", "pune"]
}

df = pd.DataFrame(data)

# print(df)
#
print(df.isnull())

df["Marks"]=df["Marks"].fillna(df["Marks"].mean())
df["Age"]=df["Age"].fillna(25)
# df["City"]=df["City"].fillna("Unknown")
df["City"]=df["City"].fillna(df["City"].mode()[0])
print(df)

print(df.isnull())

result=df.dropna(subset=["Marks"])
print(result)

result=df.dropna(how="all")
print(result)

print(df.duplicated()) # identify the duplicate

print(df.duplicated().sum())

print(df[df.duplicated()]) #display the duplicate

df = df.drop_duplicates()
print(df)

df = df.drop_duplicates(subset=["Name"])

df = df.drop_duplicates(keep=False)

df["Age"]=df["Age"].fillna(0).astype(int)
df["Marks"]=df["Marks"].astype(float)
df["City"]=df["City"].str.strip()
df["City"]=df["City"].str.rstrip()
print(df)
df["City"] = df["City"].str.lower()

df["City"] = df["City"].str.title()

df["City"] = df["City"].str.strip().str.upper()

df["City"] = df["City"].replace({
"HYD": "HYDERABAD",
    "BLR": "BANGALORE",
    "BOM": "MUMBAI"
})