# /api/v1/universities

from fastapi import APIRouter, HTTPException, Depends
from models.universities_model import University

# Imports for error Handling
from sqlalchemy.exc import SQLAlchemyError

# Database dependency import
from dependencies.database import get_db
from sqlalchemy.orm import Session

router = APIRouter(prefix="/universities", tags=["Universities"])


@router.get("/")
def get_all_universities(db: Session = Depends(get_db)):
    # retrive all universities from db and return
    try:
        result = db.query(
            University
        )  # returns obj of type sqlalchemy.engine.result.ChunkedIteratorResult
        all_universities = (
            result.all()
        )  # gives list of Row objs e.g., for this query [(id, name), (1, NUP)]

    except SQLAlchemyError:
        raise HTTPException(
            status_code=500, detail="Database error while retrieving universities."
        )
    except Exception:
        raise HTTPException(status_code=500, detail="An unexpected error occured.")

    # [{"id":1,"department_id":1,"name":"Computer Science"},{"id":2,"department_id":5,"name":"Urdu"}]
    return [{"id": u.id, "name": u.name} for u in all_universities]
