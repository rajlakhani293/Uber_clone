from django.db import models
from django.utils import timezone

class Captain(models.Model):
    RIDE_STATUS_CHOICES = [
        ("not_in_ride", "User is not in a ride"),
        ("pending", "Ride is pending"),
        ("accepted", "Ride is accepted"),
        ("arrived", "Captain has arrived"),
        ("payment", "Ride in payment progress"),
        ("under_review", "Ride is under review"),
    ]
    STATUS_CHOICES = [
        ("active", "Active"),
        ("inactive", "Inactive"),
    ]
    VEHICLE_TYPE_CHOICES = [
        ("car", "Car"),
        ("bike", "Bike"),
        ("auto", "Auto"),
    ]

    phone = models.CharField(max_length=10, unique=True)
    first_name = models.CharField(max_length=50, blank=True, null=True)
    last_name = models.CharField(max_length=50, blank=True, null=True)
    ride_status = models.CharField(
        max_length=50,
        choices=RIDE_STATUS_CHOICES,
        default="not_in_ride"
    )
    status = models.CharField(
        max_length=50,
        choices=STATUS_CHOICES,
        default="active"
    )
    vehicle_number = models.CharField(max_length=15, blank=True, null=True)
    vehicle_type = models.CharField(
        max_length=50,
        choices=VEHICLE_TYPE_CHOICES,
        blank=True,
        null=True
    )
    vehicle_color = models.CharField(max_length=50, blank=True, null=True)
    vehicle_capacity = models.IntegerField(blank=True, null=True)

    # location fields
    latitude = models.DecimalField(max_digits=9, decimal_places=6, blank=True, null=True)
    longitude = models.DecimalField(max_digits=9, decimal_places=6, blank=True, null=True)
    location_last_updated = models.DateTimeField(blank=True, null=True)
    
    is_verified = models.BooleanField(default=False)
    is_blocked = models.BooleanField(default=False)
    role = models.CharField(max_length=20, default="captain")
    created_at = models.DateTimeField(default=timezone.now)