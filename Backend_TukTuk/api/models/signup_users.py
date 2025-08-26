from django.db import models
from django.utils import timezone

class AppUser(models.Model):
    RIDE_STATUS_CHOICES = [
        ("not_in_ride", "User is not in a ride"),
        ("pending", "Ride is pending"),
        ("accepted", "Ride is accepted"),
        ("arrived", "Captain has arrived"),
        ("payment", "Ride in payment progress"),
        ("under_review", "Ride is under review"),
    ]

    phone = models.CharField(max_length=10, unique=True)
    first_name = models.CharField(max_length=50, blank=True, null=True)
    last_name = models.CharField(max_length=50, blank=True, null=True)
    ride_status = models.CharField(
        max_length=50,
        choices=RIDE_STATUS_CHOICES,
        default="not_in_ride"
    )
    is_verified = models.BooleanField(default=False)
    is_blocked = models.BooleanField(default=False)
    role = models.CharField(max_length=20, default="user")
    created_at = models.DateTimeField(default=timezone.now)
    
    
    # location fields
    latitude = models.DecimalField(max_digits=9, decimal_places=6, blank=True, null=True)
    longitude = models.DecimalField(max_digits=9, decimal_places=6, blank=True, null=True)
    location_last_updated = models.DateTimeField(blank=True, null=True)

    def __str__(self):
        return f"{self.phone} ({self.role})"
