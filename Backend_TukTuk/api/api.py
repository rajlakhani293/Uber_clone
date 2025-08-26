from ninja import NinjaAPI
from api.schemas.phone_check_schema import PhoneCheck, PhoneCheckResponse
from api.schemas.user_otp_schema import UserOtpVerifyRequest, UserOtpVerifyResponse
from api.schemas.signup_users import SignupUser, SignupUserResponse, CaptainSignupUser, CaptainSignupUserResponse
from api.services.phone_check_service import check_phone_and_generate_otp, captain_phone_check_and_generate_otp
from api.services.signup_users_service import captain_signup_user, login_user, signup_user
from api.services.verify_otp_service import verify_otp, captain_verify_otp
from api.services.resend_otp_service import resend_otp, captain_resend_otp
from api.schemas.resend_otp_schema import ResendOtpRequest, ResendOtpResponse

api = NinjaAPI()

# 1️⃣ phone-check endpoint
@api.post("/phone-check", response=PhoneCheckResponse)
def phone_check(request, data: PhoneCheck):
    success, message, is_registered, purpose, otp = check_phone_and_generate_otp(data.phone)
    return {
        "success": success,
        "message": message,
        "is_registered": is_registered,
        "purpose": purpose,
        "otp": otp  
    }


# 2️⃣ verify-otp endpoint
@api.post("/verify-otp", response=UserOtpVerifyResponse)
def verify_otp_api(request, data: UserOtpVerifyRequest):
    success, message, is_verified, is_existing, is_expired = verify_otp(data.phone, data.otp)

    return {
        "success": success,
        "message": message,
        "is_verified": is_verified,
        "is_existing": is_existing,
        "is_expired": is_expired
    }


# 3️⃣ signup-complete endpoint
@api.post("/signup-users", response=SignupUserResponse)
def signup_users(request, data: SignupUser):
    success, message = signup_user(data.phone, data.first_name, data.last_name)
  
    return {
        "success": success,
        "message": message,
    }



@api.post("/resend-otp", response=ResendOtpResponse)
def resend_otp_api(request, data: ResendOtpRequest):
    success, message, otp, purpose = resend_otp(data.phone)
    return {
        "success": success,
        "message": message,
        "otp": otp,
        "purpose": purpose,
    }

# 1️⃣ captain-phone-check endpoint
@api.post("/captain-phone-check", response=PhoneCheckResponse)
def captain_phone_check(request, data: PhoneCheck):
    success, message, is_registered, purpose, otp = captain_phone_check_and_generate_otp(data.phone)
    return {
        "success": success,
        "message": message,
        "is_registered": is_registered,
        "purpose": purpose,
        "otp": otp  
    }

@api.post("/captain-resend-otp", response=ResendOtpResponse)
def captain_resend_otp_api(request, data: ResendOtpRequest):
    success, message, otp, purpose = captain_resend_otp(data.phone)
    return {
        "success": success,
        "message": message,
        "otp": otp,
        "purpose": purpose,
    }

# 2️⃣ verify-otp endpoint
@api.post("/captain-verify-otp", response=UserOtpVerifyResponse)
def verify_otp_api(request, data: UserOtpVerifyRequest):
    success, message, is_verified, is_existing, is_expired = captain_verify_otp(data.phone, data.otp)

    return {
        "success": success,
        "message": message,
        "is_verified": is_verified,
        "is_existing": is_existing,
        "is_expired": is_expired
    }

@api.post("/captain-signup", response=CaptainSignupUserResponse)
def captain_signup(request, data: CaptainSignupUser):
    success, message = captain_signup_user(data.phone, data.first_name, data.last_name, data.vehicle_number, data.vehicle_type, data.vehicle_color, data.vehicle_capacity)
    return {
        "success": success,
        "message": message
    }   