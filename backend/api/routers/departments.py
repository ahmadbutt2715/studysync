# /api/v1/departments

from fastapi import APIRouter
from models.university_departments_model import UniversityDepartment
from models.departments_model import Department
from db.session import SessionLocal
from sqlalchemy import select


router = APIRouter(prefix="/departments", tags=["Departments"])


@router.get("/{university_id}")
def get_departments(university_id: int):
    db = SessionLocal()

    query = (
        select(UniversityDepartment.id, UniversityDepartment.department_id, Department.name)
        .join(Department, Department.id == UniversityDepartment.department_id)
        .where(UniversityDepartment.university_id == university_id)
    )
    rows = db.execute(query)      # list of Rows

    db.close()


    # [{id: 1, department_id: 1, name: "Computer Science"}]
    return [{"id": row.id, "department_id": row.department_id, "name": row.name} for row in rows]
    