# ExpressBites

| | |
|---|---|
| Integrante | Esteban Ramírez Cáceres |
| Curso | Programación Móvil (IF2004), grupo 601 |
| Versión | 2.0 (entregable final) |
| Fecha | 2026-12-05 |

## Tabla de contenido

1. [Descripción general](#1-descripción-general)
2. [Problema](#2-problema)
3. [Objetivos](#3-objetivos)
4. [Stakeholders, actores y roles](#4-stakeholders-actores-y-roles)
5. [Alcance](#5-alcance)
6. [Funcionalidades](#6-funcionalidades)
7. [Requerimientos funcionales](#7-requerimientos-funcionales)
8. [Requerimientos no funcionales](#8-requerimientos-no-funcionales)
9. [Reglas de negocio](#9-reglas-de-negocio)
10. [Modelo de datos](#10-modelo-de-datos)
11. [Pantallas y mapa de navegación](#11-pantallas-y-mapa-de-navegación)
12. [Mockup](#12-mockup)
13. [Historias de usuario, casos de uso, restricciones y supuestos](#13-historias-de-usuario-casos-de-uso-restricciones-y-supuestos)
14. [Arquitectura técnica y navegación implementada](#14-arquitectura-técnica-y-navegación-implementada)
15. [Almacenamiento: nube y local](#15-almacenamiento-nube-y-local)
16. [Aportes por integrante](#16-aportes-por-integrante)
17. [Historial de cambios](#historial-de-cambios)
18. [Referencias](#referencias)
19. [Declaración de uso de inteligencia artificial](#declaración-de-uso-de-inteligencia-artificial)

---

## 1. Descripción general

ExpressBites es una app Android hecha con Flutter para pedir comida con anticipación en la cafetería del campus. Funciona con el modelo Pick & Go: la persona arma su pedido desde el celular, elige a qué hora lo recoge y recibe un ticket con un código único (Claim ID). En el mostrador solo muestra el código y retira su pedido, sin hacer fila.

Es para tres grupos:

- **Estudiantes y docentes**, que tienen descansos cortos y no pueden perder 15 a 20 minutos en una fila.
- **Personal de barra**, que ve los pedidos con anticipación, los marca listos y los entrega validando el código.
- **La cafetería**, que reparte mejor la carga en las horas pico.

Esta versión final agrega a la del entregable 1:

- **Nube:** cuentas con Firebase Authentication y datos en Firestore (catálogo y pedidos en tiempo real).
- **Copia local:** SQLite guarda el catálogo y los pedidos para verlos sin internet. El tema y la sesión también se guardan en el teléfono.
- **Clima:** una API pública (Open-Meteo) sugiere bebidas calientes o frías según el tiempo.
- **Avisos:** una notificación en el teléfono cuando el pedido está listo.

## 2. Problema

En universidades o edificios corporativos los estudiantes, docentes y trabajadores pueden disponer de ventanas de tiempo reducidas y estrictas (descansos de 15 a 30 minutos o lapsos breves entre clases y actividades laborales). Durante las horas de mayor afluencia en establecimientos de comida y cafeterías universitarias o corporativas (8:00 a.m. a 11:00 a.m. y 12:00 m. a 2:00 p.m.), una persona debe hacer filas presenciales de 15 a 20 minutos solo para ordenar en caja y esperar el turno de preparación de sus alimentos.

Hoy en día, el usuario se ve obligado a perder la totalidad de su tiempo de descanso en la fila o en la espera de su alimento, llegar tarde a sus compromisos o resignarse a comprar productos ultraprocesados en cafeterías o máquinas expendedoras. Por su parte, el personal del mostrador y cocina enfrenta picos excesivos de estrés, congestión en barra, y frecuentes errores al tomar pedidos personalizados de forma verbal, generando retrasos y mermas sin posibilidad de prever la demanda anticipada.

## 3. Objetivos

### 3.1 Objetivo general

Permitir que un cliente explore el catálogo de la cafetería, personalice los ingredientes de sus productos, programe una franja de recogida y genere su ticket digital con código único en menos de 2 minutos desde su celular, reduciendo el tiempo de espera físico en el establecimiento a menos de 1 minuto.

| Métrica | Situación actual | Objetivo del proyecto |
|---|---|---|
| Tiempo total de orden y recogida | 15 a 20 minutos (fila física en caja + espera de preparación) | Menos de 2 min en la app + entrega inmediata (menos de 1 min en mostrador) |
| Tasa de error en pedidos personalizados | Alta (confusiones verbales por ruido ambiental y prisa en caja) | Baja (la app deja las especificaciones claras) |
| Previsibilidad del tiempo de descanso | Nula (depende de la fila física) | 99 % predecible (franja de entrega elegida por el usuario) |

### 3.2 Objetivos específicos

- **a)** Hacer un pedido completo (elegir, personalizar, franja y confirmar) en menos de 2 minutos.
- **b)** Mostrar el ticket sin conexión en el 100 % de los pedidos confirmados.
- **c)** Generar 0 Claim ID repetidos.
- **d)** Mostrar el catálogo sin internet con la última copia guardada.

## 4. Stakeholders, actores y roles

### Stakeholders

- **El cliente (estudiante, docente u oficinista):** quiere evitar filas y recibir su pedido recién preparado, con sus personalizaciones cumplidas.
- **El personal de cocina:** no usa la app del cliente, pero se beneficia de recibir los pedidos con anticipación, lo que reduce el caos en horas pico.
- **El cajero y el personal de entrega en mostrador:** quieren descongestionar la fila y validar entregas con códigos únicos.
- **La administración de la cafetería:** quiere más atención por minuto, más ventas y fidelización.

### Actores

- **Cliente (actor principal):** explora categorías, personaliza productos, elige la franja de recogida, confirma el pedido y presenta su ticket.
- **Personal de barra (actor operativo):** consulta los pedidos entrantes, valida el Claim ID que presenta el cliente, entrega el pedido y mantiene el menú del día.
- **Firebase (sistema externo):** Authentication guarda las cuentas y Firestore guarda el catálogo y los pedidos.
- **Open-Meteo (sistema externo):** API pública de clima, sin clave.
- **SQLite y almacenamiento local (sistema local):** guardan la copia del catálogo y de los pedidos, el tema y la sesión para usarlos sin conexión.

### Roles

| Rol | Qué puede hacer |
|---|---|
| Cliente | Ver el catálogo, personalizar productos, usar el carrito, confirmar el pedido, ver el ticket, el historial y el perfil |
| Personal de barra | Ver los pedidos entrantes, marcarlos listos, validar el Claim ID y entregar, y activar o desactivar productos del menú |

El inicio de sesión usa correo y contraseña con Firebase Authentication. El rol se guarda en Firestore, en `usuarios/{uid}`. Al registrarse desde la app la cuenta siempre es de **cliente**. El rol **personal** lo asigna el administrador cambiando `rol` a `personal` en ese documento, desde la consola de Firebase.

## 5. Alcance

### 5.1 Incluye

- Inicio de sesión con correo y contraseña, con rol de Cliente o Personal de barra.
- Perfil del cliente con sus datos de cuenta e historial de pedidos anteriores.
- Vista del personal de barra con los pedidos entrantes ordenados por franja de recogida.
- Catálogo categorizado (Bebidas calientes, Bebidas frías, Repostería, Combos, Especiales del día).
- Personalizador de productos (tamaños, tipo de leche, extras y notas) con actualización inmediata del precio.
- Carrito con cantidades y desglose de subtotales.
- Selector de franja de recogida (Pick & Go): "En 15 minutos", "En 30 minutos" o una hora específica.
- Confirmación del pedido con **ticket digital** (Claim ID único y resumen).
- Copia local del ticket activo y del catálogo para verlos sin conexión.
- Recomendación de bebidas según el clima, tema claro u oscuro y aviso cuando el pedido está listo.

### 5.2 No incluye

- Pasarelas de pago con dinero real (PSE, Stripe, tarjetas). El pago es presencial contra el ticket.
- Delivery o geolocalización de repartidores (el modelo es solo Pick & Go presencial).
- Chat en vivo con cocina.
- Panel administrativo web completo para inventarios.
- iOS: la plataforma objetivo es solo Android.

Lo que se planeó y no se hizo aparece como **Recortado**, con su razón, en la sección 7.

## 6. Funcionalidades

### Cliente

- Crear cuenta, iniciar y cerrar sesión.
- Ver el catálogo por categorías y buscar por nombre.
- Ver una recomendación de bebida según el clima.
- Personalizar un producto (tamaño, leche, extras y notas) viendo el precio en tiempo real.
- Usar el carrito: sumar y quitar cantidades, ver el total.
- Elegir la franja de recogida y confirmar el pedido.
- Ver el ticket con el Claim ID, también sin conexión.
- Ver el historial de pedidos y su estado.
- Recibir un aviso cuando el pedido está listo.
- Elegir el tema claro, oscuro o del sistema.

### Personal de barra

- Ver los pedidos activos ordenados por franja de recogida.
- Marcar un pedido como listo.
- Validar el Claim ID y entregar el pedido sin doble despacho.
- Activar o desactivar productos del menú del día, y cargar el menú de ejemplo si el catálogo está vacío.
- Ver el perfil, cambiar el tema y cerrar sesión.

## 7. Requerimientos funcionales

Estados: **Implementado** (como se planeó), **Modificado** (se hizo distinto a lo planeado), **Nuevo** (no estaba en el entregable 1) y **Recortado** (se planeó y no se hizo).

| ID | Requerimiento | Rol | Prioridad | Estado | Razón |
|---|---|---|---|---|---|
| RF-01 | Crear cuenta con correo y contraseña | Ambos | Alta | Modificado | Antes se elegía el rol al entrar. Ahora el registro siempre crea un cliente y el administrador asigna `personal` en la consola de Firebase. Si cualquiera pudiera elegir "personal", las reglas por rol no protegerían nada |
| RF-02 | Iniciar y cerrar sesión con Firebase Authentication | Ambos | Alta | Implementado | — |
| RF-03 | Ver el catálogo por categorías desde Firestore | Cliente | Alta | Implementado | Las fotos de producto se recortaron (ver abajo) |
| RF-04 | Buscar productos por nombre | Cliente | Media | Implementado | — |
| RF-05 | Personalizar tamaño, leche, extras y notas con precio en tiempo real | Cliente | Alta | Modificado | Sin endulzantes. La leche ahora sí suma al precio |
| RF-06 | Carrito con cantidades +/- y total | Cliente | Alta | Implementado | — |
| RF-07 | Franja de recogida "En 15 min", "En 30 min" u hora fija (RN-04) | Cliente | Alta | Implementado | — |
| RF-08 | Confirmar el pedido en Firestore con Claim ID único (RN-05) | Cliente | Alta | Implementado | — |
| RF-09 | Ticket digital con código, franja, desglose, total y estado | Cliente | Alta | Modificado | El ticket no lleva código QR (ver QR más abajo). El Claim ID en texto cumple la función |
| RF-10 | Ver el ticket activo sin conexión | Cliente | Alta | Modificado | La copia local es SQLite en vez de Hive, que es lo que enseñan las guías del curso |
| RF-11 | Historial de pedidos | Cliente | Media | Implementado | — |
| RF-12 | Ver pedidos activos ordenados por franja y marcarlos listos | Personal | Alta | Implementado | — |
| RF-13 | Validar el Claim ID y entregar sin doble despacho | Personal | Alta | Implementado | Solo se entregan pedidos que ya están listos |
| RF-14 | Activar o desactivar productos del menú | Personal | Media | Nuevo | Hacía falta para cargar y mantener el catálogo en la nube |
| RF-15 | Recomendación de bebidas según el clima (API Open-Meteo) | Cliente | Media | Nuevo | Requisito de API REST del entregable final |
| RF-16 | Elegir tema claro, oscuro o del sistema, y que se conserve | Ambos | Baja | Nuevo | Requisito de preferencias locales |
| RF-17 | Aviso en el teléfono cuando el pedido está listo | Cliente | Media | Nuevo | Requisito de notificaciones |
| RF-18 | Marcar un pedido como retrasado | Personal | Baja | Recortado | Era de prioridad baja y no es parte del flujo principal. Con el estado "Listo" el personal ya comunica el avance |
| RF-19 | Fotos de producto | Cliente | Baja | Recortado | Guardar imágenes exige Cloud Storage, que requiere el plan Blaze (de pago). El catálogo funciona con nombre, categoría y precio |
| RF-20 | Código QR en el ticket | Cliente | Baja | Recortado | El Claim ID en texto grande cumple la función de validar en el mostrador. Un QR exigiría un lector en la app del personal |

## 8. Requerimientos no funcionales

| ID | Categoría | Requerimiento |
|---|---|---|
| RNF-01 | Sin conexión | Sin internet, el cliente ve el catálogo y su ticket desde el teléfono, con un aviso visible. Confirmar un pedido se bloquea con una explicación y el carrito no se pierde. El personal ve la última lista de pedidos con aviso, y "Marcar listo", "Entregar" y los cambios de disponibilidad del menú se bloquean con una explicación (no quedan en cola) |
| RNF-02 | Rendimiento | La consulta del clima espera máximo 5 s y el envío de un pedido máximo 8 s. Después se muestra un error con opción de reintentar |
| RNF-03 | Seguridad | Ninguna clave en el repositorio. Las reglas de Firestore dependen del rol: los productos se leen sin sesión y solo los escribe el personal; el cliente solo lee y crea sus propios pedidos; el personal lee todos y solo cambia `estado`; nadie borra pedidos; cada usuario lee su documento, la app solo crea clientes y nadie cambia el rol desde la app. La sesión se guarda cifrada (flutter_secure_storage). La contraseña nunca se guarda ni viaja entre pantallas |
| RNF-04 | Compatibilidad | Android 7.0 o superior (minSdk de Flutter 3.47) |
| RNF-05 | Usabilidad táctil | Botones principales fijos abajo, al alcance del pulgar, de al menos 48 dp |
| RNF-06 | Consumo de datos | El catálogo se descarga una vez y se actualiza solo con los cambios (Firestore en tiempo real) |
| RNF-07 | Calidad | `flutter analyze` sin problemas y `flutter test` en verde |

## 9. Reglas de negocio

| ID | Regla | Dónde se cumple en el código |
|---|---|---|
| RN-01 | Un producto con opciones obligatorias (el tamaño) no se agrega al carrito sin elegir una opción válida | `armarItem` (`lib/domain/entities/item_pedido.dart`) lanza `Falla('tamano-requerido')` |
| RN-02 | Cualquier modificación (tamaño, leche, extras) recalcula y muestra el precio total al instante | `precioPersonalizado` (`lib/domain/entities/item_pedido.dart`) |
| RN-03 | No se puede programar la recogida ni confirmar con el carrito vacío | `NuevoPedido` (`lib/domain/entities/nuevo_pedido.dart`) lanza `Falla('carrito-vacio')` |
| RN-04 | La hora de recogida debe ser al menos 15 minutos posterior a la hora actual | `NuevoPedido` lanza `Falla('hora-invalida')` con `margenMinimo` de 15 minutos |
| RN-05 | Todo pedido confirmado genera un identificador irrepetible (Claim ID) | `claimIdDe` (`lib/domain/entities/pedido.dart`) deriva `EB-XXXXXXXX` del id aleatorio de Firestore |

## 10. Modelo de datos

| Entidad | Atributos principales | Dónde se guarda |
|---|---|---|
| Usuario | uid, correo, rol | Firebase Authentication + Firestore `usuarios/{uid}`. Copia cifrada en el teléfono (uid, correo, rol) |
| Producto | id, nombre, categoría, precio, minutosPreparación, disponible | Firestore `productos`. Copia en SQLite (tabla `productos`) |
| Pedido | id, uid, ítems, total, recogida, creado, estado | Firestore `pedidos`. Copia en SQLite (tabla `pedidos`, ítems como JSON) |
| ItemPedido | productoId, nombre, tamaño, leche, extras, notas, precioUnitario, cantidad | Dentro de cada pedido |
| Preferencia | tema | SharedPreferences (clave `tema`) |
| Clima | temperatura, lluvia | No se guarda: se consulta a Open-Meteo |

Estados de un pedido: `en_preparacion`, `listo` y `entregado`.

```mermaid
erDiagram
    USUARIO ||--o{ PEDIDO : "hace"
    PEDIDO ||--|{ ITEM_PEDIDO : "contiene"
    ITEM_PEDIDO }o--|| PRODUCTO : "se basa en"

    USUARIO {
        string uid
        string correo
        string rol
    }
    PRODUCTO {
        string id
        string nombre
        string categoria
        int precio
        int minutosPreparacion
        bool disponible
    }
    PEDIDO {
        string id
        string uid
        int total
        datetime recogida
        datetime creado
        string estado
    }
    ITEM_PEDIDO {
        string productoId
        string nombre
        string tamano
        string leche
        string extras
        string notas
        int precioUnitario
        int cantidad
    }
```

## 11. Pantallas y mapa de navegación

| ID | Pantalla | Rol | Propósito | Requerimientos | Archivo |
|---|---|---|---|---|---|
| P-01 | Login y registro | Ambos | Entrar o crear cuenta (cliente) | RF-01, RF-02 | `lib/presentation/cuenta/login_pantalla.dart` |
| P-02 | Catálogo | Cliente | Ver, filtrar y buscar; clima | RF-03, RF-04, RF-15 | `lib/presentation/catalogo/catalogo_pantalla.dart` |
| P-03 | Detalle | Cliente | Personalizar un producto | RF-05 | `lib/presentation/catalogo/detalle_producto_pantalla.dart` |
| P-04 | Carrito | Cliente | Cantidades, franja y confirmar | RF-06, RF-07, RF-08 | `lib/presentation/carrito/carrito_pantalla.dart` |
| P-05 | Ticket digital | Cliente | Código y estado al confirmar | RF-09 | `lib/presentation/pedidos/ticket_pantalla.dart` |
| P-06 | Ticket activo | Cliente | El mismo ticket, también sin conexión | RF-10 | `lib/presentation/pedidos/ticket_pantalla.dart` |
| P-07 | Perfil | Ambos | Cuenta, tema y cerrar sesión | RF-02, RF-16 | `lib/presentation/perfil/perfil_pantalla.dart` |
| P-08 | Historial | Cliente | Pedidos anteriores | RF-11 | `lib/presentation/pedidos/historial_pantalla.dart` |
| P-09 | Pedidos entrantes | Personal | Marcar listo, validar y entregar | RF-12, RF-13 | `lib/presentation/personal/pedidos_personal_pantalla.dart` |
| P-10 | Menú del día | Personal | Disponibilidad del menú | RF-14 | `lib/presentation/personal/menu_personal_pantalla.dart` |

```mermaid
flowchart TD
    P01["P-01 Login y registro"] -->|cliente| P02["P-02 Catálogo"]
    P01 -->|personal| P09["P-09 Pedidos entrantes"]
    P02 --> P03["P-03 Detalle"]
    P03 -->|devuelve ItemPedido| P02
    P02 --> P04["P-04 Carrito"]
    P04 -->|confirmar| P05["P-05 Ticket digital"]
    P02 --> P06["P-06 Ticket activo"]
    P02 --> P07["P-07 Perfil"]
    P07 --> P08["P-08 Historial"]
    P08 --> P06
    P09 --> P10["P-10 Menú del día"]
    P09 --> P07
```

## 12. Mockup

Los mockups del entregable 1 están en `docs/mockup/` (también en [`mockup/mockup.html`](mockup/mockup.html)). Sirvieron de guía para las pantallas.

**P-01 Login.** Formulario con correo y contraseña. Valida el formato antes de enviar.

![P-01 Login](mockup/p01-login.png)

**P-02 Catálogo.** Buscador, categorías, productos con nombre y precio, y accesos al carrito, al ticket y al perfil.

![P-02 Catálogo](mockup/p02-catalogo.png)

**P-03 Detalle y personalización.** Opciones de tamaño, leche y extras. Una barra fija abajo muestra el precio total en tiempo real.

![P-03 Detalle](mockup/p03-detalle-producto.png)

**P-04 Carrito.** Ítems con botones + y -, selector de franja de recogida y botón de confirmar.

![P-04 Carrito](mockup/p04-carrito.png)

**P-05 Ticket digital.** Tarjeta con el Claim ID en letra grande, hora de recogida, desglose, total y estado.

![P-05 Ticket digital](mockup/p05-ticket-digital.png)

**P-06 Ticket activo (sin conexión).** El mismo ticket, leído de la copia guardada en el teléfono.

![P-06 Ticket sin conexión](mockup/p06-ticket-offline.png)

**P-07 Perfil.** Datos de la cuenta y botón "Pedidos recientes".

![P-07 Perfil](mockup/p07-perfil.png)

**P-08 Historial de pedidos.** Lista de pedidos anteriores con Claim ID, fecha, franja, total y estado.

![P-08 Historial](mockup/p08-historial-pedidos.png)

**P-09 Pedidos entrantes (personal).** Pedidos ordenados por franja de recogida, con el detalle de cada uno.

![P-09 Pedidos del personal](mockup/p09-pedidos-personal.png)

**P-10 Menú del día (personal).** Sin mockup (pantalla añadida en la entrega final).

### 12.1 Qué cambió frente al mockup

- El catálogo es una lista y no una cuadrícula con fotos (las fotos se recortaron, ver RF-19).
- El ticket no tiene código QR; el Claim ID va en texto (ver RF-20).
- Hay un aviso de "sin conexión" en el catálogo, el carrito y el ticket.
- El catálogo tiene una tarjeta con la recomendación según el clima.
- El perfil permite elegir el tema claro, oscuro o del sistema.
- El personal tiene una pantalla nueva, P-10, para activar o desactivar productos.
- Sin conexión, el personal ve la última lista con un aviso y los botones que escriben quedan bloqueados.

## 13. Historias de usuario, casos de uso, restricciones y supuestos

### Historias de usuario

#### HU-01: Exploración del menú por categorías

- **Como** cliente con poco tiempo disponible,
- **Quiero** filtrar los alimentos y bebidas por categorías claras,
- **Para** encontrar rápido lo que deseo sin revisar listas largas.
- **Criterios de aceptación:**
  - La pantalla principal muestra un selector de categorías.
  - Al seleccionar una categoría, los productos se filtran al instante.
  - Cada tarjeta de producto muestra nombre y precio base.

#### HU-02: Personalización de producto con cálculo inmediato

- **Como** cliente con preferencias y restricciones alimentarias,
- **Quiero** elegir variantes (tipo de leche, tamaño y extras),
- **Para** armar mi producto a la medida y conocer el costo exacto antes de ordenar.
- **Criterios de aceptación:**
  - Al marcar un extra con costo, el precio del botón de agregar se actualiza en tiempo real.
  - Las opciones obligatorias se validan antes de agregar al carrito.

#### HU-03: Programación de hora de recogida (Pick & Go)

- **Como** estudiante con horarios ajustados de clase,
- **Quiero** definir la hora en la que pasaré por mi pedido,
- **Para** asegurar que esté listo al llegar y no perder mi descanso.
- **Criterios de aceptación:**
  - Hay atajos ("En 15 min", "En 30 min") y un selector de hora fija.
  - No se permiten horas pasadas ni con un margen menor a 15 minutos.

#### HU-04: Generación y visualización del ticket digital

- **Como** cliente que confirmó su pedido,
- **Quiero** recibir un ticket con código único y resumen,
- **Para** presentarlo en la barra al retirar mis alimentos.
- **Criterios de aceptación:**
  - La pantalla muestra el código alfanumérico en letra grande y legible.
  - El ticket queda guardado en el teléfono para abrirlo sin internet.

#### HU-05: Gestión de pedidos entrantes por franja horaria (personal)

- **Como** personal del local,
- **Quiero** ver los pedidos ordenados por franja de recogida,
- **Para** saber qué preparar primero y tenerlo listo a tiempo.
- **Criterios de aceptación:**
  - La lista ordena los pedidos por hora de recogida.
  - Cada pedido muestra variantes, notas y estado.
  - Permite pasar el pedido a "Listo para recoger".

#### HU-06: Verificación de ticket y entrega de pedido (personal)

- **Como** personal de barra,
- **Quiero** validar el código del ticket que presenta el cliente,
- **Para** entregar el pedido correcto a la persona correcta.
- **Criterios de aceptación:**
  - Permite cotejar el código contra los pedidos activos.
  - Al confirmar la entrega el pedido pasa a "Entregado" y no se puede reclamar otra vez.

#### HU-07: Consulta del ticket activo sin conexión

- **Como** cliente que hizo un pedido,
- **Quiero** ver mi ticket sin depender de datos móviles,
- **Para** mostrarlo en la barra al recoger mi orden.
- **Criterios de aceptación:**
  - La app abre el ticket del pedido en curso sin red.
  - Muestra el Claim ID, la franja, el desglose y el total.
  - Lee los datos de la copia local (SQLite).

#### HU-08: Consulta del historial de pedidos

- **Como** cliente frecuente,
- **Quiero** ver mis pedidos anteriores desde mi perfil,
- **Para** recordar qué pedí y cuánto pagué.
- **Criterios de aceptación:**
  - Desde el perfil, el botón "Pedidos recientes" abre el historial.
  - Cada pedido muestra Claim ID, fecha, franja, total y estado.
  - Los pedidos van del más reciente al más antiguo.
  - Si no hay pedidos, se muestra un mensaje.

### Casos de uso

#### Explorar el menú y filtrar por categorías

- **Actor.** Cliente.
- **Precondición.** El cliente tiene abierta la pantalla principal.
- **Flujo principal.**
  1. El cliente selecciona una categoría.
  2. La app filtra los productos de esa categoría.
  3. La app muestra la lista con nombre y precio base.
- **Excepción.** Si la categoría no tiene productos disponibles, la app lo avisa.

#### Personalizar un producto

- **Actor.** Cliente.
- **Precondición.** El cliente seleccionó un producto.
- **Flujo principal.**
  1. El cliente elige tamaño, leche, extras o notas.
  2. El ViewModel (ChangeNotifier) recalcula el precio y la pantalla lo muestra.
  3. El cliente presiona el botón de agregar.
  4. La app guarda el producto con sus opciones en el carrito.
- **Excepción.** Si falta el tamaño, la app no deja agregar y lo indica.

#### Programar la franja de recogida

- **Actor.** Cliente.
- **Precondición.** Hay al menos un producto en el carrito.
- **Flujo principal.**
  1. El cliente entra al carrito.
  2. Elige "En 15 min", "En 30 min" o una hora específica.
  3. La app valida el margen mínimo y lo asocia al pedido.
- **Excepción.** Si la hora es anterior a la actual más 15 minutos, la app avisa y pide otra.

#### Confirmar el pedido y generar el ticket

- **Actor.** Cliente.
- **Precondición.** Hay productos en el carrito y una franja válida.
- **Flujo principal.**
  1. El cliente presiona confirmar.
  2. La app envía el pedido a Firestore, que le da un id único del que sale el Claim ID.
  3. La app guarda una copia del pedido en SQLite.
  4. La app muestra el ticket.
- **Excepción.** Si falla la comunicación o no hay internet, la app lo avisa y deja los productos en el carrito para reintentar. El reintento no crea pedidos duplicados.

#### Consultar y gestionar pedidos por horario (personal)

- **Actor.** Personal de barra.
- **Precondición.** El personal inició sesión con rol `personal`.
- **Flujo principal.**
  1. El personal ve los pedidos activos por franja de recogida.
  2. Revisa el detalle y las notas.
  3. Marca el pedido como "Listo para recoger" cuando está empacado.
- **Excepción.** Sin conexión, el personal ve la última lista con un aviso y "Marcar listo" se bloquea con una explicación. El marcado de pedidos retrasados se recortó (RF-18).

#### Validar el ticket y entregar en mostrador

- **Actor.** Personal de barra.
- **Precondición.** El cliente presenta el código de su ticket.
- **Flujo principal.**
  1. El personal ingresa el Claim ID.
  2. La app valida que el pedido exista y muestra el detalle.
  3. El personal entrega el pedido.
  4. El personal marca el ticket como "Entregado".
- **Excepción.** Si el código no existe o el pedido ya fue entregado, la app avisa y evita el doble despacho. Solo se entregan pedidos que ya están listos.

#### Consultar el ticket activo sin conexión

- **Actor.** Cliente.
- **Precondición.** El cliente confirmó un pedido y el ticket está guardado en el teléfono.
- **Flujo principal.**
  1. El cliente abre el ticket activo sin conexión.
  2. La app lee los datos de SQLite.
  3. La app muestra Claim ID, hora, desglose y estado.
- **Excepción.** Si no hay ticket activo, la app dice que no hay pedidos en curso.

### Restricciones

- **Tecnología:** solo Flutter y Dart.
- **Estado:** con `ChangeNotifier`, como en las guías del curso (sin paquetes de estado).
- **Tiempo:** 17 semanas académicas.
- **Equipo:** una persona (el entregable 1 se hizo en grupo, ver sección 16).
- **Pagos:** sin pasarelas reales. El pago es presencial contra el ticket.
- **Conectividad:** el ticket activo y el último catálogo deben poder leerse sin internet.
- **Plataforma:** Android. No iOS. SQLite impide ejecutar la app en Windows o Chrome.
- **Costo:** solo servicios gratuitos (Firebase en plan Spark y Open-Meteo).

### Supuestos

- Cada cafetería tiene un menú pequeño que el personal puede mantener.
- El personal de barra se registra desde la app y el administrador cambia su rol a `personal` desde la consola de Firebase.
- El teléfono tiene internet al hacer y confirmar el pedido. El resto se puede consultar sin conexión.

## 14. Arquitectura técnica y navegación implementada

**Stack:** Flutter 3.47.2 (canal stable) y Dart 3.13.2. Versiones fijas en `pubspec.yaml`, sin `^`.

**Estado:** MVVM con `ChangeNotifier` y `ListenableBuilder` (semana 12). Cada pantalla escucha a su ViewModel. No hay paquetes de manejo de estado ni de navegación.

**Capas:** Clean Architecture (semana 13) con tres capas: `domain`, `data` y `presentation`. La regla es que `presentation` nunca importa `data`, y `domain` no depende de Flutter ni de Firebase.

### Paquetes

| Paquete | Versión | Para qué |
|---|---|---|
| firebase_core | 5.1.0 | Inicializar Firebase |
| firebase_auth | 7.0.1 | Cuentas con correo y contraseña |
| cloud_firestore | 7.1.0 | Catálogo y pedidos en la nube |
| sqflite | 2.4.2+1 | Copia local del catálogo y los pedidos |
| path | 1.9.1 | Ruta del archivo de la base SQLite |
| shared_preferences | 2.5.5 | Tema claro u oscuro |
| flutter_secure_storage | 11.2.0 | Sesión cifrada (uid, correo, rol) |
| http | 1.6.0 | Llamada a la API de clima Open-Meteo |
| flutter_local_notifications | 22.3.3 | Aviso de pedido listo |
| flutter_lints | 6.0.0 | Reglas de análisis de código (desarrollo) |

### Diagrama de capas

```mermaid
flowchart LR
    subgraph presentation["presentation (pantallas y ViewModels)"]
        P["Pantallas"] --> VM["ViewModels (ChangeNotifier)"]
    end
    subgraph domain["domain (entidades, reglas y contratos)"]
        E["Entidades y reglas RN-01 a RN-05"]
        C["Contratos de repositorios"]
    end
    subgraph data["data (fuentes de datos)"]
        F["Firestore y Firebase Auth"]
        S["SQLite"]
        A["API Open-Meteo"]
        L["SharedPreferences y almacenamiento seguro"]
    end
    VM --> C
    VM --> E
    F -.implementa.-> C
    S -.implementa.-> C
    A -.implementa.-> C
    L -.implementa.-> C
```

### Estructura de `lib/`

```
lib/
  main.dart                      arma las dependencias y elige las fuentes
  firebase_options.dart          generado por flutterfire (ignorado por Git)
  domain/
    entities/                    Producto, ItemPedido, Pedido, NuevoPedido, Usuario, Clima, catalogo
    repositories/                contratos: cuenta, productos, pedidos, clima, preferencias
    failures/falla.dart          Falla (error con código)
  data/
    firestore/                   cuenta, productos y pedidos en la nube
    sqlite/                      base local, productos y pedidos
    respaldo/                    nube con copia local (ProductosConRespaldo, PedidosConRespaldo)
    api/                         open_meteo_clima_repository
    dtos/                        conversión entre datos externos y entidades
    local/                       preferencias_locales, sesion_segura
    avisos/                      notificación de pedido listo
    menu_inicial.dart            menú de ejemplo
    proteger.dart                traduce errores de Firebase a Falla
  presentation/
    app.dart, raiz_pantalla.dart, dependencias.dart
    cuenta/  catalogo/  carrito/  pedidos/  perfil/  personal/  tema/  comun/
```

### Cómo se intercambia la fuente de datos

En `lib/main.dart` se arma `ProductosConRespaldo` con la nube (`FirestoreProductosRepository`) y la copia local (`SqliteProductosRepository`). Para una demo de arquitectura se puede poner solo una de las dos fuentes. Como las pantallas solo conocen el contrato `ProductosRepository`, la presentación no cambia.

### Manejo de errores

Los repositorios de datos capturan los errores de Firebase, de red o de SQLite y los convierten en una `Falla` con un código (por ejemplo `sin-conexion`, `tiempo-agotado` o `permission-denied`). Los ViewModels guardan ese código y la pantalla lo muestra con `mensajeDe` (`lib/presentation/comun/mensajes.dart`), que lo traduce a un mensaje claro en español.

### Navegación

La app usa `Navigator.push` y `Navigator.pop` con `MaterialPageRoute`. No hay rutas nombradas ni paquetes de navegación. `RaizPantalla` decide la pantalla inicial: login si no hay sesión, catálogo si el rol es cliente y pedidos entrantes si es personal. Al cerrar sesión se cierran las pantallas abiertas y la raíz vuelve a mostrar el login.

| Pantalla | Archivo | Desde dónde se llega | Dato que recibe y devuelve |
|---|---|---|---|
| P-01 Login | `presentation/cuenta/login_pantalla.dart` | `RaizPantalla`, sin sesión | Recibe el `CuentaViewModel` |
| P-02 Catálogo | `presentation/catalogo/catalogo_pantalla.dart` | `RaizPantalla`, rol cliente | Recibe `Usuario` y dependencias |
| P-03 Detalle | `presentation/catalogo/detalle_producto_pantalla.dart` | P-02 (`push`) | Recibe `Producto`. Devuelve `ItemPedido` con `pop` |
| P-04 Carrito | `presentation/carrito/carrito_pantalla.dart` | P-02 (`push`) | Recibe el `CarritoViewModel` y el seguimiento de pedidos |
| P-05 Ticket digital | `presentation/pedidos/ticket_pantalla.dart` | P-04 al confirmar (`pushReplacement`) | Recibe el `Pedido` |
| P-06 Ticket activo | `presentation/pedidos/ticket_pantalla.dart` | P-02 (ícono de ticket) o P-08 | Recibe el `Pedido` |
| P-07 Perfil | `presentation/perfil/perfil_pantalla.dart` | P-02 o P-09 | Recibe `Usuario`, cuenta y tema |
| P-08 Historial | `presentation/pedidos/historial_pantalla.dart` | P-07 | Recibe el seguimiento de pedidos del cliente |
| P-09 Pedidos entrantes | `presentation/personal/pedidos_personal_pantalla.dart` | `RaizPantalla`, rol personal | Recibe `Usuario` y dependencias |
| P-10 Menú del día | `presentation/personal/menu_personal_pantalla.dart` | P-09 (`push`) | Recibe las dependencias |

## 15. Almacenamiento: nube y local

| Dato | Dónde se guarda | Por qué | Sin conexión |
|---|---|---|---|
| Cuenta (correo y contraseña) | Firebase Authentication | Inicio de sesión seguro. La contraseña nunca toca el teléfono | No se puede iniciar sesión ni registrarse. La sesión ya iniciada se conserva |
| Rol del usuario | Firestore `usuarios/{uid}` + almacenamiento seguro | La app decide qué pantallas mostrar | Se lee la copia cifrada y la app abre en el rol correcto |
| Productos | Firestore `productos` + SQLite | Catálogo central que el personal actualiza | Se muestra la última copia con aviso. Los cambios de disponibilidad del menú se bloquean con explicación |
| Pedidos | Firestore `pedidos` + SQLite | El personal los ve en tiempo real y el cliente tiene su ticket | Cliente: ticket e historial visibles, confirmar se bloquea con explicación. Personal: ve la última lista con aviso, y "Marcar listo" y "Entregar" se bloquean con explicación |
| Tema | SharedPreferences | Es una preferencia del teléfono | Funciona igual |
| Sesión (uid, correo, rol) | flutter_secure_storage | Dato sensible: va cifrado | Funciona igual |
| Clima | No se guarda (API Open-Meteo) | Cambia todo el tiempo | Tarjeta con error y botón Reintentar |

### Reglas de seguridad de Firestore

Las reglas dependen del rol. En lenguaje simple:

- **productos:** cualquiera los lee; solo el personal escribe.
- **pedidos:** el cliente solo lee y crea los suyos (siempre en preparación). El personal lee todos y solo puede cambiar el campo `estado`. Nadie borra pedidos.
- **usuarios:** cada persona lee su propio documento. La app solo crea cuentas de cliente y nadie puede cambiar el rol desde la app.

Contenido de [`firestore.rules`](../firestore.rules):

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    function autenticado() {
      return request.auth != null;
    }

    // El rol vive en usuarios/{uid}.rol ('cliente' | 'personal').
    // Si el documento no existe, get() falla y la regla deniega.
    function esPersonal() {
      return autenticado() &&
        get(/databases/$(database)/documents/usuarios/$(request.auth.uid)).data.rol == 'personal';
    }

    // Menú: lo ve cualquiera; solo el personal lo modifica.
    match /productos/{id} {
      allow read: if true;
      allow write: if esPersonal();
    }

    match /pedidos/{id} {
      // El cliente lee los suyos (consulta where uid == suyo); el personal, todos.
      allow read: if autenticado() &&
        (resource.data.uid == request.auth.uid || esPersonal());

      // El cliente crea pedidos a su nombre y siempre en preparación.
      allow create: if autenticado() &&
        request.resource.data.uid == request.auth.uid &&
        request.resource.data.estado == 'en_preparacion';

      allow update: if
        // Reintento del mismo set() por su dueño, mientras sigue en preparación.
        (autenticado() &&
          resource.data.uid == request.auth.uid &&
          resource.data.estado == 'en_preparacion' &&
          request.resource.data.uid == request.auth.uid &&
          request.resource.data.estado == 'en_preparacion') ||
        // El personal solo puede cambiar el estado.
        (esPersonal() &&
          request.resource.data.diff(resource.data).affectedKeys().hasOnly(['estado']));

      allow delete: if false;
    }

    match /usuarios/{uid} {
      allow read: if autenticado() && request.auth.uid == uid;
      // Desde la app solo se crean clientes; el rol 'personal' se asigna en la consola.
      allow create: if autenticado() && request.auth.uid == uid &&
        request.resource.data.rol == 'cliente';
      allow update, delete: if false;
    }
  }
}
```

## 16. Aportes por integrante

El equipo del entregable final es de una sola persona. La evidencia sale del historial de Git y de los pull requests del repositorio `sebas2001betancur/express_bites`. Los commits aparecen con el autor `Pedrito2626` (cuenta de GitHub del autor) y los merges con su nombre.

| Integrante | Aportes principales | Evidencia (PR o commits) |
|---|---|---|
| Esteban Ramírez Cáceres | Entregable final completo: investigación de widgets, capa de dominio con las reglas RN-01 a RN-05, configuración de Firebase y Android, capa de datos (Firestore, SQLite, API de clima, almacenamiento local), cuenta con roles y tema, catálogo con clima, carrito, pedidos, ticket e historial, vista del personal, arranque de la app y correcciones de la revisión final. También el perfil, los mockups, la presentación y las pantallas faltantes del alcance del entregable 1 | PR #8 a #17 (`feature/actividad-widgets`, `feature/dominio`, `feature/configuracion-firebase`, `feature/capa-datos`, `feature/cuenta-tema`, `feature/catalogo-clima`, `feature/carrito-pedidos`, `feature/personal`, `feature/arranque`, `fix/revision-final`). Commits en `lib/domain`, `lib/data` y `lib/presentation`. Entregable 1: commits `4089e66`, `171a19d`, `a1750e1`, `7c662a4`, `f4fc00e` y `ddbfc03` (PR #5, #6 y #7). Fusionó los PR #2, #3 y #4 de septiembre |

### Ex-integrantes (entregable 1)

El entregable 1 se hizo en grupo. Estos son sus aportes según el historial de Git.

| Ex-integrante | Aportes principales | Evidencia (PR o commits) |
|---|---|---|
| Sebastian Santiago Betancur Alvarez (cuenta `sebas2001betancur`) | Proyecto inicial con `flutter create`, título y descripción del alcance, y el esqueleto de septiembre: modelo, datos y providers del catálogo y carrito, pantalla de carrito, vista de detalles de cada producto y descripción de los pedidos. Fusionó los PR #1, #5, #6 y #7 | `8d5b6ba`, `0d98f50`, `c8f45e8`, `718dcb6`, `88ffb59`, `b0c5790`, `438cb10`, `500f7a9`, `c18a3e9`. Merges de PR #1, #5, #6 y #7 |
| Sara Betancur | Dos commits al README: agregar los usuarios de GitHub y una actualización del README | `c7907e0` y `9220785` (este último con el nombre de cuenta `Sarabe1110`) |

## Historial de cambios

| Fecha | Qué cambió | Por qué | Quién |
|---|---|---|---|
| 2026-08-28 | Proyecto inicial con Flutter y primera versión del alcance (`docs/alcance.md`) | Entregable 1 | Sebastian Santiago Betancur Alvarez y Sara Betancur |
| 2026-09-11 a 2026-09-24 | Esqueleto de la app: modelo y datos del catálogo y el carrito, pantallas de carrito y detalle de producto | Entregable 1 | Sebastian Santiago Betancur Alvarez |
| 2026-09-25 | Pantalla de perfil, validación de correo y contraseña, mockups y pantallas faltantes en el alcance (historial de pedidos) | Entregable 1 | Esteban Ramírez Cáceres |
| 2026-09-26 | Presentación de la sustentación en HTML | Entregable 1 | Esteban Ramírez Cáceres |
| 2026-10-17 | Ejemplos de widgets (`LinearProgressIndicator`, `ChoiceChip`, `AnimatedContainer`) | Actividad de widgets | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #8: investigación de widgets, ajuste del Dropdown de leche y `.metadata` fuera de Git | Dejar la base limpia | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #9: capa de dominio con entidades y reglas RN-01 a RN-05 | Separar las reglas de negocio de Flutter y Firebase (Clean Architecture) | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #10: configuración de Firebase, versiones fijas de paquetes y Android | Requisito de nube y reproducibilidad | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #11: capa de datos con Firestore, SQLite, API de clima y almacenamiento local | Nube, copia local y API REST | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #12: cuenta con roles, tema persistido y pantalla de login | Autenticación y preferencias locales | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #13: catálogo con filtros, búsqueda y recomendación por clima | Catálogo desde la nube y API REST | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #14: carrito con franjas, pedidos en la nube, ticket, historial y perfil | Flujo completo del cliente | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #15: vista del personal con validación de Claim ID y menú del día | Flujo del personal | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #16: conexión con Firebase y SQLite, enrutado por rol y retiro del esqueleto inicial | Unir las capas en una app que funcione | Esteban Ramírez Cáceres |
| 2026-11-21 | PR #17: el ticket refleja cuando el pedido llega al servidor, el reintento no crea duplicados, solo se entregan pedidos listos, el clima no queda cargando y se aplica `dart format` | Correcciones de la revisión final | Esteban Ramírez Cáceres |
| 2026-11-21 | Cambió la gestión de estado de Riverpod a `ChangeNotifier` | Es lo que enseñan las guías del curso (semana 12) y evita un paquete extra | Esteban Ramírez Cáceres |
| 2026-11-21 | Cambió el almacenamiento local de Hive o shared_preferences a SQLite (y shared_preferences solo para el tema) | Es lo que enseñan las guías de persistencia y permite consultar pedidos y catálogo | Esteban Ramírez Cáceres |
| 2026-12-04 | El registro desde la app siempre crea clientes; el rol `personal` lo asigna el administrador en la consola de Firebase (RF-01) | Si cualquiera pudiera elegir "personal", las reglas por rol no protegerían nada | Esteban Ramírez Cáceres |
| 2026-12-04 | Reglas de Firestore por rol (RNF-03) | Que cada rol solo pueda hacer lo que le corresponde | Esteban Ramírez Cáceres |
| 2026-12-04 | Sin conexión, el personal ve la última lista con aviso y las acciones que escriben se bloquean con explicación (RNF-01) | Antes quedaban en cola y el personal creía que ya se habían hecho | Esteban Ramírez Cáceres |
| 2026-12-04 | Recortes: marcar pedido retrasado (RF-18), fotos de producto (RF-19) y QR del ticket (RF-20) | RF-18 es de prioridad baja. Las fotos exigen Cloud Storage con plan Blaze (de pago). El Claim ID en texto cumple la función del QR | Esteban Ramírez Cáceres |
| 2026-11-21 | Nuevos requerimientos: menú del personal, clima, tema y aviso de pedido listo (RF-14 a RF-17) | Requisitos del entregable final | Esteban Ramírez Cáceres |
| 2026-12-04 | El equipo pasó a una sola persona | El grupo del entregable 1 quedó reducido al autor de esta versión | Esteban Ramírez Cáceres |
| 2026-12-04 | `docs/alcance.md` se unió a este documento y se borró | Dejar una sola fuente de verdad, sin contradicciones | Esteban Ramírez Cáceres |
| 2026-12-04 | Documentación final: este documento, README y presentación | Entregable final | Esteban Ramírez Cáceres |

## Referencias

| Referencia | Se usó en |
|---|---|
| Sitio del curso de Programación Móvil: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/ | Guía general |
| Semana 07: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/semana-07/ | Widgets y pantallas (secciones 11 y 12) |
| Semana 08: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/semana-08/ | Navegación y paso de datos (sección 14) |
| Persistencia y nube: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/persistencia-y-nube/ | Firestore, SQLite y almacenamiento local (secciones 10 y 15) |
| Semana 12: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/semana-12/ | MVVM con `ChangeNotifier` (sección 14) |
| Semana 13: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/semana-13/ | Capas domain, data y presentation (sección 14) |
| Actividad del entregable final: https://oscarleosanchez.github.io/sitio-iue-2026-02/movil/proyecto-entregable-final/actividad/ | Requisitos del entregable y de esta documentación |
| Documentación de Flutter: https://docs.flutter.dev | Widgets, navegación, pruebas (secciones 11, 14) |
| Firebase Authentication: https://firebase.google.com/docs/auth | Cuentas y sesión (sección 4) |
| Cloud Firestore: https://firebase.google.com/docs/firestore | Catálogo y pedidos (secciones 10 y 15) |
| Reglas de seguridad de Firestore: https://firebase.google.com/docs/firestore/security/get-started | Reglas por rol (RNF-03, sección 15) |
| Open-Meteo: https://open-meteo.com/en/docs | Recomendación según el clima (RF-15) |

## Declaración de uso de inteligencia artificial

Se usó Claude Code (Anthropic) como asistente para analizar las actividades del curso, planear la implementación, generar y revisar el código, las pruebas y la documentación, tomando como base las guías del curso. El autor revisó, ejecutó y probó todo el trabajo, y responde por el contenido de este documento y del código entregado.
