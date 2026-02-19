# Mini LMS - Project Presentation

## 🚀 Project Overview
**Mini LMS** is a lightweight, backend-driven Learning Management System designed to facilitate interaction between Instructors and Students. It provides a robust API for course creation, assignment management, and student submissions.

---

## 🛠️ Technology Stack

### Backend
*   **Language**: Python 3
*   **Framework**: Django 6.0 + Django REST Framework (DRF)
*   **Authentication**: JWT (JSON Web Tokens) via `djangorestframework-simplejwt`
*   **CORS**: `django-cors-headers` for handling cross-origin requests

### Database
*   **Engine**: SQLite (Lightweight, file-based, pre-configured with Django)
*   **ORM**: Django ORM for distinct data modeling and queries

### Frontend
*   **Structure**: Semantic HTML5
*   **Styling**: Custom CSS (Responsive & Minimalist)
*   **Logic**: Vanilla JavaScript (ES6+) using `fetch` API for backend communication

### Tools & Testing
*   **API Testing**: cURL, Shell Scripts (`verify_backend.sh`)
*   **Version Control**: Git

---

## ✨ Core Features

### 1. 🔐 Role-Based Access Control (RBAC)
*   **Instructors**: Can create courses, post assignments, and view all student submissions.
*   **Students**: Can browse courses, enroll (view details), and submit work for assignments.
*   **Admins**: Full system control via Django Admin panel.

### 2. 📚 Course Management
*   Instructors can easily create and manage courses with titles and descriptions.
*   Nested structure: `Courses` -> `Assignments` -> `Submissions`.

### 3. 📝 Assignment System
*   **Creation**: Instructors set titles, descriptions, and due dates.
*   **Submission**: Students submit text or file-based work directly to specific assignments.
*   **Review**: Instructors can retrieve all submissions for a specific assignment.

### 4. 🛡️ Security & Scalability
*   **Stateless Auth**: JWT ensures secure, stateless authentication suitable for single-page apps (SPAs) and mobile clients.
*   **RESTful API**: Follows standard HTTP methods (GET, POST) and status codes (200, 201, 400, 401, 403, 404).

---

## 🏗️ Architecture

The project follows a **Decoupled Architecture**:
*   **Backend**: Acts as an API Provider. It exposes data endpoints and handles business logic, validation, and persistence.
*   **Frontend**: Acts as a Consumer. It is a standalone client that fetches data from the backend and renders it to the user.

This separation allows for easy future expansion (e.g., replacing the HTML/JS frontend with React, Vue, or a Mobile App) without touching the backend logic.

---

## 🔮 Future Improvements
*   **Database**: Migrate to PostgreSQL for production environments.
*   **Frontend Framework**: Rebuild frontend using React or Next.js for a more dynamic UX.
*   **Containerization**: Dockerize the application for consistent deployment.
*   **CI/CD**: specific automated testing pipelines.
