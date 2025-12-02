CookBook Eclipse Dynamic Web Project (non-Maven)

- Built for Tomcat 10.1 / Java 21 using Jakarta servlet API (annotations).
- Import into Eclipse as: File > Import > Existing Projects into Workspace OR
  File > New > Dynamic Web Project and point to this folder contents.
- JDBC driver (mysql-connector-java) must be added to Server runtime classpath or project's WEB-INF/lib.
- Database schema SQL is in schema.sql. Update resources/db.properties with DB credentials.

How to run:
1) Create database using schema.sql (MySQL).
2) Ensure connector JAR is available to Tomcat (lib folder) or project's WEB-INF/lib.
3) Deploy to Tomcat 10.1.x and open context root.
