# app/fotos/views.py
from django.shortcuts import render, redirect
from .models import Foto

def galeria_view(request):
    if request.method == 'POST':
        # Lógica de Upload
        titulo = request.POST.get('titulo')
        imagem = request.FILES.get('imagem')
        if titulo and imagem:
            Foto.objects.create(titulo=titulo, imagem=imagem)
        return redirect('galeria')

    fotos = Foto.objects.all().order_by('-id') # Mais recentes primeiro
    return render(request, 'galeria.html', {'fotos': fotos})