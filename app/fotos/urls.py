from django.urls import path
from .views import galeria_view

urlpatterns = [
    # Esta linha define que a raiz do app chama a função galeria_view
    path('', galeria_view, name='galeria'),
]