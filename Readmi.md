# 🌐 The Servlet Kingdom

**The Servlet Kingdom** is a web application developed using **JSP and Servlets** to manage an *Employee Directory*. The goal of the application is to track employees and perform basic **CRUD** operations (Create, Read, Update, Delete) while applying the **MVC Design Pattern**.

---

## 🛠️ Tools & Technologies

* JSP
* Servlets
* MVC Design Pattern
* MySQL Workbench
* Bootstrap 4
* Eclipse IDE (Oxygen recommended)
* Apache Tomcat 9
* JDK 11

---

## ⚡ Installation & Setup

### 1. Create the Database



Open MySQL Workbench or any MySQL management tool, then run the following command to create the database:

```sql
CREATE DATABASE employeedirectory;
```

---

### 2. Create Tables & Insert Sample Data

Navigate to the `sql-scripts` folder inside the project directory and run the following SQL script:

```sql
USE employeedirectory;

CREATE TABLE tbl_employee(
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    dob VARCHAR(255) NOT NULL,
    department VARCHAR(255) NOT NULL
);

INSERT INTO tbl_employee(name, dob, department) VALUES
("Jhon", "12-12-1991", "Marketing"),
("Sara", "21-05-1992", "Testing"),
("Paul", "23-04-1988", "Development"),
("David", "18-03-1989", "Support");
```

> The default username is `root` and the password is empty (`""`).

---

### 3. Configure the Database Connection

Open the following file:

```
src/in/bushansirgur/util/DBConnectionUtil.java
```

Update the values to match your local configuration:

```java
private static final String URL = "jdbc:mysql://localhost:3306/employeedirectory";
private static final String USERNAME = "root";
private static final String PASSWORD = ""; // Leave empty if no password is set
```

---

### 4. Run the Project on Tomcat

1. Open Eclipse.
2. Add **Apache Tomcat 9** as a Server.
3. Right-click the project → **Run As → Run on Server**.
4. Open your browser and navigate to:

```
http://localhost:8080/the-servlet-kingdom/
```

> The Employee Directory interface will appear, allowing you to add, edit, delete, and view employee records.

---

## ⚙️ Notes

* Make sure you are using **JDK 11** and **Tomcat 9**.
* If you want to run the project on a different version of Tomcat or a higher JDK, you may need to adjust the project settings in Eclipse.
* This project follows the **MVC Design Pattern**, providing a clear separation between the Controller, Model, and View layers.