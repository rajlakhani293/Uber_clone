from ninja import Schema

class PhoneCheck(Schema):
    phone: str

class PhoneCheckResponse(Schema):
    success: bool
    message: str
    is_registered: bool
    purpose: str
    otp: str   


class CaptainPhoneCheck(Schema):
    phone: str

class CaptainPhoneCheckResponse(Schema):
    success: bool
    message: str
    is_registered: bool
    purpose: str
    otp: str