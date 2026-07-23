from flask import Flask, jsonify, request
from pymongo import MongoClient

# FLASK APP
app = Flask(__name__)

# MONGODB CONNECTION
client = MongoClient("mongodb://localhost:27017/")

db = client["university"]

students_collection = db["students"]

# GET ALL STUDENTS

@app.route('/students', methods=['GET'])
def get_students():

    students = list(students_collection.find({}, {'_id': 0}))

    return jsonify(students)

# POST STUDENT (SINGLE OR MULTIPLE)

@app.route('/students', methods=['POST'])
def add_students():

    data = request.get_json()

    # IF DATA IS A LIST THEN INSERT MANY
    if isinstance(data, list):

        students_collection.insert_many(data)

        return jsonify({
            "message": "Multiple students added successfully"
        }), 201

    # OTHERWISE INSERT ONE
    else:

        students_collection.insert_one(data)

        return jsonify({
            "message": "Single student added successfully"
        }), 201

# GET STUDENT BY NAME

@app.route('/students/<string:name>', methods=['GET'])
def get_student(name):

    student = students_collection.find_one(
        {"name": name},
        {"_id": 0}
    )

    if student:

        return jsonify(student)

    return jsonify({
        "error": "Student not found"
    }), 404

# PUT = FULL UPDATE
@app.route('/students/<string:name>', methods=['PUT'])
def update_student(name):

    new_data = request.get_json()

    result = students_collection.update_one(
        {"name": name},
        {"$set": new_data}
    )

    if result.matched_count > 0:

        return jsonify({
            "message": "Student fully updated"
        })

    return jsonify({
        "error": "Student not found"
    }), 404

# PATCH = PARTIAL UPDATE

@app.route('/students/<string:name>', methods=['PATCH'])
def patch_student(name):

    updated_fields = request.get_json()

    result = students_collection.update_one(
        {"name": name},
        {"$set": updated_fields}
    )

    if result.matched_count > 0:

        return jsonify({
            "message": "Student partially updated"
        })

    return jsonify({
        "error": "Student not found"
    }), 404

# DELETE STUDENT

@app.route('/students/<string:name>', methods=['DELETE'])
def delete_student(name):

    result = students_collection.delete_one(
        {"name": name}
    )

    if result.deleted_count > 0:

        return jsonify({
            "message": "Student deleted successfully"
        })

    return jsonify({
        "error": "Student not found"
    }), 404

# RUNNIING APP
if __name__ == '__main__':

    app.run(debug=True, use_reloader=False)