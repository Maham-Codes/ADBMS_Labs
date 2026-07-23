from pymongo import MongoClient

# connect mongodb
client = MongoClient("mongodb://localhost:27017/")

# create database
db = client["test"]

# create collection
col = db["students"]

# clear old data
col.delete_many({})

# insert student records
students = [
    {"name": "Ali", "age": 22, "department": "CS", "cgpa": 3.2},
    {"name": "Ahmed", "age": 26, "department": "CS", "cgpa": 2.8},
    {"name": "Ayesha", "age": 24, "department": "Math", "cgpa": 3.6},
    {"name": "Bilal", "age": 28, "department": "Physics", "cgpa": 2.5},
    {"name": "Amna", "age": 23, "department": "CS", "cgpa": 3.9},
    {"name": "Hamza", "age": 27, "department": "Math", "cgpa": 2.9}
]

col.insert_many(students)

print("\nALL STUDENTS")
for s in col.find():
    print(s)

# CS students
print("\nCS STUDENTS")
for s in col.find({"department": "CS"}):
    print(s)

# age greater than 25
print("\nAGE GREATER THAN 25")
for s in col.find({"age": {"$gt": 25}}):
    print(s)

# cgpa >= 2.7
print("\nCGPA GREATER OR EQUAL 2.7")
for s in col.find({"cgpa": {"$gte": 2.7}}):
    print(s)

# math or physics
print("\nMATH OR PHYSICS")
for s in col.find({"department": {"$in": ["Math", "Physics"]}}):
    print(s)

# name starts with A
print("\nNAME STARTS WITH A")
for s in col.find({"name": {"$regex": "^A"}}):
    print(s)

# sort cgpa descending
print("\nSORT BY CGPA DESC")
for s in col.find().sort("cgpa", -1):
    print(s)

# count by department
print("\nCOUNT BY DEPARTMENT")
pipeline = [
    {"$group": {"_id": "$department", "count": {"$sum": 1}}}
]

for s in col.aggregate(pipeline):
    print(s)