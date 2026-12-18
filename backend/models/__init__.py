from .base import Base
from .universities_model import University
from .departments_model import Department
from .courses_model import Course
from .university_departments_model import UniversityDepartment
from .course_offering_model import CourseOffering
from .notes_model import Note

__all__ = [
    "Base",
    "University",
    "Department",
    "Course",
    "UniversityDepartment",
    "CourseOffering",
    "Note"
]
