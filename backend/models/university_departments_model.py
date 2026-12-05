# ORM for db 

from models.base import Base
from sqlalchemy import Column, Integer, ForeignKey


class UniversityDepartment(Base):
    __tablename__ = "university_departments"

    id = Column(Integer, primary_key=True)
    university_id = Column(Integer, ForeignKey("universities.id", ondelete="CASCADE"), nullable=False)
    department_id = Column(Integer, ForeignKey("departments.id", ondelete="CASCADE"), nullable=False)
