# ORM for db 

from models.base import Base
from sqlalchemy import Column, Integer, String


class Course(Base):
    __tablename__ = "courses"

    id = Column(Integer, primary_key=True)
    name = Column(String(150), unique=True, nullable=False)
