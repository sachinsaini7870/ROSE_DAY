from pymysql import connect
# from app import app
from flask import current_app

# Database Configuration
current_app.config["MYSQL_HOST"] = "localhost"
current_app.config["MYSQL_USER"] = "root"
current_app.config["MYSQL_PASSWORD"] = ""
current_app.config["MYSQL_DB"] = "rose_day"


def getConnection():
    mysql = connect(
        host=current_app.config["MYSQL_HOST"],
        user=current_app.config["MYSQL_USER"],
        password=current_app.config["MYSQL_PASSWORD"],
        db=current_app.config["MYSQL_DB"],
    )

    return mysql