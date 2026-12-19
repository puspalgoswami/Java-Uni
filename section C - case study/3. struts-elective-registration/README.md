# College Elective Registration — Struts 1 MVC

A small educational Struts 1 project demonstrating JSP (View), ActionServlet (Controller),
ActionForm + validation, an Action class, DAO/Model, and MySQL persistence.

## Stack
- Java 8
- Apache Struts 1.3.10 (legacy framework, used here to match the syllabus concepts)
- Servlet API 4 / Tomcat 9
- MySQL 8
- Maven

## Database
Run `database/schema.sql` in MySQL. The app expects:
- database: `college_db`
- user: `root`
- password: `root` (change these in `src/main/java/com/college/registration/dao/DBUtil.java`)

## Build and deploy
1. Install JDK 8 and Maven.
2. Run `mvn clean package`.
3. Copy `target/elective-registration.war` to Tomcat 9's `webapps` directory.
4. Start Tomcat and open `http://localhost:8080/elective-registration/`.
5. Submit valid details. Try blank values and malformed email addresses to see validation.

## Request flow
Browser -> `ActionServlet` -> `struts-config.xml` -> `RegistrationForm`
-> `validate()` -> `RegistrationAction` -> `RegistrationDAO` -> MySQL
-> success JSP (or back to form with errors).

Note: Struts 1 is end-of-life and should not be selected for a new production system.
This project is intentionally Struts 1 because the course question uses ActionServlet,
ActionForm and `struts-config.xml`.
