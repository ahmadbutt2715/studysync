# ORM for db 

from models.base import Base
from sqlalchemy import Column, Integer, ForeignKey, CheckConstraint, String


class Note(Base):
    __tablename__ = "notes"

    id = Column(Integer, primary_key=True, autoincrement=True)
    title = Column(String(255), nullable=False)
    university_id = Column(Integer, ForeignKey("universities.id", ondelete="CASCADE"), nullable=False)
    department_id = Column(Integer, ForeignKey("departments.id", ondelete="CASCADE"), nullable=False)
    semester = Column(Integer, CheckConstraint("semester BETWEEN 1 AND 8", name="ck_semester_range"), nullable=False)
    course_id = Column(Integer, ForeignKey("courses.id", ondelete="CASCADE"), nullable=False, index=True)
    s3_key = Column(String(255), nullable=False)
