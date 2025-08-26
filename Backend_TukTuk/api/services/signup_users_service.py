from api.models.signup_captain import Captain
from api.models.signup_users import AppUser

def signup_user(phone: str, first_name: str, last_name: str):
    if AppUser.objects.filter(phone=phone).exists():
        return False, "User already exists"

    AppUser.objects.create(
        phone=phone,
        first_name=first_name,
        last_name=last_name,
        is_verified=True
    )
    return True, "User created successfully"


def login_user(phone: str, otp: str):
    if AppUser.objects.filter(phone=phone).exists():
        return True, "User logged in successfully"
    return False, "User does not exist"


def captain_signup_user(phone: str, first_name: str, last_name: str, vehicle_number: str, vehicle_type: str, vehicle_color: str, vehicle_capacity: int):
    if Captain.objects.filter(phone=phone).exists():
        return False, "Captain already exists"

    Captain.objects.create(
        phone=phone,
        first_name=first_name,
        last_name=last_name,
        vehicle_number=vehicle_number,
        vehicle_type=vehicle_type,
        vehicle_color=vehicle_color,
        vehicle_capacity=vehicle_capacity,
        is_verified=True
    )
    return True, "Captain created successfully"

