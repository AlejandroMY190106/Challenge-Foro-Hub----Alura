# Foro Hub - Challenge Alura Latam

API REST para un foro de discusión desarrollada como parte del challenge **Foro Hub** de la formación **Oracle Next Education (ONE)** de Alura Latam.

---

## Tabla de Contenidos

- [Descripción](#descripción)
- [Tecnologías](#tecnologías)
- [Características](#características)
- [Requisitos previos](#requisitos-previos)
- [Configuración e instalación](#configuración-e-instalación)
- [Endpoints de la API](#endpoints-de-la-api)
- [Autenticación](#autenticación)
- [Documentación Swagger](#documentación-swagger)
- [Variables de entorno](#variables-de-entorno)
- [Estructura del proyecto](#estructura-del-proyecto)

---

## Descripción

Foro Hub es una API REST que replica el funcionamiento de un foro de discusión a nivel de back-end. Permite a los usuarios autenticados crear, listar, consultar, actualizar y eliminar tópicos (threads de discusión), con protección JWT en todos los endpoints excepto el de login.

---

## Tecnologías

| Tecnología                  | Versión                   |
| --------------------------- | ------------------------- |
| Java                        | 17                        |
| Spring Boot                 | 3.3.0                     |
| Spring Security             | 6.x                       |
| Spring Data JPA             | 3.x                       |
| MySQL                       | 8.x                       |
| Flyway                      | (incluido en Spring Boot) |
| JWT (auth0 java-jwt)        | 4.4.0                     |
| SpringDoc OpenAPI (Swagger) | 2.5.0                     |
| Lombok                      | -                         |
| Maven                       | 3.x                       |

---

## Características

- Autenticación de usuarios con JWT (JSON Web Token)
- CRUD completo de tópicos
- Validación de datos con Jakarta Bean Validation
- Detección de tópicos duplicados (mismo título + mismo mensaje)
- Gestión de estados de tópico: `ABIERTO`, `CERRADO`, `NO_RESPONDIDO`
- Manejo global de errores con respuestas estandarizadas
- Migraciones de base de datos con Flyway
- Documentación interactiva con Swagger UI
- API stateless (sin sesiones HTTP)

---

## Requisitos previos

- Java 17 o superior
- Maven 3.6 o superior (o usar el Maven Wrapper incluido)
- MySQL 8.x corriendo localmente
- Un cliente REST como [Insomnia](https://insomnia.rest/) o [Postman](https://www.postman.com/) (opcional)

---

## Configuración e instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/tu-usuario/foro-hub.git
cd foro-hub
```

### 2. Crear la base de datos en MySQL

```sql
CREATE DATABASE foro_hub;
```

> Flyway se encargará de crear las tablas automáticamente al iniciar la aplicación.

### 3. Insertar un usuario de prueba

Antes de usar la API es necesario insertar al menos un usuario con la contraseña encriptada en BCrypt:

```sql
-- Contraseña de ejemplo: "123456"
INSERT INTO usuarios (login, clave)
VALUES ('admin@forhub.com', '$2a$10$Y1yEWJ9eCTMCz3H.E1bBgupuM3O26xjKHzHJH0FAiQ4Z5tkFh.r36');
```

> Para generar un hash BCrypt personalizado, podés usar herramientas online como [bcrypt-generator.com](https://bcrypt-generator.com/).

### 4. Configurar las variables de entorno (opcional)

```bash
export JWT_SECRET=mi_secreto_seguro
```

Si no se define la variable, el sistema usará el valor por defecto `123456`. **No usar el valor por defecto en producción.**

### 5. Ejecutar la aplicación

```bash
# Linux / macOS
./mvnw spring-boot:run

# Windows
mvnw.cmd spring-boot:run
```

La API estará disponible en: `http://localhost:8080`

---

## Endpoints de la API

Todos los endpoints excepto `POST /login` requieren el token JWT en el header `Authorization: Bearer <token>`.

### Autenticación

| Método | Endpoint | Descripción                      |
| ------ | -------- | -------------------------------- |
| `POST` | `/login` | Autenticar usuario y obtener JWT |

**Body de login:**

```json
{
  "login": "admin@forhub.com",
  "clave": "123456"
}
```

**Respuesta exitosa:**

```json
{
  "jwTtoken": "<jwt-token>"
}
```

---

### Tópicos

| Método   | Endpoint        | Auth      | Descripción                    |
| -------- | --------------- | --------- | ------------------------------ |
| `POST`   | `/topicos`      | Requerido | Crear un nuevo tópico          |
| `GET`    | `/topicos`      | Requerido | Listar todos los tópicos       |
| `GET`    | `/topicos/{id}` | Requerido | Ver detalle de un tópico       |
| `PUT`    | `/topicos/{id}` | Requerido | Actualizar un tópico existente |
| `DELETE` | `/topicos/{id}` | Requerido | Eliminar un tópico             |

**Body para crear/actualizar tópico:**

```json
{
  "titulo": "Título del tópico",
  "mensaje": "Contenido del mensaje",
  "autor": "Nombre del autor",
  "curso": "Nombre del curso"
}
```

**Respuesta de tópico:**

```json
{
  "id": 1,
  "titulo": "Título del tópico",
  "mensaje": "Contenido del mensaje",
  "fechaCreacion": "2025-01-01T10:00:00",
  "status": "NO_RESPONDIDO",
  "autor": "Nombre del autor",
  "curso": "Nombre del curso"
}
```

---

## Autenticación

La API usa autenticación **stateless** con JWT:

1. Realizá un `POST /login` con tus credenciales.
2. Copiá el token recibido en la respuesta.
3. Incluilo en todos los requests siguientes como header:
   ```
   Authorization: Bearer <tu-token>
   ```

Los tokens tienen una validez de **2 horas** desde su emisión.

---

## Documentación Swagger

Una vez que la aplicación esté corriendo, podés acceder a la documentación interactiva en:

```
http://localhost:8080/swagger-ui.html
```

---

## Variables de entorno

| Variable                     | Descripción                              | Valor por defecto                 |
| ---------------------------- | ---------------------------------------- | --------------------------------- |
| `JWT_SECRET`                 | Clave secreta para firmar los tokens JWT | `123456`                          |
| `spring.datasource.url`      | URL de conexión a MySQL                  | `jdbc:mysql://localhost/foro_hub` |
| `spring.datasource.username` | Usuario de MySQL                         | `root`                            |
| `spring.datasource.password` | Contraseña de MySQL                      | `1234`                            |

> Para producción, configurar estas variables mediante variables de entorno del sistema o un archivo `.env`, **nunca hardcodeadas en el código**.

---

## Estructura del proyecto

```
src/
├── main/
│   ├── java/challenge/alura/foro/
│   │   ├── ForoApplication.java
│   │   ├── controller/
│   │   │   ├── AutenticacionController.java
│   │   │   └── TopicoController.java
│   │   ├── domain/
│   │   │   ├── topico/
│   │   │   │   ├── Topico.java
│   │   │   │   ├── TopicoRepository.java
│   │   │   │   ├── StatusTopico.java
│   │   │   │   ├── DatosRegistroTopico.java
│   │   │   │   ├── DatosActualizarTopico.java
│   │   │   │   ├── DatosListadoTopico.java
│   │   │   │   └── DatosRespuestaTopico.java
│   │   │   └── usuarios/
│   │   │       ├── Usuario.java
│   │   │       ├── UsuarioRepository.java
│   │   │       └── DatosAutenticacionUsuario.java
│   │   └── infra/
│   │       ├── errores/
│   │       │   └── TratadorDeErrores.java
│   │       └── security/
│   │           ├── SecurityConfigurations.java
│   │           ├── SecurityFilter.java
│   │           ├── AutenticacionService.java
│   │           ├── TokenService.java
│   │           └── DatosJWTToken.java
│   └── resources/
│       ├── application.yaml
│       └── db/migration/
│           ├── V1__create-table-topicos.sql
│           └── V2__create-table-usuarios.sql
└── test/
    └── java/challenge/alura/foro/
        └── ForoApplicationTests.java
```

---

## Licencia

Este proyecto fue desarrollado con fines educativos como parte del programa **Oracle Next Education (ONE)** de Alura Latam.
