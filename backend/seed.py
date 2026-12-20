# put default data into db if not exist

from db.session import SessionLocal
from models.universities_model import University
from models.departments_model import Department
from models.courses_model import Course
from models.university_departments_model import UniversityDepartment
from models.course_offering_model import CourseOffering


DEFAULT_UNIVERSITIES = [
    University(id=0, name="Other"),
    University(id=1, name="NUP"),
    University(id=2, name="PU"),
]

DEFAULT_DEPARTMENTS = [
    Department(id=1, name="Computer Science"),
    Department(id=2, name="Cyber Security"),
    Department(id=3, name="Software Engineering"),
    Department(id=4, name="English"),
    Department(id=5, name="Urdu"),
]

DEFAULT_COURSES = [
    Course(id=1, name="Programing Fundamentals"),
    Course(id=2, name="Object Oriented Programing"),
    Course(id=3, name="Data Structures"),
    Course(id=4, name="Operating System"),
    Course(id=5, name="Web Technologies"),
    Course(id=6, name="Mobile Application Development"),
    Course(id=7, name="Computer Architecture"),
    Course(id=8, name="HCI and Computer Graphics"),
    Course(id=9, name="Management"),
    Course(id=10, name="Functional English"),
    Course(id=11, name="Discrete Mathematics"),
    Course(id=12, name="Artificial Inteligence"),
    Course(id=13, name="Digital Logic Design"),
    Course(id=14, name="Applied Physics"),
]

DEFAULT_UniversityDepartments = [
    UniversityDepartment(id=1, university_id=1, department_id=1),
    UniversityDepartment(id=2, university_id=1, department_id=5),
    UniversityDepartment(id=3, university_id=2, department_id=1),
    UniversityDepartment(id=4, university_id=2, department_id=3),
    UniversityDepartment(id=5, university_id=2, department_id=4),
]

DEFAULT_CourseOfferings = [
    CourseOffering(id=1, university_id=1, department_id=1, semester=1, course_id=1),
    CourseOffering(id=12, university_id=1, department_id=1, semester=1, course_id=10),
    CourseOffering(id=13, university_id=1, department_id=1, semester=1, course_id=11),
    CourseOffering(id=14, university_id=1, department_id=1, semester=3, course_id=12),
    CourseOffering(id=15, university_id=1, department_id=1, semester=3, course_id=13),
    CourseOffering(id=16, university_id=1, department_id=1, semester=4, course_id=14),
    CourseOffering(id=2, university_id=1, department_id=1, semester=2, course_id=2),
    CourseOffering(id=3, university_id=1, department_id=1, semester=3, course_id=3),
    CourseOffering(id=4, university_id=1, department_id=1, semester=5, course_id=4),
    CourseOffering(id=5, university_id=1, department_id=1, semester=5, course_id=5),
    CourseOffering(id=6, university_id=1, department_id=1, semester=5, course_id=6),
    CourseOffering(id=7, university_id=1, department_id=1, semester=5, course_id=7),
    CourseOffering(id=8, university_id=1, department_id=1, semester=5, course_id=8),
    CourseOffering(id=9, university_id=1, department_id=1, semester=5, course_id=9),
    CourseOffering(id=10, university_id=2, department_id=1, semester=1, course_id=1),
    CourseOffering(id=11, university_id=2, department_id=1, semester=4, course_id=3),
]


def init_db():
    # add data into actual db columns
    db = SessionLocal()
    try:
        if db.query(University).count() == 0:
            db.add_all(DEFAULT_UNIVERSITIES)
            db.add_all(DEFAULT_DEPARTMENTS)
            db.add_all(DEFAULT_COURSES)
            db.flush()  # parents must exist before children, transaction is not comitted yet and following table uses fk
            db.add_all(DEFAULT_UniversityDepartments)
            db.flush()  # flush() sends your pending changes(e.g., INSERT, UPDATE) to the db without committing the transaction
            db.add_all(DEFAULT_CourseOfferings)
            db.commit()
            print("Default data added to database successfully")
        else:
            print("Database already seeded, skipping")
    except Exception as e:
        db.rollback()
        print(f"Error occurred while adding data: {e}")
        raise
    finally:
        db.close()


if __name__ == "__main__":
    init_db()