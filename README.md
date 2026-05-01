Este proyecto consta en una aplicación web para una supuesta cadena de tiendas de videojuegos llamada La Madriguera.

Para su puesta en marcha se deberá, previamente, hacer uso del back-up de la base de datos ofrecida dentro de la carpeta
src, o bien usar el archivo Madriguera (donde se encuentra también la creación de la BBDD pero sin los datos de prueba 
introducidos) y a su vez se deberá tener la aplicación Apache Tomcat instalada y lanzada en la consola del sistema.
Con otra consola se usarán los comando de mvn tomcat comentados en el archivo pom.xml para desplegar o redesplegar la 
aplicación web en la URL localhost:8080/madriguera.

En la estructura del proyecto encontramos dentro de la carpeta main las carpetas java o webapp, donde ubicaremos el grueso
del proyecto.

Dentro de la carpeta java encontraremos los archivos dao como "interface" de Java y los Mappers al igual que
el archivo que conecta con la Base de Datos en el proyecto. También encontraremos la carpeta model, con los modelos de 
las entidades usadas en el proyecto. Y por último tendremos la carpeta servlet, donde tendremos como se llevan a cabo
las acciones que se pueden ir haciendo en la aplicación web.

Dentro de la carpeta webapp encontraremos todos los archivos .jsp que se pueden visitar en la aplicación web, junto con 
3 carpetas, la includes con el footer.jsp y header.jsp para evitar repetición de código, la META-INF con el context.xml,
y la WEB-INF con el web.xml.

Sin olvidarnos del pom.xml (ya comentado antes) en la carpeta src, donde encontraremos todas las dependencies,
configuraciones o plugins usados en el proyecto.