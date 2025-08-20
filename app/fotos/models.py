from django.db import models

# Create your models here.
# app/fotos/models.py
class Foto(models.Model):
    titulo = models.CharField(max_length=100)
    imagem = models.ImageField(upload_to='images/')

    def __str__(self):
        return self.titulo