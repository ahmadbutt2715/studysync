# /api/v1/universities

from fastapi import APIRouter
from db.session import SessionLocal
from models.universities_model import University


router = APIRouter(prefix="/universities", tags=["Universities"])


@router.get("/")
def get_all_universities():
    # retrive all universities from db and return
    db = SessionLocal()     # make a session with db

    result = db.query(University)      # returns obj of type sqlalchemy.engine.result.ChunkedIteratorResult
    all_universities = result.all()    # gives list of Row objs e.g., for this query [(id, name), (1, NUP)]

    db.close()      # close the db session


    # [{"id":1,"department_id":1,"name":"Computer Science"},{"id":2,"department_id":5,"name":"Urdu"}]
    return [{"id": u.id, "name": u.name} for u in all_universities]
