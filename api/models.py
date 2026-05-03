from django.db import models


# 👤 User Model
class User(models.Model):
    name = models.CharField(max_length=100)
    age = models.IntegerField()
    gender = models.CharField(max_length=10)
    blood_group = models.CharField(max_length=5)

    def __str__(self):
        return self.name


# 📡 IoT Data Model
class IoTData(models.Model):
    temperature = models.FloatField()
    heart_rate = models.IntegerField()   # ✅ pulse → heart_rate
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Temp: {self.temperature}, HR: {self.heart_rate}"    
    

# member model
class Member(models.Model):
    name = models.CharField(max_length=100)
    phone = models.CharField(max_length=15)
    temp_limit = models.FloatField()
    hr_limit = models.IntegerField()
    call = models.BooleanField(default=True)
    sms = models.BooleanField(default=False)

    def __str__(self):
        return self.name
    
class MedicalReport(models.Model):
    image = models.ImageField(upload_to='reports/')
    extracted_text = models.TextField(null=True, blank=True)
    summary = models.TextField(null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)