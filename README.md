# 🧠 Online Examination System

A full-stack web application designed to manage and conduct online exams for students, including admin panels for managing exams, questions, and results. Built using **Java Spring Boot**, **JSP**, **Hibernate JPA**, and **MySQL**.

---

## 🚀 Features

### 🔐 Authentication System
- Role-based login for **Admin** and **Student**
- Admin credentials are stored in `application.properties`
- Student credentials are stored in the database

### 🧑‍🏫 Admin Capabilities
- Admin dashboard access
- Add/edit/delete exams and questions
- Manage students, departments, and years
- View exam results and student performance

### 🧑‍🎓 Student Capabilities
- User dashboard showing upcoming and completed exams
- Take exams with a countdown timer (auto-submit on expiry)
- Get instant results when available
- Anti-cheating measures (tab switch detection possible)

---

## 🛠️ Technology Stack

- **Java 17**
- **Spring Boot 3**
- **Spring MVC**
- **JSP + JSTL**
- **Hibernate / JPA**
- **MySQL / MariaDB**
- **Maven**
- **Bootstrap + Custom CSS (Glassmorphism UI)**

---

## 📂 Project Structure

src
├── main/java/com/iet/onlineExaminationSystem
│ ├── controller # Controllers for Admin and User
│ ├── entity # JPA Entities (Student, Exam, Result, etc.)
│ ├── repository # Repository interfaces for DB access
│ ├── service # Business logic and authentication
│ └── config # Additional Web or Security config (optional)
├── main/webapp/WEB-INF/views
│ ├── auth # Login pages
│ ├── user # Student dashboard and exam pages
│ └── admin # Admin views and management pages
└── resources
├── application.properties
└── static/css

