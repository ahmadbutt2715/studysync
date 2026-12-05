# ORM for db 

from models.base import Base
from sqlalchemy import Column, Integer, String


class University(Base):
    __tablename__ = "universities"

    id = Column(Integer, primary_key=True)
    name = Column(String(100), unique=True, nullable=False)
