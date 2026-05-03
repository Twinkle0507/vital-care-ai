from rest_framework.decorators import api_view
from rest_framework.response import Response
from .models import HealthData
from .serializers import HealthDataSerializer

# 🔥 ESP8266 से data आएगा (POST)
@api_view(['POST'])
def iot_data(request):
    serializer = HealthDataSerializer(data=request.data)
    if serializer.is_valid():
        serializer.save()
        return Response({"status": "Data Saved Successfully"})
    return Response(serializer.errors)

# 🔥 App या browser के लिए data (GET)
@api_view(['GET'])
def get_data(request):
    data = HealthData.objects.all().order_by('-created_at')[:10]
    serializer = HealthDataSerializer(data, many=True)
    return Response(serializer.data)
