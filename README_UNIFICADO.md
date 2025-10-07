# eCommerce Unificado — BookStore

Este paquete *unificado* reúne en un solo repositorio:
- **backend-ci4/** → Backend en *CodeIgniter 4* con API REST (`/api/*`), JWT, CORS y la **SPA AngularJS** en `public/spa`.
- **backend-ci4/public/landing/** → Landing estática con assets (logo *BookStore*).
- **form-validator-react/** → Validador de formularios en **React + TypeScript (Vite)**.

> Todo usa el logo **BookStore**. El frontend (SPA) consume la API en `http://localhost:8080/api/*`.

---

## 1) Requisitos previos

- **PHP 8.1+** y **Composer** (para CodeIgniter 4).
- **MySQL** o **MariaDB** (si vas a usar base de datos real).
- **Node.js 18+** y **npm** (para el validador en React).

---

## 2) Backend (CodeIgniter 4) + SPA AngularJS

```bash
cd backend-ci4
# (si no existe vendor) instala dependencias de PHP
composer install

# Copia el entorno por defecto y ajusta tus variables si usas DB
cp .env.example .env

# Opcional: configura la base de datos en .env y ejecuta migraciones/seeders
# php spark migrate
# php spark db:seed NombreDelSeeder

# Lanza el servidor de desarrollo (por defecto en http://localhost:8080)
php spark serve
```

**Rutas útiles:**

- SPA AngularJS: `http://localhost:8080/spa/#/login` (Login / Registro / Pedidos)
- API REST base: `http://localhost:8080/api`
  - Auth: `POST /api/auth/register`, `POST /api/auth/login`, `GET /api/auth/me`
  - Pedidos: `GET/POST/PUT/DELETE /api/orders/*` (JWT requerido)
- Landing estática: `http://localhost:8080/landing/index.html`

> **CORS ya está habilitado** (ver `app/Filters/CorsFilter.php`). Si levantas la app de React en `http://localhost:5173`, estará permitida por defecto.

---

## 3) Form Validator (React + TS)

```bash
cd form-validator-react
# Si fuera necesario, instala dependencias
npm install

# Ejecuta en modo desarrollo (http://localhost:5173)
npm run dev
```
En la **SPA** verás un enlace “Validación (React)” que abre `http://localhost:5173` en una nueva pestaña.

> Si prefieres servir un build estático dentro del backend, ejecuta `npm run build` y copia el contenido de `form-validator-react/dist/` a `backend-ci4/public/spa/form-validator/`.

---

## 4) Variables importantes (por defecto)

- **API_BASE en AngularJS** → `'/api'` (ver `public/spa/js/app.js`).
- **Rutas en backend** → definidas en `app/Config/Routes.php` (grupo `api/*`).
- **JWT + CORS** → filtros en `app/Config/Filters.php` y `app/Filters/JWTAuthFilter.php`, `app/Filters/CorsFilter.php`.

Si mueves puertos/hosts:
- Cambia el **baseUrl** del backend (por ejemplo, sirviendo en otro puerto con `php spark serve --port 8081`).
- Asegúrate de que **CORS** permite el origen del frontend (modifica `CORS_ALLOWED_ORIGINS` en `.env` si lo quieres restringir).

---

## 5) Scripts rápidos (Windows)

En la raíz del proyecto hay dos scripts:

- `start-backend.bat` → Arranca CodeIgniter 4 (`php spark serve`).
- `start-form-validator.bat` → Arranca el validador React (`npm run dev`).

---

## 6) Prueba de punta a punta (paso a paso)

1. **Arranca el backend**:
   - `cd backend-ci4 && composer install && cp .env.example .env && php spark serve`
2. **Abre la SPA**: `http://localhost:8080/spa/#/register`
   - Crea un usuario → Inicia sesión → Deberías obtener un **JWT** y poder listar/crear **pedidos**.
3. **(Opcional) Abre la Landing**: `http://localhost:8080/landing/index.html`
4. **Arranca React**:
   - `cd form-validator-react && npm install && npm run dev`
   - Visita `http://localhost:5173` o usa el enlace en el menú de la SPA.

Si algo falla, revisa la **consola del navegador** y los logs en `backend-ci4/writable/logs/`.

---

## 7) Estructura de carpetas

```
ecommerce-unificado/
├─ backend-ci4/                 # CodeIgniter 4 + API + SPA AngularJS en public/spa
│  ├─ app/
│  ├─ public/
│  │  ├─ index.php             # Front-controller CI4
│  │  ├─ spa/                  # SPA AngularJS (Login/Registro/Pedidos)
│  │  └─ landing/              # Landing estática (logo BookStore + assets)
│  ├─ writable/
│  └─ ...
├─ form-validator-react/        # React + TS (Vite)
│  ├─ src/
│  ├─ public/
│  ├─ package.json
│  └─ ...
└─ README_UNIFICADO.md
```

¡Listo! Con esto tienes **todo en un solo paquete**, cada parte ejecutándose de forma clara y sin pisarse entre sí.
