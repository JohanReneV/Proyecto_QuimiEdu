# QuimiEdu

QuimiEdu es una aplicación web educativa para el aprendizaje de química. Incluye autenticación por roles, módulos teóricos, simulaciones básicas, evaluaciones con preguntas aleatorias, retroalimentación, progreso del estudiante, reportes docentes y administración de usuarios/preguntas.

## Tecnologías

- Java 8 o superior
- Servlets + JSP
- JDBC
- MySQL
- Maven WAR
- Bootstrap 5
- Arquitectura MVC

## Estructura del proyecto

```text
QuimiEdu/
+-- pom.xml
+-- database/
|   +-- quimiedu.sql
+-- src/main/java/com/quimiedu/
|   +-- config/        Conexión JDBC
|   +-- controller/    Servlets
|   +-- dao/           Acceso a datos
|   +-- filter/        Control de sesión y roles
|   +-- model/         Entidades del sistema
+-- src/main/webapp/
    +-- assets/        CSS y JavaScript
    +-- index.jsp
    +-- WEB-INF/views/ JSP por rol
```

## Base de datos

1. Abre MySQL Workbench, phpMyAdmin o consola MySQL.
2. Ejecuta el archivo:

```sql
database/quimiedu.sql
```

El script crea la base de datos `quimiedu`, las tablas solicitadas y datos iniciales.

Usuarios demo:

| Rol | Usuario | Contraseña |
| --- | --- | --- |
| Estudiante | estudiante | 1234 |
| Docente | docente | 1234 |
| Administrador | admin | 1234 |

## Conexión JDBC a MySQL

La conexión está en:

```text
src/main/java/com/quimiedu/config/DBConnection.java
```

Ejemplo usado por el proyecto:

```java
String url = "jdbc:mysql://localhost:3306/quimiedu?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
String user = "root";
String password = "";
Connection cn = DriverManager.getConnection(url, user, password);
```

Si tu MySQL tiene contraseña, cambia `PASSWORD` en `DBConnection.java`.

## Importar en Apache NetBeans

1. Abre Apache NetBeans.
2. Ve a `File > Open Project`.
3. Selecciona la carpeta `QuimiEdu`.
4. NetBeans detectará el proyecto Maven.
5. Espera a que descargue las dependencias.
6. Configura un servidor compatible, por ejemplo Apache Tomcat 9.

## Ejecutar

1. Asegúrate de que MySQL esté activo.
2. Ejecuta `database/quimiedu.sql`.
3. En NetBeans, clic derecho sobre el proyecto `QuimiEdu`.
4. Selecciona `Run`.
5. Abre:

```text
http://localhost:8080/QuimiEdu
```

## Funcionalidades implementadas

- Login con usuario y contraseña.
- Filtro de autenticación y autorización por rol.
- Dashboard por estudiante, docente y administrador.
- Estudiante:
  - Ver módulos.
  - Leer contenido teórico.
  - Usar simulación básica por módulo.
  - Presentar evaluación aleatoria.
  - Ver retroalimentación y progreso.
- Docente:
  - Consultar resultados.
  - Ver promedio, mínimo, máximo, porcentaje de aprendizaje y porcentaje de aprobación.
- Administrador:
  - CRUD de usuarios.
  - CRUD de preguntas y respuestas.
- Tablas MySQL:
  - `usuarios`
  - `roles`
  - `modulos`
  - `preguntas`
  - `respuestas`
  - `evaluaciones`
  - `resultados`

## Nota académica

Las contraseñas se guardan en texto plano para mantener el proyecto simple y fácil de revisar en contexto académico. En producción se debe usar hashing seguro, por ejemplo BCrypt.
