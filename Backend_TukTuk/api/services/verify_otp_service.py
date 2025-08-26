from api.models.signup_captain import Captain
from django.utils import timezone
from api.models.signup_users import AppUser
from api.models.user_otp_history import UserOtpHistory,CaptainOtpHistory
from api.utils.otp_store import _otp_temp_store

def verify_otp(phone: str, otp: str):
    otp_data = _otp_temp_store.get(phone)
    if not otp_data:
        return False, "No OTP found, please resend", False, False, True

    try:
        latest_otp = UserOtpHistory.objects.filter(phone=phone).latest("created_at")
    except UserOtpHistory.DoesNotExist:
        latest_otp = None

    if otp_data["otp"] != otp:
        return False, "Invalid OTP", False, False, True

    elapsed = timezone.now() - otp_data["created_at"]
    if elapsed.total_seconds() > 5 * 60:
        if latest_otp:
            latest_otp.is_expired = True
            latest_otp.save(update_fields=["is_expired"])
        return False, "OTP expired", False, False, True

    # OTP verified, mark as expired
    if latest_otp:
        latest_otp.is_expired = True
        latest_otp.save(update_fields=["is_expired"])

    try:
        user = AppUser.objects.get(phone=phone)
        user.is_verified = True
        user.save()
        is_existing = True
    except AppUser.DoesNotExist:
        is_existing = False

    return True, "OTP verified", True, is_existing, True

def captain_verify_otp(phone: str, otp: str):
    otp_data = _otp_temp_store.get(phone)
    if not otp_data:
        return False, "No OTP found, please resend", False, False, True

    try:
        latest_otp = CaptainOtpHistory.objects.filter(phone=phone).latest("created_at")
    except CaptainOtpHistory.DoesNotExist:
        latest_otp = None

    if otp_data["otp"] != otp:
        return False, "Invalid OTP", False, False, True

    elapsed = timezone.now() - otp_data["created_at"]
    if elapsed.total_seconds() > 5 * 60:
        if latest_otp:
            latest_otp.is_expired = True
            latest_otp.save(update_fields=["is_expired"])
        return False, "OTP expired", False, False, True

    # OTP verified, mark as expired
    if latest_otp:
        latest_otp.is_expired = True
        latest_otp.save(update_fields=["is_expired"])

    try:
        user = Captain.objects.get(phone=phone)
        user.is_verified = True
        user.save()
        is_existing = True
    except Captain.DoesNotExist:
        is_existing = False

    return True, "OTP verified", True, is_existing, True


