# Doctor Management System

A JSP-based CRUD application for managing doctor records with search, update, validation, and MySQL integration.

## Features
- Create, Read, Update, Delete doctor records
- Search by name, specialization, phone, or email
- Client-side and server-side validation
- Responsive UI with header, footer, and clean visual design
- MySQL database support

## Setup
1. Install MySQL and create a database.
2. Execute `db.sql` in MySQL to create the `doctor_db` database and `doctors` table.
3. Update database credentials in `src/main/java/com/vnrvjiet/doctor/DoctorDAO.java` if necessary.
4. Add the `logo.png` file to `src/main/webapp/assets/images/`.
5. Build and deploy the WAR to Tomcat or another Java EE container.

## Database Script
Run:

```sql
CREATE DATABASE doctor_db;
USE doctor_db;
CREATE TABLE doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    specialization VARCHAR(120) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(120) NOT NULL,
    working_hours VARCHAR(100) NOT NULL
);
```

## Maven Commands
- `mvn clean package` to build the WAR
- Copy `target/doctor-management.war` to Tomcat `webapps`

## Notes
- The app uses `DoctorServlet` as its controller.
- Change `DB_USER` and `DB_PASSWORD` in `DoctorDAO.java` to match your MySQL configuration.
- Replace the placeholder logo image in `assets/images/logo.png` with your attached VNRVJIET logo.
