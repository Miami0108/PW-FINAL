## Instrucciones para agentes de codificación (proyecto CRUD JSP)

Resumen rápido
- Proyecto pequeño basado en páginas JSP/HTML/CSS (sin build tool visible). Las páginas viven en la raíz del proyecto y están pensadas para desplegarse en un contenedor Servlet (por ejemplo Apache Tomcat).

Arquitectura y por qué
- Frontend/servlet: páginas `.html` y `.jsp` implementan la UI y la lógica de acceso a datos directamente con scriptlets JSP. Ejemplos: `registroProducto.jsp`, `listaProducto.jsp`, `index.html`.
- Persistencia: JDBC directo desde JSP: revisa `registroProducto.jsp` y `listaProducto.jsp` — usan `Class.forName("com.mysql.cj.jdbc.Driver")` y `DriverManager.getConnection("jdbc:mysql://localhost:3306/prueba", "root", "n0m3l0")`.
- Por qué está así: proyecto de práctica/academia pequeño. No hay separación en capas ni uso de frameworks (no Spring, no Maven/Gradle visible). Trátalo como una app JSP monolítica que se despliega a Tomcat.

Puntos críticos que debe saber un agente
- No hay build system ni manifest (p. ej. `pom.xml`, `package.json`, `build.gradle`) en la raíz — el despliegue se hace copiando los archivos al directorio webapps del contenedor o importando el proyecto en un IDE (Eclipse/NetBeans).
- Base de datos: la app espera una base MySQL `prueba` con tabla `productos` (columnas usadas: `codigo`, `nombre`, `marca`, `precio`). Ejemplo de DDL mínimo:

  CREATE TABLE productos (
    codigo INT PRIMARY KEY,
    nombre VARCHAR(255),
    marca VARCHAR(255),
    precio DOUBLE
  );

- Credenciales y conexión: están hardcodeadas en `registroProducto.jsp` y `listaProducto.jsp`. Cambiar estas credenciales o extraer configuración a un archivo de propiedades es una tarea frecuente.

Convenciones y patrones del código
- Uso de scriptlets JSP (Java dentro de `<% ... %>`). Evita reescribir todo a la vez; los cambios incrementales que extraigan acceso a datos a clases Java/servlets es la migración recomendada.
- Acceso a BD con `PreparedStatement` en `registroProducto.jsp` — se usan parámetros (`st.setInt(1, cod)` ...). Buen uso de prepared statements para INSERT.
- Bug identificable: en `listaProducto.jsp` la última columna imprime `codigo` dos veces en vez de `precio` (línea con `<td><%=rs.getString("codigo")%></td>` donde debería ser precio). Señálalo como candidate fix.

Workflows de desarrollo (discoverable)
- Ejecutar localmente: desplegar en Tomcat (por ejemplo, copiar la carpeta del proyecto dentro de `$CATALINA_HOME/webapps/<nombre>` y arrancar Tomcat). `index.html` es el punto de entrada; `index.jsp` contiene la página por defecto de Tomcat (ver contenido actual).
- Base de datos: levantar MySQL en localhost y crear la DB `prueba` + tabla `productos`. Actualizar credenciales en los JSP antes de pruebas.
- Debug rápido: usar logs del contenedor (Tomcat `logs/catalina.out`) y las herramientas de desarrollador del navegador. Para errores SQL/Connection, revisar stacktrace en la consola de Tomcat.

Ejemplos concretos a usar en sugerencias de cambio
- Para mejorar configuración: mover la URL de conexión y credenciales desde `registroProducto.jsp` a `WEB-INF/config.properties` y leerlo desde un pequeño helper Java.
- Para arreglar lista: en `listaProducto.jsp` cambiar el cuarto `<td>` por `<td><%=rs.getString("precio")%></td>`.
- Para seguridad: eliminar credenciales en claro del repositorio; si no es posible ahora, avisar al mantenedor y documentar dónde están.

Qué evitar en las PRs generadas por el agente
- No reescribir todo el proyecto en otro framework sin coordinación (es un repo de práctica). Prefiere cambios incrementales y pruebas manuales.

Archivos clave (referencia rápida)
- `index.html` — navegación principal y `iframe` que carga `presentacion.html`.
- `registroProducto.jsp` — lógica INSERT + credenciales MySQL hardcodeadas.
- `listaProducto.jsp` — SELECT de `productos` (corregir el output del precio).
- `eliminarProducto.jsp`, `modificarProducto.jsp` — revisar para patrones similares de acceso a BD.

Preguntas para el mantenedor (si el agente necesita más contexto)
1. ¿Desean mantener los credentiales en los JSP o quieren extraerlos a configuración segura? 
2. ¿Se permite refactorizar acceso a datos hacia servlets/clases Java o prefieren mantener scriptlets?

Si algún punto no está claro, dime qué fragmento quieres que extraiga o cuál file prefieres que modifique primero.
