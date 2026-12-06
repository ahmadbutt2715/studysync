from models.base import Base    # ORM models are imported in __init__.py for their class definition
from db.session import engine


def build_db():
    try:
        Base.metadata.create_all(bind=engine)      # this will create the tables in db 
        print("Database tables created successfully")
    except:
        print("Error occured while creating database tables")
        print("Make sure the PostgreSQL server is running and the database exists")



if __name__ == "__main__":
    build_db()