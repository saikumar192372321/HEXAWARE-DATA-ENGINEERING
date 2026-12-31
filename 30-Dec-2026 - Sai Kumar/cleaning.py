import pandas as pd

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Arjun"],
    "Department": ["IT", "HR", "IT", "Finance", "HR"],
    "Salary": [50000, 40000, 70000, 60000, 35000],
    "Experience": [3, 2, 6, 5, 1]
}

df = pd.DataFrame(data)

print(df)

print(df[df["Salary"] >50000])
print(df[df["Department"]=="IT"])
print(df[(df["Salary"]>40000) & (df["Department"]=="IT")])
print(df[(df["Salary"]>30000)|(df["Department"]=="HR")])
print(df[df["Salary"].between(30000, 40000) ])
print(df.query("Salary<50000"))
print(df.sort_values(by="Salary", ascending=False))
print(df.sort_values(by=["Department","Salary"], ascending=[True,False]))
print(df.nlargest(3,"Salary"))
print(df.nsmallest(3,"Salary"))
df["AnnualSalary"]=df["Salary"]*12
df["Bonus"]=df["Salary"]*0.10
df["Total Salary"]=df["Salary"]+df["AnnualSalary"]
print(df)

result = df.groupby("Department")["Salary"].sum()
print(result)

print(df.groupby("Department")["Salary"].mean())
print(df.groupby("Department").size())
print(df.groupby("Department")["Salary"].max())
result = df.groupby("Department")["Salary"].agg(
    ["sum", "mean", "max", "min", "count"]
)
print(result)
result = df.groupby("Department")["Salary"].sum().reset_index()
result = result[result["Salary"] > 120000]

print(result)