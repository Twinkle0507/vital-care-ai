from django.urls import path
from . import views

urlpatterns = [
    path('chat/', views.chat),
    path('iot/', views.iot_data),
    path('get-data/', views.get_data),
    path('latest/', views.latest_data),
    path('add-member/', views.add_member),
    path('members/', views.get_members),
    path('upload-report/', views.upload_report),
    path('reports/', views.get_reports),
    path('test-gemini/', views.test_gemini),
    path('ai-chat/', views.ai_chat),
]
