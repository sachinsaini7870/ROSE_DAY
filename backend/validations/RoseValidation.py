from marshmallow import Schema, fields, validate


class RoseSchema(Schema):
    title = fields.String(
        required=True, error_messages={"required": "Rose Titile is Required"}
    )

    desc = fields.String(
        required=True,
        validate=validate.Length(min=10),
        error_messages={
            "required": "Rose desc is Required",
            "minLength": "Rose decription length should be grater than 10 characters",
        },
    )

    image = fields.String(
        required=True, error_messages={"required": "Rose image is Required"}
    )


class UpdateRoseSchema(Schema):
    title = fields.String(
        required=True, error_messages={"required": "Rose Titile is Required"}
    )

    desc = fields.String(
        required=True,
        validate=validate.Length(min=10),
        error_messages={
            "required": "Rose desc is Required",
            "minLength": "Rose decription length should be grater than 10 characters",
        },
    )

    image = fields.String(
        required=True, error_messages={"required": "Rose image is Required"}
    )


# instance of marshmallow

rose_schema = RoseSchema()
update_rose_schema = UpdateRoseSchema()
