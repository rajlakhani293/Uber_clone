from ninja import Schema

class UserOtpVerifyRequest(Schema):
    phone: str
    otp: str

class UserOtpVerifyResponse(Schema):
    success: bool
    message: str
    is_verified: bool
    is_existing: bool
    is_expired: bool
