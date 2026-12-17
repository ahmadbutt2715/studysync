# /api/v1/courses

from fastapi import APIRouter, HTTPException, Query
from models.courses_model import Course
from models.course_offering_model import CourseOffering
from db.session import SessionLocal
from sqlalchemy import select, and_

# Imports for error Handling
from models.universities_model import University
from models.university_departments_model import UniversityDepartment
from models.departments_model import Department
from sqlalchemy.exc import SQLAlchemyError

router = APIRouter(prefix="/courses", tags=["Courses"])


@router.get("/")
def get_courses(
    university_id: int = Query(
        ...,
    ),
    department_id: int = Query(
        ...,
    ),
    semester: int = Query(...),
):
    db = SessionLocal()

    try:
        # Check semester
        if semester < 1 or semester > 8:
            raise HTTPException(status_code=400, detail="Semester must be from 1 to 8")
        
        if university_id == 0:
            # If university_id is 0, return all courses
            rows = db.query(Course).all()
            # [{id: 1, name: "Programming Fundamental"}]
            return [{"id": row.id, "name": row.name} for row in rows]
        else:
            query = (
                select(CourseOffering.course_id, Course.name)
                .join(Course, Course.id == CourseOffering.course_id)
                .where(
                    and_(
                        CourseOffering.university_id == university_id,
                        CourseOffering.department_id == department_id,
                        CourseOffering.semester == semester,
                    )
                )
            )
            rows = db.execute(query).all()  # list of Rows

        if not rows:

            # Check university in the database
            university = (
                db.query(University).filter(University.id == university_id).first()
            )

            if not university:
                raise HTTPException(status_code=404, detail="University not found")

            # Check department in the database
            department = (
                db.query(Department).filter(Department.id == department_id).first()
            )

            if not department:
                raise HTTPException(status_code=404, detail="Department not found")

            # Check if a department belongs to a university
            university_dept = (
                db.query(UniversityDepartment)
                .filter(
                    and_(UniversityDepartment.university_id == university_id),
                    UniversityDepartment.department_id == department_id,
                )
                .first()
            )
            if not university_dept:
                raise HTTPException(
                    status_code=404,
                    detail="This department is not associated with this university.",
                )
            # Check if semester exists in the database or not
            sem = (
                db.query(CourseOffering)
                .filter(
                    and_(
                        CourseOffering.university_id == university_id,
                        CourseOffering.department_id == department_id,
                        CourseOffering.semester == semester,
                    )
                )
                .first()
            )

            if not sem:
                raise HTTPException(status_code=404, detail="Semester not found")

    except SQLAlchemyError:
        raise HTTPException(
            status_code=500, detail="Database error while retrieving courses"
        )
    finally:
        db.close()

    # [{id: 1, name: "Programming Fundamental"}]
    return [{"id": row.course_id, "name": row.name} for row in rows]
