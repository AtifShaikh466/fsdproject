# Student Management System

A simple web application to add, view, edit, and delete student records.

## Features

- Add a student with name, email, and course
- View the student list
- Edit student details
- Delete a student record

## Technologies

- Java 21
- Spring Boot and Spring MVC
- Java Servlet
- JSP
- Spring Data JPA
- MySQL
- Maven

## Requirements

- JDK 21
- MySQL Server
- IntelliJ IDEA

## Database setup

Create the database in MySQL:

```sql
CREATE DATABASE student_db;
```

Then open `src/main/resources/application.properties` and set your local MySQL username and password.

Do not upload your real database password to GitHub.

## Run the project

1. Open the project in IntelliJ IDEA.
2. Wait for Maven to download the dependencies.
3. Make sure MySQL is running and `student_db` exists.
4. Run `StudentManagementApplication.java`.
5. Open [http://localhost:8080](http://localhost:8080) in a browser.

The application opens the student list. Use **Add a student** to create a record.

## Project structure

```text
src/main/java/org/example       Java classes
src/main/resources               Application configuration
src/main/webapp/WEB-INF/jsp      JSP pages
pom.xml                          Maven dependencies
```
