from django.contrib import admin
from .models import Cafeteria, Categoria, DetallePedido, Pago, Pedido, Productos, Rol, Usuarios

admin.site.register(Cafeteria)
admin.site.register(Categoria)
admin.site.register(DetallePedido)
admin.site.register(Pago)
admin.site.register(Pedido)
admin.site.register(Productos)
admin.site.register(Rol)
admin.site.register(Usuarios)