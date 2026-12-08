# /api/v1/courses

from fastapi import APIRouter
from models.courses_model import Course
from models.course_offering_model import CourseOffering
from db.session import SessionLocal
from sqlalchemy import select, and_

router = APIRouter(prefix="/courses", tags=["Courses"])

@router.get("/{university_id}/{department_id}/{semester}")
def get_courses(university_id: int, department_id: int, semester: int):
    db = SessionLocal()

    query = (
        select(CourseOffering.course_id, Course.name)
        .join(Course, Course.id == CourseOffering.course_id)
        .where(and_(CourseOffering.university_id == university_id, CourseOffering.department_id == department_id, CourseOffering.semester == semester))
    )
    rows = db.execute(query).all()      # list of Rows

    db.close()


    # [{id: 1, name: "Programming Fundamental"}]
    return [{"id": row.course_id, "name": row.name} for row in rows]
    