from api.models.signup_captain import Captain
from django.contrib import admin
from api.models.signup_users import AppUser
from api.models.user_otp_history import CaptainOtpHistory, UserOtpHistory

@admin.register(AppUser)
class AppUserAdmin(admin.ModelAdmin):
    list_display = (
        "first_name", 
        "last_name", 
        "ride_status", 
        "phone", 
        "is_blocked", 
        "role", 
        "id", 
        "is_verified", 
        "created_at"
    )
    search_fields = ("phone", "first_name", "last_name")
    list_filter = ("is_verified", "role", "is_blocked")
    
    readonly_fields = ("created_at", "id")

    fieldsets = (
        ("User Info", {
            "fields": ("first_name", "last_name", "phone", "is_verified", "is_blocked", "role"),
            
        }),
        ("Ride Info", {
            "fields": ("ride_status",),
           
        }),
        ("Location", {
            "fields": ("latitude", "longitude", "location_last_updated"),
           
        }),
    )

@admin.register(UserOtpHistory)
class UserOtpHistoryAdmin(admin.ModelAdmin):
    list_display = (
        "phone",
        "otp",
        "purpose",
        "is_expired",
        "created_at",
        "id",
    )
    search_fields = ("phone","purpose")
    list_filter = ("purpose", "created_at", "is_expired")
    ordering = ("-created_at",)


@admin.register(Captain)
class CaptainAdmin(admin.ModelAdmin):
    list_display = ("first_name", "last_name", "ride_status","phone", "is_verified", "is_blocked", "role", "id", "created_at")
    search_fields = ("phone", "first_name", "last_name")
    list_filter = ("is_verified", "role", "is_blocked")
    readonly_fields = ("created_at", "id")

    fieldsets = (
        ("Captain Info", {
            "fields": ("first_name", "last_name", "phone", "is_verified", "is_blocked", "role"),
            
        }),
        ("Status", {
            "fields": ("status","ride_status",),
           
        }),
        ("Vehicle Info", {
            "fields": ("vehicle_number", "vehicle_type", "vehicle_color", "vehicle_capacity"),
           
        }),
        ("Location", {
            "fields": ("latitude", "longitude", "location_last_updated"),
           
        }),
    )

@admin.register(CaptainOtpHistory)
class CaptainOtpHistoryAdmin(admin.ModelAdmin):
    list_display = (
        "phone",
        "otp",
        "purpose",
        "is_expired",
        "created_at",
        "id",
    )
    search_fields = ("phone","purpose")
    list_filter = ("purpose", "created_at", "is_expired")
    ordering = ("-created_at",)
