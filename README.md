JobPortal - Java Servlet web application

Overview

This is a simple Job Portal web application built with Java Servlets and JSPs. The project connects to a MySQL database named `jobportal` and provides functionality for users and companies to register, login, post jobs, apply with resumes, and for companies to shortlist candidates.

Quick setup

1. Install MySQL (or use an existing server).
2. Create the database and tables by running the SQL file included: `sql/schema.sql`.
   - Example (Windows cmd):
     mysql -u root -p < "C:\\Users\\Lenovo\\eclipse-workspace\\JobPortal\\sql\\schema.sql"

3. Configure database credentials:
   - File: `src/main/java/com/db/DBConnect.java`
   - By default it uses:
     jdbc:mysql://localhost:3306/jobportal
     user: root
     pass: root
   - Change the URL, username, and password if your MySQL setup differs.

4. Deploy to a servlet container (Tomcat recommended):
   - Build the project into a WAR using your IDE (Eclipse) or Maven/Ant if configured.
   - Copy the WAR to Tomcat's webapps directory or use the Eclipse Tomcat integration.

5. Resumes
   - Uploaded resumes are saved to the webapp folder under `/resumes`. Ensure the running server user has write permission.

6. Useful URLs (when deployed at root context):
   - Register (user): /register.jsp or form action `/register`
   - Login (user): /login.jsp or form action `/login`
   - Company register: /company/company_register.jsp -> action `/companyRegister`
   - Company login: /company/company_login.jsp -> action `/companyLogin`

Notes and troubleshooting

- Make sure MySQL connector/J (mysql-connector-java) is available on the webapp classpath (put the JAR in `WEB-INF/lib` if not using Maven).
- If you see driver class not found errors, add the connector JAR to Tomcat's lib or the webapp's `WEB-INF/lib`.
- If uploads fail, check folder permissions where resumes are written (getServletContext().getRealPath("/resumes")). Consider changing to an absolute path for production.

What I can do next

- Generate a WAR or add a Maven/Gradle build file if you want to build from command line.
- Update `DBConnect` to read credentials from a config file or environment variables rather than hardcoding.
- Create a simple SQL seed file for sample users, companies, and jobs.
- Run quick static checks on servlets and point out potential security issues (e.g., storing plaintext passwords).

Tell me which of the above you'd like me to do next.