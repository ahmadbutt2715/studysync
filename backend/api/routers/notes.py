# /api/v1/notes

from fastapi import APIRouter, UploadFile, Form, File, HTTPException, Depends
from uuid import uuid4
import boto3
import os
from dotenv import load_dotenv
from models.notes_model import Note

# Database dependency import
from dependencies.database import get_db
from sqlalchemy.orm import Session

router = APIRouter(prefix="/notes", tags=["Notes"])

# Load variables from .env
load_dotenv()

# Access environment variables to upload on s3
AWS_ACCESS_KEY_ID = os.getenv("AWS_ACCESS_KEY_ID")
AWS_SECRET_ACCESS_KEY = os.getenv("AWS_SECRET_ACCESS_KEY")
AWS_DEFAULT_REGION = os.getenv("AWS_DEFAULT_REGION")
S3_BUCKET_NAME = os.getenv("S3_BUCKET_NAME")


# boto3 client object that will upload the file
s3 = boto3.client(
    "s3",
    aws_access_key_id=AWS_ACCESS_KEY_ID,
    aws_secret_access_key=AWS_SECRET_ACCESS_KEY,
    region_name=AWS_DEFAULT_REGION,
)


MAX_MB = 10
MAX_FILE_SIZE = MAX_MB * 1024 * 1024  # 10 MB


@router.post("/upload")
async def upload_note(
    title: str = Form(...),
    university_id: int = Form(...),
    department_id: int = Form(...),
    semester: int = Form(...),
    course_id: int = Form(...),
    file: UploadFile = File(...),
    db: Session = Depends(get_db),
):

    # Although file is mandatory, just for safty purpose check if file is not selected
    if not file.filename:
        raise HTTPException(
            status_code=400,
            detail="File not selected",
        )

    # Check file extension for .pdf
    if not file.filename.lower().endswith(".pdf"):
        raise HTTPException(
            status_code=400,
            detail="Only PDF files are allowed",
        )

    # A user could rename a text file: notes.txt → notes.pdf, so also check content type
    if file.content_type != "application/pdf":
        raise HTTPException(
            status_code=400,
            detail="Invalid file content type",
        )

    if not file.size:
        raise HTTPException(status_code=400, detail="Uploaded file is empty")

    if file.size > MAX_FILE_SIZE:
        raise HTTPException(
            status_code=413, detail=f"PDF must not be larger than {MAX_MB} MB"
        )

    # Every PDF begins with a short signature (a "magic number") such as %PDF-1.7, where the number is the version
    if await file.read(5) != b"%PDF-":
        raise HTTPException(status_code=400, detail="Invalid PDF file")

    # moves the file pointer (also called a cursor) back to the start of the file
    await file.seek(0)  # rewind before uploading

    # FILE IS READY TO UPLOAD

    # 1. Generate a unique filename
    file_name = uuid4().hex

    # 2. Upload to S3 using boto3 object
    s3.upload_fileobj(
        file.file, S3_BUCKET_NAME, f"{file_name}.pdf"
    )  # FILE_OBJ, S3_BUCKET_NAME, FILE_NAME

    s3_key = f"{file_name}.pdf"

    try:
        # 3. Save the file metadata to the database
        new_note = Note(
            title=title,
            university_id=university_id,
            department_id=department_id,
            semester=semester,
            course_id=course_id,
            s3_key=s3_key,
        )
        db.add(new_note)
        db.commit()
    except Exception as e:
        db.rollback()
        print(f"Error occurred while saving note: {e}")
        raise

    return {
        "message": "Notes uploaded successfully",
        "note": {
            "title": title,
            "university_id": university_id,
            "department_id": department_id,
            "semester": semester,
            "course_id": course_id,
        },
    }
