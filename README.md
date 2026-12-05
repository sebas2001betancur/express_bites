# ExpressBites

App Android en Flutter para pedir comida anticipada en la cafetería del campus: el cliente arma y personaliza su pedido, elige una franja de recogida (Pick & Go) y recibe un ticket con código único; el personal de barra ve los pedidos en tiempo real, los marca listos y los entrega validando el código.

![Catálogo](docs/mockup/p02-catalogo.png)

Documento del proyecto: [`docs/definicion.md`](docs/definicion.md)

## Integrante

- Esteban Ramírez Cáceres

## Versiones

- Flutter 3.47.2 (canal stable)
- Dart 3.13.2
- Android 7.0 o superior (emulador o teléfono). No corre en Windows ni en Chrome porque usa SQLite.

## Cómo ejecutarlo

1. Clonar el repositorio.
2. Configurar Firebase (una sola vez, ver abajo).
3. Instalar dependencias y ejecutar:

```bash
flutter pub get
flutter run
```

Pruebas automáticas: `flutter analyze` (sin problemas) y `flutter test` (en verde).

## Configuración de Firebase

Los archivos de Firebase **no están en el repositorio** (están en `.gitignore`). Cada quien los genera con su propio proyecto:

1. Crear un proyecto en https://console.firebase.google.com (sin Analytics).
2. Activar **Authentication → Correo electrónico/contraseña**.
3. Crear **Firestore** en modo producción.
4. Instalar las herramientas:
   ```bash
   pnpm add -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   ```
5. Desde la raíz del proyecto:
   ```bash
   flutterfire configure --project=<ID_DEL_PROYECTO> --platforms=android
   ```
   Esto crea `lib/firebase_options.dart`, `android/app/google-services.json` y `firebase.json`.
6. Publicar las reglas de seguridad, de una de dos formas:
   - Pegar el contenido de [`firestore.rules`](firestore.rules) en **Firestore → Reglas** de la consola y pulsar **Publicar**.
   - O desde la terminal: agregar a `firebase.json` (lo genera `flutterfire configure`) la entrada `"firestore": { "rules": "firestore.rules" }` y ejecutar `firebase deploy --only firestore:rules --project <ID_DEL_PROYECTO>`

No se necesitan otras claves: la API de clima (Open-Meteo) es pública. [`.env.example`](.env.example) lo explica.

## Usuarios de ejemplo para la sustentación

| Rol | Correo | Contraseña |
|---|---|---|
| Cliente | cliente@expressbites.co | cliente123 |
| Personal de barra | barra@expressbites.co | barra123 |

Al registrarse desde la app, la cuenta siempre es de **cliente**. Para el usuario de personal:

1. Registrar `barra@expressbites.co` desde la app.
2. En la consola de Firebase, ir a **Firestore → usuarios** y abrir el documento de esa cuenta.
3. Cambiar el campo `rol` de `cliente` a `personal`.
4. Cerrar sesión y volver a entrar.

Si el proyecto de Firebase es nuevo y el menú está vacío: entrar como personal → ícono **Menú** → **Cargar menú de ejemplo**.

## Estructura

```
lib/
  domain/        entidades, reglas de negocio y contratos (sin Flutter ni Firebase)
  data/          Firestore, SQLite, API de clima, preferencias, almacenamiento seguro, avisos
  presentation/  pantallas y ViewModels (ChangeNotifier)
  main.dart      arma las dependencias y elige las fuentes de datos
docs/            definición, mockups y presentación
```
