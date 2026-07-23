from pymongo import MongoClient
from pprint import pprint

# CONNECTING TO MONGODB
client = MongoClient("mongodb://localhost:27017/")

db = client["UniversityDBLab12"]
col = db["students"]

# STUDENT DATA
students_data = [
    {"name": "Ali", "department": "CS", "cgpa": 3.6, "year": 2023, "courses": [{"course_name": "DBMS", "grade": "A"}, {"course_name": "AI", "grade": "B"}]},
    {"name": "Sara", "department": "SE", "cgpa": 3.9, "year": 2023, "courses": [{"course_name": "OOP", "grade": "A"}, {"course_name": "AI", "grade": "A"}]},
    {"name": "Hassan", "department": "CS", "cgpa": 2.7, "year": 2022, "courses": [{"course_name": "DBMS", "grade": "C"}, {"course_name": "Networks", "grade": "D"}]},
    {"name": "Zainab", "department": "AI", "cgpa": 3.8, "year": 2023, "courses": [{"course_name": "AI", "grade": "A"}, {"course_name": "ML", "grade": "A"}]},
    {"name": "Ahmed", "department": "CS", "cgpa": 3.2, "year": 2022, "courses": [{"course_name": "OOP", "grade": "B"}, {"course_name": "AI", "grade": "C"}]},
    {"name": "Nida", "department": "SE", "cgpa": 2.9, "year": 2023, "courses": [{"course_name": "DBMS", "grade": "D"}, {"course_name": "Web", "grade": "F"}]},
    {"name": "Usman", "department": "AI", "cgpa": 3.4, "year": 2022, "courses": [{"course_name": "ML", "grade": "B"}, {"course_name": "AI", "grade": "A"}]},
    {"name": "Fatima", "department": "CS", "cgpa": 3.7, "year": 2023, "courses": [{"course_name": "DBMS", "grade": "A"}, {"course_name": "OOP", "grade": "A"}]},
    {"name": "Bilal", "department": "SE", "cgpa": 3.0, "year": 2022, "courses": [{"course_name": "Web", "grade": "B"}, {"course_name": "AI", "grade": "C"}]},
    {"name": "Hiba", "department": "AI", "cgpa": 3.5, "year": 2023, "courses": [{"course_name": "ML", "grade": "B"}, {"course_name": "Data Mining", "grade": "A"}]},
    {"name": "Imran", "department": "CS", "cgpa": 2.8, "year": 2023, "courses": [{"course_name": "AI", "grade": "C"}, {"course_name": "DBMS", "grade": "B"}]},
    {"name": "Rida", "department": "SE", "cgpa": 3.6, "year": 2022, "courses": [{"course_name": "Web", "grade": "A"}, {"course_name": "OOP", "grade": "A"}]},
    {"name": "Tariq", "department": "AI", "cgpa": 2.6, "year": 2023, "courses": [{"course_name": "ML", "grade": "D"}, {"course_name": "AI", "grade": "C"}]},
    {"name": "Mehwish", "department": "CS", "cgpa": 3.3, "year": 2022, "courses": [{"course_name": "DBMS", "grade": "A"}, {"course_name": "OOP", "grade": "B"}]},
    {"name": "Jawad", "department": "SE", "cgpa": 3.1, "year": 2023, "courses": [{"course_name": "Web", "grade": "C"}, {"course_name": "AI", "grade": "B"}]},
    {"name": "Ayesha", "department": "AI", "cgpa": 3.8, "year": 2023, "courses": [{"course_name": "AI", "grade": "A"}, {"course_name": "ML", "grade": "A"}]},
    {"name": "Hamza", "department": "CS", "cgpa": 2.5, "year": 2022, "courses": [{"course_name": "DBMS", "grade": "D"}, {"course_name": "AI", "grade": "F"}]},
    {"name": "Rabia", "department": "SE", "cgpa": 3.5, "year": 2023, "courses": [{"course_name": "Web", "grade": "B"}, {"course_name": "AI", "grade": "A"}]},
    {"name": "Farhan", "department": "AI", "cgpa": 3.2, "year": 2022, "courses": [{"course_name": "AI", "grade": "B"}, {"course_name": "ML", "grade": "B"}]},
    {"name": "Kiran", "department": "CS", "cgpa": 3.9, "year": 2023, "courses": [{"course_name": "OOP", "grade": "A"}, {"course_name": "DBMS", "grade": "A"}]},
    {"name": "Asif", "department": "SE", "cgpa": 2.6, "year": 2023, "courses": [{"course_name": "Web", "grade": "C"}, {"course_name": "DBMS", "grade": "D"}]},
    {"name": "Sana", "department": "AI", "cgpa": 3.3, "year": 2023, "courses": [{"course_name": "ML", "grade": "B"}, {"course_name": "AI", "grade": "B"}]},
    {"name": "Rehan", "department": "CS", "cgpa": 3.0, "year": 2022, "courses": [{"course_name": "DBMS", "grade": "C"}, {"course_name": "OOP", "grade": "C"}]},
    {"name": "Lubna", "department": "SE", "cgpa": 3.4, "year": 2023, "courses": [{"course_name": "Web", "grade": "B"}, {"course_name": "AI", "grade": "B"}]},
    {"name": "Waqas", "department": "AI", "cgpa": 2.9, "year": 2022, "courses": [{"course_name": "ML", "grade": "C"}, {"course_name": "AI", "grade": "C"}]},
    {"name": "Zara", "department": "CS", "cgpa": 3.7, "year": 2023, "courses": [{"course_name": "AI", "grade": "A"}, {"course_name": "DBMS", "grade": "A"}]},
    {"name": "Arham", "department": "SE", "cgpa": 2.8, "year": 2022, "courses": [{"course_name": "Web", "grade": "D"}, {"course_name": "DBMS", "grade": "C"}]},
    {"name": "Noor", "department": "AI", "cgpa": 3.6, "year": 2023, "courses": [{"course_name": "ML", "grade": "A"}, {"course_name": "AI", "grade": "B"}]},
    {"name": "Shahzaib", "department": "CS", "cgpa": 3.1, "year": 2022, "courses": [{"course_name": "DBMS", "grade": "B"}, {"course_name": "Networks", "grade": "B"}]},
    {"name": "Eman", "department": "SE", "cgpa": 3.9, "year": 2023, "courses": [{"course_name": "OOP", "grade": "A"}, {"course_name": "AI", "grade": "A"}]},
]

