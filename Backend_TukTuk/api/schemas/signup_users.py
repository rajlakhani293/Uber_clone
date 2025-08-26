from ninja import Schema

class SignupUser(Schema):
    phone: str
    first_name: str
    last_name: str

class SignupUserResponse(Schema):
    success: bool
    message: str

class CaptainSignupUser(Schema):
    phone: str
    first_name: str
    last_name: str
    vehicle_number: str
    vehicle_type: str
    vehicle_color: str
    vehicle_capacity: int
    

class CaptainSignupUserResponse(Schema):
    success: bool
    message: str


