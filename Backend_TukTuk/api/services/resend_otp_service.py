# api/services/otp_service.py
from random import randint
from api.models.signup_captain import Captain
from django.utils import timezone
from api.utils.otp_store import _otp_temp_store
from api.models.user_otp_history import CaptainOtpHistory, UserOtpHistory
from api.models.signup_users import AppUser

def resend_otp(phone: str):
    # 1️⃣ decide purpose
    is_registered = AppUser.objects.filter(phone=phone).exists()
    purpose = "User Login" if is_registered else "User Signup"

    # 2️⃣ expire old OTPs
    UserOtpHistory.objects.filter(phone=phone, is_expired=False).update(is_expired=True)

    # 3️⃣ generate new otp
    new_otp = str(randint(1000, 9999))

    # 4️⃣ store in UserOtpHistory
    UserOtpHistory.objects.create(
        phone=phone,
        otp=new_otp,
        purpose=purpose,
        is_expired=False
    )

    # 5️⃣ store in temporary store
    _otp_temp_store[phone] = {
        "otp": new_otp,
        "created_at": timezone.now(),
        "purpose": purpose,
    }

    # 6️⃣
    return True, f"OTP resent to {phone}", new_otp, purpose


def captain_resend_otp(phone: str):
    # 1️⃣ decide purpose
    is_registered = Captain.objects.filter(phone=phone).exists()
    purpose = "Captain Login" if is_registered else "Captain Signup"

    # 2️⃣ expire old OTPs
    CaptainOtpHistory.objects.filter(phone=phone, is_expired=False).update(is_expired=True)

    # 3️⃣ generate new otp
    new_otp = str(randint(1000, 9999))

    # 4️⃣ store in CaptainOtpHistory
    CaptainOtpHistory.objects.create(
        phone=phone,
        otp=new_otp,
        purpose=purpose,
        is_expired=False
    )

    # 5️⃣ store in temporary store
    _otp_temp_store[phone] = {
        "otp": new_otp,
        "created_at": timezone.now(),
        "purpose": purpose,
    }

    # 6️⃣
    return True, f"OTP resent to {phone}", new_otp, purpose

