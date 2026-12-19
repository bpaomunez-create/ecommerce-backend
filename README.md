# FiXi 3D - Backend (API REST)

<!-- ============================================================
     QUÉ ES ESTO:
     Este es el backend de FiXi 3D, una tienda en línea de
     impresión 3D personalizada hecha en Argentina.
     Es una API REST hecha en Express que habla con PostgreSQL.
     ============================================================ -->

## Tecnologías que usamos

<!-- Acá listamos las herramientas principales del proyecto.
     Sirve para que quien lea el README sepa con qué está hecho. -->

- Node.js + Express (el servidor y las rutas)
- PostgreSQL (la base de datos: local en desarrollo, Neon en producción)
- pg, dotenv, cors, bcryptjs, jsonwebtoken (las librerías clave)
- Arquitectura por capas: models / Controllers / routes / middlewares

## Estructura del proyecto

<!-- Este árbol muestra dónde está cada cosa dentro de backend/.
     Lo hacemos así para que se entienda rápido la organización. -->
backend/
├── main.js # Punto de entrada: levanta el servidor
├── src/
│ ├── app.js # Configuración de Express y CORS
│ ├── configdb/db.js # Pool de conexión a PostgreSQL
│ ├── models/ # Consultas SQL (clientes, productos, categorías, pedidos)
│ ├── Controllers/ # Lógica de cada endpoint
│ ├── routes/ # Definición de rutas
│ └── middlewares/ # Verificación de JWT y rol admin
├── database/ # schema.sql y seeds.sql
└── .env.example

text

## Cómo ejecutar el proyecto en local

<!-- Estos son los pasos reales que seguimos para levantarlo.
     Si alguien clona el repo, con esto le alcanza. -->

1. Instalar dependencias:
   ```bash
   pnpm install
Crear un archivo .env a partir de .env.example con:

text
PORT=3000
DB_HOST=localhost
DB_USER=postgres
DB_PASSWORD=
DB_NAME=tienda_dw2
DB_PORT=5432
DB_SSL=false
DB_SSL_CA=
FRONT_URL=http://localhost:4200
JWT_SECRET=cualquier_clave_secreta
JWT_EXPIRES=2h
Crear la base y cargar datos:

bash
psql -U postgres -c "CREATE DATABASE tienda_dw2;"
psql -U postgres -d tienda_dw2 -f ../database/schema.sql
psql -U postgres -d tienda_dw2 -f ../database/seeds.sql
Levantar el servidor:

bash
node main.js
Queda en http://localhost:3000.

Endpoints principales
<!-- Esta tabla resume las rutas más importantes de la API. Está para que se vea de un vistazo qué puede hacer el backend. -->
Método	Ruta	Descripción
POST	/auth/registro	Registrar cliente
POST	/auth/login	Iniciar sesión (devuelve JWT)
GET	/auth/perfil	Perfil del cliente autenticado
GET	/categorias	Listar categorías activas
POST/PUT/DELETE	/categorias	CRUD de categorías (admin)
GET	/productos	Listar productos con categoría
GET	/productos/:id	Detalle de producto
POST/PUT/DELETE	/productos	CRUD de productos (admin)
POST	/pedidos	Crear pedido (requiere JWT)
GET	/pedidos	Pedidos del cliente autenticado
GET	/pedidos/admin/todos	Todos los pedidos (admin)
PATCH	/pedidos/:id/estado	Cambiar estado (admin)
GET	/pedidos/:id/qr	Datos del pedido para QR
Producción
<!-- Acá dejamos las URLs reales donde quedó publicado el proyecto. -->
Backend desplegado en Render: https://ecommerce-backend-5zkb.onrender.com

