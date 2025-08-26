
from ninja import Schema

class ResendOtpRequest(Schema):
    phone: str

class ResendOtpResponse(Schema):
    success: bool
    message: str
    otp: str
    purpose: str
