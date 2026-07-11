# LearnSphere 🎓

**LearnSphere** is an E-Learning Web Application developed using Java Spring Boot. The platform allows students to explore courses, manage learning content, and provides a structured learning experience through a modern web interface.

## 🚀 Features

* 👤 User Registration & Login
* 🔐 Authentication and Secure Access
* 📚 Course Management
* 🎥 Online Learning Content
* 📝 Student Dashboard
* 👨‍💼 Admin Management Features
* 🗄️ Database Integration
* 📱 Responsive User Interface

## 🛠️ Technologies Used

### Backend

* Java
* Spring Boot
* Spring MVC
* Hibernate ORM
* Spring Data JPA
* REST API

### Frontend

* JSP
* HTML5
* CSS3
* JavaScript
* Bootstrap

### Database

* PostgreSQL

### Tools

* Eclipse / IntelliJ IDEA
* Maven
* Git & GitHub

## 📂 Project Structure

```
LearnSphere
│
├── src/main/java
│   └── com.learnsphere
│       ├── controller
│       ├── service
│       ├── repository
│       ├── entity
│       └── configuration
│
├── src/main/resources
│   ├── application.properties
│   ├── static
│   └── templates
│
├── pom.xml
└── README.md
```

## ⚙️ Installation & Setup

### 1. Clone Repository

```bash
git clone https://github.com/sanket2407kadam/LearnSphere.git
```

### 2. Open Project

Open the project in:

* Eclipse IDE
* IntelliJ IDEA

### 3. Configure Database

Create a PostgreSQL database:

```
learnsphere_db
```

Update database details in:

```
application.properties
```

Example:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/learnsphere_db
spring.datasource.username=your_username
spring.datasource.password=your_password
```

### 4. Run Application

Using Maven:

```bash
mvn spring-boot:run
```

or run the main Spring Boot application class.

Application will start on:

```
http://localhost:8080
```

## 📸 Screenshots

Add your project screenshots here:

```
screenshots/
│
├── home.png
├── login.png
├── dashboard.png
└── course.png
```

Example:

![Home Page](screenshots/home.png)

## 🔮 Future Enhancements

* Payment Gateway Integration
* Video Streaming Module
* Certificate Generation
* AI-Based Course Recommendation
* Mobile Application Support

## 👨‍💻 Author

**Sanket Kadam**

GitHub:
https://github.com/sanket2407kadam

## ⭐ Support

If you like this project, consider giving it a ⭐ on GitHub.
