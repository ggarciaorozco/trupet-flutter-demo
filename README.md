# TruPet Web — demo responsive

Prototipo web desarrollado con Flutter Web a partir de la aplicación Flutter original. Conserva el catálogo, filtros, detalle de producto, constructor de Pack x5, carrito, suscripción de demostración e historial/recompra.

## Requisitos

- Flutter instalado y agregado al PATH.
- Chrome o Edge para ejecutar en navegador.

## Ejecutar en local

Desde la carpeta `trupet_demo`:

```bash
flutter pub get
flutter run -d chrome
```

Para generar la versión web de producción:

```bash
flutter build web --release
```

Los archivos listos para publicar quedan en `build/web`.

## Qué se adaptó para web

- Navegación superior en pantallas grandes y navegación inferior en móviles.
- Contenido centrado con ancho máximo para mejorar lectura en escritorio.
- Catálogo adaptable: una, dos o tres columnas según el ancho disponible.
- Acceso al carrito desde la barra superior en escritorio y móvil.
- Metadatos y título del navegador con identidad TruPet.

## Alcance y límites de esta demo

- Los productos, reseñas y pedidos son datos de ejemplo del prototipo; no representan datos confirmados de TruPet ni de clientes reales.
- El carrito y el historial se guardan localmente en el navegador/dispositivo mediante SharedPreferences.
- El checkout es simulado: no procesa pagos ni crea pedidos en los sistemas de TruPet.
- No hay autenticación, conexión a inventario, pasarela de pago ni integración con la tienda original.
- Los íconos de mascotas son marcadores visuales; deben reemplazarse por fotografías oficiales de producto autorizadas antes de una presentación comercial final.

Esta demo es una propuesta independiente de mejora y no está afiliada oficialmente a TruPet.
