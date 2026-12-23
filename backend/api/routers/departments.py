# /api/v1/departments

from fastapi import APIRouter, HTTPException, Depends
from models.university_departments_model import UniversityDepartment
from models.departments_model import Department
from sqlalchemy import select

# Imports for error Handling
from models.universities_model import University
from sqlalchemy.exc import SQLAlchemyError

# Database dependency import
from dependencies.database import get_db
from sqlalchemy.orm import Session

router = APIRouter(prefix="/departments", tags=["Departments"])


@router.get("/{university_id}")
def get_departments(university_id: int, db: Session = Depends(get_db)):

    try:
        if university_id == 0:
            # If university_id is 0, return all departments
            rows = db.query(Department).all()
            # [{id: 1, department_id: 1, name: "Computer Science"}]
            return [{"id": row.id, "name": row.name} for row in rows]
        else:
            query = (
                select(UniversityDepartment.department_id, Department.name)
                .join(Department, Department.id == UniversityDepartment.department_id)
                .where(UniversityDepartment.university_id == university_id)
            )
            rows = db.execute(query).all()  # list of Rows

        if not rows:
            # Check for the university in the database

            check_university = (
                db.query(University).filter(University.id == university_id).first()
            )

            if not check_university:
                raise HTTPException(status_code=404, detail="No university found.")

            # Check for the department of the university of university_id in the database

            check_university_department = (
                db.query(UniversityDepartment)
                .filter(UniversityDepartment.university_id == university_id)
                .first()
            )

            if not check_university_department:
                raise HTTPException(
                    status_code=404, detail="No department found for this university."
                )

    except SQLAlchemyError:
        raise HTTPException(
            status_code=500, detail="Database error while retrieving departments."
        )

    # [{id: 1, department_id: 1, name: "Computer Science"}]
    return [{"id": row.department_id, "name": row.name} for row in rows]
