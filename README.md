# BARBER APPOINTMENT — Prototipo Android

Aplicación Flutter de demostración para reservar citas en barberías de Bucaramanga y área metropolitana.

## Decisiones incluidas
- Solo el administrador agrega barberías (catálogo de demostración precargado).
- El cliente paga directamente en la barbería.
- Ubicación inicial: Bucaramanga, Piedecuesta y Floridablanca.
- Interfaz juvenil con tema oscuro y acentos verde lima.

## Funciones del prototipo
- Inicio y barberías destacadas.
- Explorar y filtrar barberías por categoría y búsqueda.
- Ver servicios y precios.
- Elegir fecha y hora y confirmar una reserva.
- Consultar y cancelar reservas durante la sesión.

## Importante: estado actual
Este proyecto es un **prototipo funcional local**, no está listo todavía para publicar como servicio real. Los datos de barberías, precios y horarios son de ejemplo. Las reservas se guardan solo en memoria mientras la aplicación está abierta. No hay cuentas, servidor, panel administrativo, sincronización ni bloqueo de horarios duplicados.

## Ejecutar en Android
1. Instala Flutter SDK y Android Studio.
2. Descomprime este proyecto.
3. Abre una terminal dentro de la carpeta del proyecto.
4. Ejecuta:
   ```bash
   flutter create . --platforms=android
   flutter pub get
   flutter run
   ```
5. Conecta un teléfono Android con depuración USB o inicia un emulador.

## Generar paquete para Google Play (cuando esté completado)
```bash
flutter build appbundle --release
```
El archivo AAB se genera en `build/app/outputs/bundle/release/app-release.aab`.

Antes de publicar se debe configurar el identificador definitivo de la aplicación, firma de lanzamiento, política de privacidad, ficha de Play Store, permisos y pruebas. Para reservas reales se recomienda conectar una API y base de datos con autenticación y gestión de disponibilidad.

## Próxima fase recomendada
Crear backend y panel privado del administrador para dar de alta barberías, editar servicios/precios, gestionar horarios y revisar/cancelar reservas. Después, habilitar cuentas de clientes y notificaciones.


## Generar APK mediante GitHub Actions (sin instalar Flutter en el PC)
1. Crea una cuenta en GitHub si no tienes una.
2. Crea un repositorio nuevo y sube el contenido de esta carpeta.
3. En el repositorio abre la pestaña **Actions**.
4. Selecciona **Build Android APK** y pulsa **Run workflow**.
5. Cuando termine, abre la ejecución y descarga el artefacto **BARBER-APPOINTMENT-APK**.
6. Dentro del ZIP del artefacto estará `app-release.apk`, que puedes pasar a tu Android e instalar.

Este flujo compila el prototipo. No convierte las reservas en un servicio sincronizado ni valida horarios reales.
