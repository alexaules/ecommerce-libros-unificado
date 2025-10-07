# eCommerce Libros – Proyecto Unificado (CodeIgniter 4 + AngularJS)

Este proyecto integra el **backend desarrollado en CodeIgniter 4** con el **frontend en AngularJS SPA**, formando una plataforma completa de comercio electrónico llamada **BookStore**, que permite gestionar productos, usuarios y pedidos con autenticación segura mediante **JWT**.

---

## Contenido
- [eCommerce Libros – Proyecto Unificado (CodeIgniter 4 + AngularJS)](#ecommerce-libros--proyecto-unificado-codeigniter-4--angularjs)
  - [Contenido](#contenido)
  - [Arquitectura general](#arquitectura-general)
  - [Modelos y Vistas](#modelos-y-vistas)
    - [Modelos](#modelos)
    - [Vistas (Frontend SPA)](#vistas-frontend-spa)
  - [Autenticación y Seguridad](#autenticación-y-seguridad)
    - [Autenticación JWT](#autenticación-jwt)
    - [Medidas de seguridad implementadas](#medidas-de-seguridad-implementadas)
  - [Capturas de pantalla](#capturas-de-pantalla)
  - [Instalación y configuración](#instalación-y-configuración)
    - [Requisitos previos](#requisitos-previos)
    - [Pasos de instalación](#pasos-de-instalación)
  - [Ejecución del proyecto](#ejecución-del-proyecto)
  - [Créditos](#créditos)

---

## Arquitectura general

El proyecto sigue una arquitectura **Cliente–Servidor RESTful**, donde:

- **Backend:** Framework **CodeIgniter 4**, maneja la lógica del negocio, validaciones, seguridad y persistencia de datos en **MySQL**.  
- **Frontend:** Framework **AngularJS** que consume los endpoints del backend a través de peticiones **HTTP AJAX**, funcionando como una **Single Page Application (SPA)**.  
- **Comunicación:** JSON mediante **HTTP REST**.  
- **Autenticación:** Basada en **JSON Web Token (JWT)**.

**Estructura de carpetas principal:**
```
ecommerce-libros-unificado/
├── backend-ci4/
│   ├── app/
│   ├── public/
│   ├── writable/
│   └── .env
└── public/spa/
    ├── js/
    ├── css/
    ├── templates/
    └── index.html
```

---

## Modelos y Vistas

### Modelos
Los modelos están en `app/Models/` y manejan las operaciones con la base de datos.

- **UserModel.php**  
  Define las operaciones CRUD para los usuarios. Incluye validaciones de campos únicos (`email`) y hashing de contraseñas.

- **ProductModel.php**  
  Controla la gestión de productos: creación, edición, listado y eliminación.

- **OrderModel.php**  
  Gestiona los pedidos asociados a cada usuario autenticado. Incluye validaciones de estado y total.

Cada modelo usa `$allowedFields` para proteger contra “mass assignment” y los métodos `findAll()`, `save()`, `delete()` y `update()` del ORM de CodeIgniter.

---

### Vistas (Frontend SPA)
Las vistas están implementadas en **AngularJS** dentro de la carpeta `public/spa/`.

Principales componentes:
- **index.html** – punto de entrada principal.
- **templates/**  
  - `login.html` – formulario de acceso de usuarios.  
  - `register.html` – formulario de registro.  
  - `products.html` – listado y administración de productos.  
  - `orders.html` – gestión completa de pedidos.
- **controllers/**  
  Controladores AngularJS que gestionan el flujo de datos y comunicación con la API (`$http`).

---

## Autenticación y Seguridad

### Autenticación JWT
- **Controlador:** `app/Controllers/AuthController.php`
- **Registro:** Crea usuarios con contraseñas cifradas (`password_hash`).
- **Login:** Verifica credenciales (`password_verify`) y genera un **JWT** firmado con `JWT_SECRET` definido en `.env`.
- **Filtro:** `app/Filters/JWTAuthFilter.php` intercepta solicitudes, valida el token y añade el `user_id` a la request.
- **Rutas protegidas:** Definidas en `app/Config/Routes.php` bajo el grupo `/api` con el filtro `'jwt'`.

### Medidas de seguridad implementadas
- Hash seguro de contraseñas (`bcrypt`).
- Validaciones de formularios y reglas `is_unique` en registro.
- Tokens JWT con expiración controlada.
- Protección **CORS** (`CorsFilter.php`) para permitir únicamente dominios definidos en `.env`.
- Protección **CSRF** activa para formularios no API.
- Campos `$allowedFields` en modelos para prevenir inyecciones.
- Uso de cabeceras seguras (`Content-Security-Policy`, `X-Frame-Options`).

---

## Capturas de pantalla

| Módulo | Descripción | Imagen |
|--------|--------------|--------|
| 🏠 Inicio | Página principal de la SPA | ![Inicio](screenshots/home.png) |
| 🔐 Login | Autenticación de usuarios con JWT | ![Login](screenshots/login.png) |
| 🛒 Productos | Gestión CRUD de productos | ![Productos](screenshots/products.png) |
| 📦 Pedidos | Creación y seguimiento de pedidos | ![Pedidos](screenshots/orders.png) |

> Las capturas deben colocarse en la carpeta `/screenshots/` dentro del proyecto.

---

## Instalación y configuración

### Requisitos previos
- PHP ≥ 8.1  
- Composer  
- MySQL o MariaDB  
- Node.js (opcional, si deseas servir la SPA con un servidor externo)

### Pasos de instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/tuusuario/ecommerce-libros-unificado.git
   cd ecommerce-libros-unificado/backend-ci4
   ```

2. **Instalar dependencias**
   ```bash
   composer install
   ```

3. **Configurar entorno**
   Copia el archivo `.env.example` y renómbralo a `.env`  
   Ajusta las variables:
   ```
   database.default.hostname = localhost
   database.default.database = bookstore_db
   database.default.username = root
   database.default.password =
   JWT_SECRET = "tu_clave_secreta"
   app.CSRFProtection = true
   ```

4. **Crear las tablas**
   Ejecuta migraciones:
   ```bash
   php spark migrate
   ```
   Si deseas datos de prueba:
   ```bash
   php spark db:seed DemoSeeder
   ```

---

## Ejecución del proyecto

1. **Iniciar el servidor de desarrollo**
   ```bash
   php spark serve
   ```
   Por defecto se ejecuta en `http://localhost:8080`.

2. **Abrir la SPA**
   Abre en tu navegador:
   ```
   http://localhost:8080/spa/#/
   ```

3. **Pruebas recomendadas**
   - Regístrate con un nuevo usuario.  
   - Inicia sesión.  
   - Crea, edita y elimina pedidos.  
   - Verifica el flujo de autenticación (el token se guarda en `localStorage`).

---

## Créditos
Proyecto desarrollado por **Alexis Aules**  
Estudiante de **Maestría en Ingeniería de Software Informático**
" " 
