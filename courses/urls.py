from django.urls import path
from .views import (
    CourseListCreateView, 
    CourseDetailView,
    AssignmentListCreateView, 
    AssignmentDetailView,
    SubmissionListCreateView,
    SubmissionDetailView
)

urlpatterns = [
    # Course endpoints
    path('', CourseListCreateView.as_view(), name='course_list_create'),
    path('<int:pk>/', CourseDetailView.as_view(), name='course_detail'),

    # Assignment endpoints (Nested under courses)
    path('<int:course_id>/assignments/', AssignmentListCreateView.as_view(), name='course_assignments'),
    path('<int:course_id>/assignments/<int:pk>/', AssignmentDetailView.as_view(), name='assignment_detail'),

    # Submission endpoints (Nested under assignments)
    path('<int:course_id>/assignments/<int:assignment_id>/submissions/', SubmissionListCreateView.as_view(), name='assignment_submissions'),
    path('<int:course_id>/assignments/<int:assignment_id>/submissions/<int:pk>/', SubmissionDetailView.as_view(), name='submission_detail'),
]
