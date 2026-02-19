# Mini LMS API Contract

**Base URL**: `http://127.0.0.1:8000/api`
**Authentication**: JWT (JSON Web Token). Include `Authorization: Bearer <access_token>` header in requests.

## 1. Authentication

### Register
*   **URL**: `/accounts/register/`
*   **Method**: `POST`
*   **Auth Required**: No
*   **Body**:
    ```json
    {
      "username": "string",
      "email": "string",
      "password": "string",
      "role": "instructor" // or "student"
    }
    ```
*   **Response**: `201 Created`
    ```json
    {
      "id": 1,
      "username": "string",
      "email": "string",
      "role": "instructor"
    }
    ```

### Login
*   **URL**: `/token/`
*   **Method**: `POST`
*   **Auth Required**: No
*   **Body**:
    ```json
    {
      "username": "string",
      "password": "string"
    }
    ```
*   **Response**: `200 OK`
    ```json
    {
      "refresh": "string",
      "access": "string"
    }
    ```

### Refresh Token
*   **URL**: `/token/refresh/`
*   **Method**: `POST`
*   **Body**:
    ```json
    {
      "refresh": "string"
    }
    ```
*   **Response**: `200 OK`
    ```json
    {
      "access": "string"
    }
    ```

---

## 2. Courses

### List Courses
*   **URL**: `/courses/`
*   **Method**: `GET`
*   **Auth Required**: Yes
*   **Response**: `200 OK`
    ```json
    [
      {
        "id": 1,
        "title": "Course Title",
        "description": "Course Description",
        "instructor": "instructor_username",
        "created_at": "timestamp"
      }
    ]
    ```

### Create Course (Instructor Only)
*   **URL**: `/courses/`
*   **Method**: `POST`
*   **Auth Required**: Yes (Instructor)
*   **Body**:
    ```json
    {
      "title": "string",
      "description": "string"
    }
    ```
*   **Response**: `201 Created`

### Get Course Details
*   **URL**: `/courses/<id>/`
*   **Method**: `GET`
*   **Auth Required**: Yes
*   **Response**: `200 OK`
    ```json
    {
      "id": 1,
      "title": "Course Title",
      "description": "Course Description",
      "instructor": "instructor_username",
      "lessons": [],
      "assignments": []
    }
    ```

---

## 3. Assignments

### List Course Assignments
*   **URL**: `/courses/<course_id>/assignments/`
*   **Method**: `GET`
*   **Auth Required**: Yes
*   **Response**: `200 OK`
    ```json
    [
      {
        "id": 1,
        "title": "Assignment Title",
        "description": "Details",
        "due_date": "YYYY-MM-DDThh:mm:ssZ",
        "course": 1
      }
    ]
    ```

### Create Assignment (Instructor Only)
*   **URL**: `/courses/<course_id>/assignments/`
*   **Method**: `POST`
*   **Auth Required**: Yes (Instructor)
*   **Body**:
    ```json
    {
      "title": "string",
      "description": "string",
      "due_date": "YYYY-MM-DDThh:mm:ssZ"
    }
    ```
*   **Response**: `201 Created`

### Get Assignment Details
*   **URL**: `/courses/<course_id>/assignments/<assignment_id>/`
*   **Method**: `GET`
*   **Auth Required**: Yes
*   **Response**: `200 OK`

---

## 4. Submissions

### Submit Assignment (Student Only)
*   **URL**: `/courses/<course_id>/assignments/<assignment_id>/submissions/`
*   **Method**: `POST`
*   **Auth Required**: Yes (Student)
*   **Body**:
    ```json
    {
      "content": "My submission text",
      "file": null // (Optional) File upload
    }
    ```
*   **Response**: `201 Created`

### List Submissions (Instructor Only)
*   **URL**: `/courses/<course_id>/assignments/<assignment_id>/submissions/`
*   **Method**: `GET`
*   **Auth Required**: Yes (Instructor)
*   **Response**: `200 OK`
    ```json
    [
      {
        "id": 1,
        "student": 2, // Student User ID
        "content": "My submission text",
        "file": null,
        "submitted_at": "timestamp",
        "grade": null
      }
    ]
    ```

### Get Submission Details
*   **URL**: `/courses/<course_id>/assignments/<assignment_id>/submissions/<submission_id>/`
*   **Method**: `GET`
*   **Auth Required**: Yes
*   **Response**: `200 OK`

---

## Error Codes
*   `400 Bad Request`: Validation error (check response body for details).
*   `401 Unauthorized`: Missing or invalid token.
*   `403 Forbidden`: User does not have permission (e.g., Student trying to create course).
*   `404 Not Found`: Resource does not exist.
