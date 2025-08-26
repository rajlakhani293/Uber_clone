from django.db import models
from django.utils import timezone

class UserOtpHistory(models.Model):
    user = models.ForeignKey(
        "api.AppUser",
        on_delete=models.CASCADE,
        related_name="user_otp_history",
        null=True,
        blank=True
    )
    phone = models.CharField(max_length=10)
    otp = models.CharField(max_length=4)
    purpose = models.CharField(max_length=50)
    created_at = models.DateTimeField(auto_now_add=True)
    is_expired = models.BooleanField(default=False)

    def is_otp_expired(self, expiry_seconds=300):
        expiry_time = self.created_at + timezone.timedelta(seconds=expiry_seconds)
        return timezone.now() > expiry_time or self.is_expired

    def __str__(self):
        return f"{self.phone} - {self.otp} ({self.purpose}) at {self.created_at}"


class CaptainOtpHistory(models.Model):
    captain = models.ForeignKey(
        "api.Captain",
        on_delete=models.CASCADE,
        related_name="captain_otp_history",
        null=True,
        blank=True
    )
    phone = models.CharField(max_length=10)
    otp = models.CharField(max_length=4)
    purpose = models.CharField(max_length=50)
    created_at = models.DateTimeField(auto_now_add=True)
    is_expired = models.BooleanField(default=False)

    def is_otp_expired(self, expiry_seconds=300):
        expiry_time = self.created_at + timezone.timedelta(seconds=expiry_seconds)
        return timezone.now() > expiry_time or self.is_expired

    def __str__(self):
        return f"{self.phone} - {self.otp} ({self.purpose}) at {self.created_at}"

