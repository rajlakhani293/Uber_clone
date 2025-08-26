from api.models.signup_captain import Captain
from django.utils import timezone
from api.models.signup_users import AppUser
from api.models.user_otp_history import CaptainOtpHistory, UserOtpHistory
import random
from api.utils.otp_store import _otp_temp_store


def check_phone_and_generate_otp(phone: str):
    otp = str(random.randint(1000, 9999))
    now = timezone.now()

    is_registered = AppUser.objects.filter(phone=phone).exists()
    purpose = "User Login" if is_registered else "User Signup"

    UserOtpHistory.objects.create(
        phone=phone,
        otp=otp,
        purpose=purpose,
        is_expired=False
    )

    print(f"OTP for {phone}: {otp} (purpose: {purpose})")

    _otp_temp_store[phone] = {"otp": otp, "created_at": now}

    return True, f"{purpose.capitalize()} OTP sent", is_registered, purpose, otp

def captain_phone_check_and_generate_otp(phone: str):
    otp = str(random.randint(1000, 9999))
    now = timezone.now()

    is_registered = Captain.objects.filter(phone=phone).exists()
    purpose = "Captain Login" if is_registered else "Captain Signup"

    CaptainOtpHistory.objects.create(
        phone=phone,
        otp=otp,
        purpose=purpose,
        is_expired=False
    )

    print(f"OTP for {phone}: {otp} (purpose: {purpose})")

    _otp_temp_store[phone] = {"otp": otp, "created_at": now}

    return True, f"{purpose.capitalize()} OTP sent", is_registered, purpose, otp