# ORM for db 

from models.base import Base
from sqlalchemy import Column, Integer, String


class Department(Base):
    __tablename__ = "departments"

    id = Column(Integer, primary_key=True)
    name = Column(String(30), unique=True, nullable=False)
