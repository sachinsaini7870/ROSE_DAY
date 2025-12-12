from flask import Flask
# from routes.RoseRoute import rose_route
# app = Flask(__name__)



# Middleware

# Routes

# app.register_blueprint(rose_route, url_prefix="/api/v1")

# Context

def create_app():
    app = Flask(__name__)
    with app.app_context():
        from routes.RoseRoute import rose_route    
        app.register_blueprint(rose_route, url_prefix="/api/v1/rose")
    return app


# @app.route("/", methods=["GET"])
# def HomePage():
#     return "Hello Flask"