# DELETE OLD DATA

col.delete_many({})

# INSERT NEW DATA

col.insert_many(students_data)

print("Data Inserted Successfully!")

# DISPLAY ALL DATA

print("\nALL STUDENTS DATA\n")

for doc in col.find():
    pprint(doc)

# TASK 1
# Average CGPA Department Wise

print("\nTASK 1")

r = col.aggregate([
    {
        "$group": {
            "_id": "$department",
            "average_cgpa": {"$avg": "$cgpa"}
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 2
# Students Having CGPA > 3.5

print("\nTASK 2")

r = col.aggregate([
    {
        "$match": {
            "cgpa": {"$gt": 3.5}
        }
    },
    {
        "$project": {
            "_id": 0,
            "name": 1,
            "cgpa": 1
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 3
# Top 5 Students By CGPA

print("\nTASK 3")

r = col.aggregate([
    {"$sort": {"cgpa": -1}},
    {"$limit": 5}
])

for doc in r:
    pprint(doc)

# TASK 4
# Students Enrolled In AI Course

print("\nTASK 4")

r = col.aggregate([
    {
        "$match": {
            "courses.course_name": "AI"
        }
    },
    {
        "$project": {
            "_id": 0,
            "name": 1
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 5
# Count Students Enrolled In Each Course

print("\nTASK 5")

r = col.aggregate([
    {"$unwind": "$courses"},
    {
        "$group": {
            "_id": "$courses.course_name",
            "total_students": {"$sum": 1}
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 6
# Average CGPA Of Students Who Studied AI

print("\nTASK 6")

r = col.aggregate([
    {
        "$match": {
            "courses.course_name": "AI"
        }
    },
    {
        "$group": {
            "_id": "AI Students",
            "average_cgpa": {"$avg": "$cgpa"}
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 7
# Students With A Grade In ML

print("\nTASK 7")

r = col.aggregate([
    {"$unwind": "$courses"},
    {
        "$match": {
            "courses.course_name": "ML",
            "courses.grade": "A"
        }
    },
    {
        "$project": {
            "_id": 0,
            "name": 1
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 8
# Count A Grades Per Course

print("\nTASK 8")

r = col.aggregate([
    {"$unwind": "$courses"},
    {
        "$match": {
            "courses.grade": "A"
        }
    },
    {
        "$group": {
            "_id": "$courses.course_name",
            "A_grades": {"$sum": 1}
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 9
# Top 3 Students From Each Department

print("\nTASK 9")

r = col.aggregate([
    {"$sort": {"department": 1, "cgpa": -1}},
    {
        "$group": {
            "_id": "$department",
            "top_students": {
                "$push": {
                    "name": "$name",
                    "cgpa": "$cgpa"
                }
            }
        }
    },
    {
        "$project": {
            "top_students": {"$slice": ["$top_students", 3]}
        }
    }
])

for doc in r:
    pprint(doc)

# TASK 10
# Students Having F Grade Grouped By Department

print("\nTASK 10")

r = col.aggregate([
    {"$unwind": "$courses"},
    {
        "$match": {
            "courses.grade": "F"
        }
    },
    {
        "$group": {
            "_id": "$department",
            "failed_students": {"$sum": 1}
        }
    }
])

for doc in r:
    pprint(doc)