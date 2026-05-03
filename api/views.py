from rest_framework.decorators import api_view
from rest_framework.response import Response
from django.http import JsonResponse
import json
import pytesseract

pytesseract.pytesseract.tesseract_cmd = r'C:\Program Files\Tesseract-OCR\tesseract.exe'

from .models import User, IoTData
from .serializers import UserSerializer

@api_view(['GET'])
def get_data(request):
    return Response({
        "message": "API working"
    })

import pytesseract
from PIL import Image
from .models import MedicalReport

def extract_text(image_path):
    img = Image.open(image_path)
    return pytesseract.image_to_string(img)

def generate_summary(text):
    if "fever" in text.lower():
        return "High fever detected"
    if "bpm" in text.lower():
        return "Heart rate related data found"
    return "Report processed"

@api_view(['POST'])
def upload_report(request):
    file = request.FILES.get('image')

    report = MedicalReport.objects.create(image=file)

    # OCR
    text = extract_text(report.image.path)

    # Summary
    summary = generate_summary(text)

    # Save in DB
    report.extracted_text = text
    report.summary = summary
    report.save()

    return Response({
        "summary": summary
    })
@api_view(['GET'])
def get_reports(request):
    reports = MedicalReport.objects.all().order_by('-id')

    data = []
    for r in reports:
        data.append({
            "id": r.id,
            "image": r.image.url,
            "summary": r.summary,
            "date": r.created_at.strftime("%d %b %Y")
        })

    return Response(data)
# ✅ Register API
@api_view(['POST'])
def register_user(request):
    serializer = UserSerializer(data=request.data)
    if serializer.is_valid():
        serializer.save()
        return Response({"message": "User Registered Successfully"})
    return Response(serializer.errors)


# ✅ Login API
@api_view(['POST'])
def login_user(request):
    name = request.data.get('name')

    try:
        user = User.objects.get(name=name)
        return Response({
            "message": "Login Successful",
            "user": UserSerializer(user).data
        })
    except User.DoesNotExist:
        return Response({"error": "User not found"})


# ✅ Chat API (GET request)
@api_view(['POST'])
def chat(request):
    message = request.data.get("message")

    print("💬 Message from Flutter:", message)

    return Response({
        "reply": f"You said: {message}"
    })

from twilio.rest import Client
from django.conf import settings
def make_call(phone, temp, hr):
    try:
        # 🔥 AUTO FORMAT NUMBER
        phone = str(phone)

        if not phone.startswith("+"):
            phone = "+91" + phone   # 👈 +91 auto add

        print("📞 Calling:", phone)

        client = Client(os.getenv("TWILIO_SID"), os.getenv("TWILIO_AUTH"))

        twiml = f"""
        <Response>
            <Say language="hi-IN" voice="alice">
                ध्यान दें! मरीज का तापमान {temp} डिग्री है और हार्ट रेट {hr} है।
            </Say>
        </Response>
        """

        call = client.calls.create(
            to=phone,
            from_=os.getenv("TWILIO_NUMBER"),
            twiml=twiml
        )

        print("📞 CALL SENT:", call.sid)

    except Exception as e:
        print("❌ CALL ERROR:", e)


# # ✅ IoT Data API (POST request)
from .models import Member
@api_view(['POST'])
def iot_data(request):

    temperature = float(request.data.get('temperature', 0))
    heart_rate = int(request.data.get('heart_rate', 0))

    print(f"🔥 IoT: {temperature}, {heart_rate}")

    IoTData.objects.create(
        temperature=temperature,
        heart_rate=heart_rate
    )

    members = Member.objects.all()

    for m in members:
        if temperature >= m.temp_limit or heart_rate >= m.hr_limit:

            print("🚨 ALERT for", m.name)

            if m.call:
                make_call(m.phone, temperature, heart_rate)

    return Response({"status": "saved"})




# ✅ Add Member
@api_view(['POST']) 
def add_member(request):
    data = request.data

    Member.objects.create(
        name=data.get("name"),
        phone=data.get("phone"),
        temp_limit=data.get("temp_limit"),
        hr_limit=data.get("hr_limit"),
        call=data.get("call"),
        sms=data.get("sms"),
    )
    print("New number added:", data.get("phone"))
    return Response({"status": "Member added"})


# ✅ Get Members
@api_view(['GET'])
def get_members(request):
    members = Member.objects.all().values()

    return Response(list(members))

# get data in flutter
@api_view(['GET'])
def latest_data(request):
    data = IoTData.objects.order_by('-id').first()  # 👈 FIX

    print("LATEST DATA:", data)   # 🔥 debug

    if data:
        return Response({
            "temperature": data.temperature,
            "heart_rate": data.heart_rate
        })

    return Response({"temperature": 0, "heart_rate": 0})

import google.generativeai as genai
from django.conf import settings
genai.configure(api_key="YOUR_API_KEY")

def analyze_health(data):
    model = genai.GenerativeModel("gemini-pro")
    
    prompt = f"""
    Analyze this health data and give a simple suggestion:
    Heart Rate: {data['bpm']}
    Temperature: {data['temp']}
    
    Give short advice.
    """
    
    response = model.generate_content(prompt)
    
    return response.text


import google.generativeai as genai
from django.conf import settings

genai.configure(api_key=settings.GEMINI_API_KEY)

@api_view(['GET'])
def test_gemini(request):
    try:
        model = genai.GenerativeModel('gemini-2.5-flash')
        response = model.generate_content("Hello")
        
        return Response({
            "reply": response.text
        })
    except Exception as e:
        return Response({"error": str(e)})
    

import google.generativeai as genai
from django.conf import settings

@api_view(['POST'])
def ai_chat(request):
    try:
        genai.configure(api_key=settings.GEMINI_API_KEY)

        user_msg = request.data.get("message", "")

        print("🔥 AI CHAT HIT:", user_msg)

        model = genai.GenerativeModel("models/gemini-1.5-flash")

        response = model.generate_content(user_msg)

        reply = response.text if hasattr(response, "text") else "No response"

        return Response({"reply": reply})

    except Exception as e:
        print("❌ ERROR:", e)
        return Response({"error": str(e)})
    
# avtar
