from flask import Blueprint, request
from validations.RoseValidation import rose_schema, update_rose_schema
from marshmallow import ValidationError
from utils.db import getConnection

rose_route = Blueprint("RoseRoute", __name__)


@rose_route.route("/get-roses", methods=["GET"])
def get_roses():
    try:
        mysql = getConnection()
        cursor = mysql.cursor()
        sql = "select * from rose"
        cursor.execute(sql)
        roses = cursor.fetchall()
        mysql.close()
        roses_arr = []
        for i in roses:
            items = {
                "id": i[0],
                "title": i[1],
                "image": i[3],
            }
            roses_arr.append(items)
        return {"roses": roses_arr}, 200
    except Exception as e:
        return {"error": str(e)}, 500


@rose_route.route("/get-roses/<int:id>", methods=["GET"])
def get_rose_by_id(id):
    try:
        mysql = getConnection()
        cursor = mysql.cursor()
        sql = "select * from rose where id=%s"
        cursor.execute(sql, (id))
        roses = cursor.fetchall()
        mysql.close()
        roses_arr = []
        for i in roses:
            items = {
                "id": i[0],
                "title": i[1],
                "image": i[3],
                "description": i[2],
            }
            roses_arr.append(items)
        return {"roses": roses_arr[0]}, 200
    except Exception as e:
        return {"error": str(e)}, 500


@rose_route.route("/update-rose/<int:id>", methods=["PUT"])
def update_rose_by_id(id):
    try:
        data = update_rose_schema.load(request.json)
        mysql = getConnection()
        cursor = mysql.cursor()
        sql = "update rose set title=%s, description=%s, image=%s where id=%s"
        cursor.execute(sql, (data["title"], data["desc"], data["image"], id))
        mysql.commit()
        mysql.close()

        return {"msg": "Rose Update Successfully"}, 200
    except ValidationError as err:
        return {"error": next(iter(err.message.values()))[0]}, 400


@rose_route.route("/delete-rose/<int:id>", methods=["DELETE"])
def delete_rose_by_id(id):
    try:
        mysql = getConnection()
        cursor = mysql.cursor()
        sql = "delete from rose where id=%s"
        cursor.execute(sql, (id))
        mysql.commit()
        mysql.close()

        return {"msg": "Rose Delete Successfully"}, 200
    except ValidationError as err:
        return {"error": next(iter(err.message.values()))[0]}, 400


@rose_route.route("/add-rose", methods=["GET", "POST"])
def rose():
    try:
        mysql = getConnection()
        cursor = mysql.cursor()
        rose_data = rose_schema.load(request.json)

        sql = "insert into rose(title,description,image) values(%s,%s,%s)"

        cursor.execute(sql, (rose_data["title"], rose_data["desc"], rose_data["image"]))
        mysql.commit()
        cursor.close()

        return {"msg": "Rose Added in Nursury !"}, 200
    except ValidationError as err:
        return {"error": next(iter(err.messages.values()))[0]}, 400
