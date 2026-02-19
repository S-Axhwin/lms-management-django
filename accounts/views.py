from rest_framework import generics, permissions
from .serializers import UserSerializer
from .models import User

class RegisterView(generics.CreateAPIView):
    queryset = User.objects.all()
    PERMISSION_CLASSES = (permissions.AllowAny,)
    serializer_class = UserSerializer
