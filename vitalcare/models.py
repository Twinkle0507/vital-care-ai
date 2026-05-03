from django.db import models

class HealthData(models.Model):
    temperature = models.FloatField()
    humidity = models.FloatField()
    heart_rate = models.FloatField()
    spo2 = models.FloatField()
    created_at = models.DateTimeField(auto_now_add=True)
