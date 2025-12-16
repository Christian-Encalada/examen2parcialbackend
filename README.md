# Tienda Online - Backend NestJS con PostgreSQL

Backend API para una aplicación de tienda online donde vendedores pueden listar artículos y clientes pueden realizar pedidos.

## 🚀 Tecnologías

- **NestJS** - Framework Node.js
- **PostgreSQL** - Base de datos
- **TypeORM** - ORM para PostgreSQL
- **TypeScript** - Lenguaje de programación

## 📋 Requisitos Previos

- Node.js (v18 o superior)
- npm o yarn
- Cuenta en Neon Database (o cualquier PostgreSQL)

## 🔧 Instalación

1. Instalar dependencias:
```bash
npm install
```

2. Configurar la base de datos:

Este proyecto usa **Neon Database** (PostgreSQL en la nube). La conexión ya está configurada en el archivo `.env`:

```env
DATABASE_URL=postgresql://neondb_owner:npg_Haq42jtCQlKA@ep-muddy-haze-ah29fovz-pooler.c-3.us-east-1.aws.neon.tech/neondb?sslmode=require
PORT=3000
```

**Nota:** Las tablas se crean automáticamente al iniciar la aplicación gracias a `synchronize: true` en TypeORM.

## 🏃‍♂️ Ejecutar la aplicación

### Modo desarrollo:
```bash
npm run start:dev
```

### Modo producción:
```bash
npm run build
npm run start:prod
```

El servidor estará disponible en: `http://localhost:3000`

## 📡 API Endpoints

### Items (Artículos)

- **GET** `/items` - Obtener todos los artículos
- **GET** `/items/:id` - Obtener un artículo específico
- **POST** `/items` - Crear un artículo nuevo
  ```json
  {
    "name": "Laptop",
    "description": "Laptop HP 15 pulgadas",
    "price": 599.99,
    "stock": 10
  }
  ```
- **PUT** `/items/:id` - Actualizar un artículo
- **DELETE** `/items/:id` - Eliminar un artículo

### Orders (Pedidos)

- **GET** `/orders` - Obtener todos los pedidos
- **GET** `/orders/:id` - Obtener un pedido específico
- **POST** `/orders` - Crear un pedido nuevo
  ```json
  {
    "itemId": 1,
    "quantity": 2,
    "customerName": "Juan Pérez",
    "customerAddress": "Calle Principal 123",
    "customerPhone": "1234567890"
  }
  ```

## 🗄️ Estructura de la Base de Datos

### Tabla: items
- `id` - INTEGER (PK, AUTO_INCREMENT)
- `name` - VARCHAR
- `description` - TEXT
- `price` - DECIMAL(10,2)
- `stock` - INTEGER
- `createdAt` - TIMESTAMP

### Tabla: orders
- `id` - INTEGER (PK, AUTO_INCREMENT)
- `itemId` - INTEGER (FK → items)
- `quantity` - INTEGER
- `customerName` - VARCHAR
- `customerAddress` - VARCHAR
- `customerPhone` - VARCHAR
- `createdAt` - TIMESTAMP

## 🔒 CORS

El backend tiene CORS habilitado para permitir peticiones desde cualquier origen (configurado para desarrollo).

## 📝 Notas

- El backend usa **Neon Database** (PostgreSQL en la nube)
- El backend usa `synchronize: true` en TypeORM, lo que crea automáticamente las tablas. **Solo para desarrollo**.
- Para producción, se recomienda usar migraciones de TypeORM.
- Las validaciones se realizan usando `class-validator` y `class-transformer`.
- SSL está configurado automáticamente para Neon

## 🐛 Troubleshooting

**Error de conexión a la base de datos:**
- Verificar que la URL de Neon Database sea correcta en `.env`
- Verificar conexión a internet
- Revisar que la base de datos Neon esté activa

**Puerto 3000 en uso:**
- Cambiar el puerto en el archivo `.env`
