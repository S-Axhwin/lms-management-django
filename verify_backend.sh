#!/bin/bash

# Base URL
BASE_URL="http://127.0.0.1:8000/api"

echo "1. Register Instructor..."
curl -X POST $BASE_URL/accounts/register/ \
     -H "Content-Type: application/json" \
     -d '{"username": "instructor1", "email": "inst1@example.com", "password": "password123", "role": "instructor"}'
echo -e "\n"

echo "2. Login Instructor..."
TOKEN_RESPONSE=$(curl -s -X POST $BASE_URL/token/ \
     -H "Content-Type: application/json" \
     -d '{"username": "instructor1", "password": "password123"}')
ACCESS_TOKEN=$(echo $TOKEN_RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['access'])")
echo "Token obtained."
echo -e "\n"

echo "3. Create Course..."
COURSE_RESPONSE=$(curl -s -X POST $BASE_URL/courses/ \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer $ACCESS_TOKEN" \
     -d '{"title": "Intro to Django", "description": "Learn Django from scratch."}')
echo $COURSE_RESPONSE
COURSE_ID=$(echo $COURSE_RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['id'])")
echo "Course ID: $COURSE_ID"
echo -e "\n"

echo "4. List Courses..."
curl -X GET $BASE_URL/courses/ \
     -H "Authorization: Bearer $ACCESS_TOKEN"
echo -e "\n"

echo "5. Register Student..."
curl -X POST $BASE_URL/accounts/register/ \
     -H "Content-Type: application/json" \
     -d '{"username": "student1", "email": "student1@example.com", "password": "password123", "role": "student"}'
echo -e "\n"

echo "6. Get Course Details..."
curl -X GET $BASE_URL/courses/$COURSE_ID/ \
     -H "Authorization: Bearer $ACCESS_TOKEN"
echo -e "\n"

echo "7. Create Assignment for Course $COURSE_ID..."
ASSIGNMENT_RESPONSE=$(curl -s -X POST $BASE_URL/courses/$COURSE_ID/assignments/ \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer $ACCESS_TOKEN" \
     -d '{"title": "First Assignment", "description": "Complete the tutorial.", "due_date": "2025-12-31T23:59:59Z"}')
echo $ASSIGNMENT_RESPONSE
ASSIGNMENT_ID=$(echo $ASSIGNMENT_RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['id'])")
echo "Assignment ID: $ASSIGNMENT_ID"
echo -e "\n"

echo "8. Get Assignments for Course $COURSE_ID..."
ASSIGNMENTS_LIST=$(curl -s -X GET "$BASE_URL/courses/$COURSE_ID/assignments/" \
     -H "Authorization: Bearer $ACCESS_TOKEN")
echo " Assignments List: $ASSIGNMENTS_LIST"
# Extract the first assignment ID from the list
ASSIGNMENT_ID=$(echo "$ASSIGNMENTS_LIST" | python3 -c "import sys, json; print(json.load(sys.stdin)[0]['id'])" 2>&1)
echo "Re-captured Assignment ID: $ASSIGNMENT_ID"
echo -e "\n"

echo "9. Login Student..."
STUDENT_TOKEN_RESPONSE=$(curl -s -X POST $BASE_URL/token/ \
     -H "Content-Type: application/json" \
     -d '{"username": "student1", "password": "password123"}')
STUDENT_TOKEN=$(echo $STUDENT_TOKEN_RESPONSE | python3 -c "import sys, json; print(json.load(sys.stdin)['access'])")
echo "Student Token Obtained."
echo -e "\n"

echo "10. Submit Assignment..."
curl -X POST $BASE_URL/courses/$COURSE_ID/assignments/$ASSIGNMENT_ID/submissions/ \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer $STUDENT_TOKEN" \
     -d '{"content": "My submission content."}'
echo -e "\n"

echo "11. Get Submissions (Instructor)..."
curl -X GET $BASE_URL/courses/$COURSE_ID/assignments/$ASSIGNMENT_ID/submissions/ \
     -H "Authorization: Bearer $ACCESS_TOKEN"
echo -e "\n"
