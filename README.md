# Student Management System

A fuller Java web application using **Maven, Java Servlets, JSP, JSTL, JDBC and MySQL**.

## Features
- List all students
- Add a student
- Edit student details
- Delete a student
- Basic server-side input validation
- Prepared SQL statements
- Responsive HTML/CSS interface

## Project structure

```text
StudentManagementSystem/
├── pom.xml
├── database/
│   └── student_db.sql
└── src/main/
    ├── java/com/example/
    │   ├── controller/StudentServlet.java
    │   ├── dao/StudentDAO.java
    │   ├── model/Student.java
    │   └── util/DBUtil.java
    └── webapp/
        ├── index.jsp
        ├── assets/style.css
        └── WEB-INF/views/
            ├── student-list.jsp
            └── student-form.jsp
```

## Requirements
- JDK 8 or later
- Apache Maven
- MySQL 8
- Apache Tomcat 9

## Setup

1. Create the database and table by running `database/student_db.sql` in MySQL Workbench or the MySQL command line.
2. Open `src/main/java/com/example/util/DBUtil.java`.
3. Set `USER` and `PASSWORD` to your local MySQL credentials. The sample password is `change_me`; replace it before running.
4. Build from the project directory:

   ```bash
   mvn clean package
   ```

5. Copy `target/StudentManagementSystem.war` into Tomcat 9's `webapps` folder.
6. Start Tomcat and open:

   `http://localhost:8080/StudentManagementSystem/`

## Notes
- This project uses `javax.servlet` and is configured for **Tomcat 9**. Tomcat 10+ uses `jakarta.servlet` and requires dependency/import changes.
- Do not use a real production database password in source code. For a deployed application, move credentials into environment variables or a protected configuration file.
- Email addresses are unique in the sample database. MySQL will reject duplicate email addresses.
