# /api/v1/notes

from fastapi import APIRouter, UploadFile, Form, File, HTTPException
from pathlib import Path
from uuid import uuid4
from .universities import get_all_universities


router = APIRouter(prefix="/notes", tags=["Notes"])


# Ensure uploads folder exist
UPLOAD_DIR = Path(__file__).resolve().parents[2] / "uploads" / "notes"    # later use S3 bucket on AWS

UPLOAD_DIR.mkdir(parents=True, exist_ok=True)

MAX_MB = 10
MAX_FILE_SIZE = MAX_MB * 1024 * 1024  # 10 MB


ALLOWED_UNIVERSITIES = {uni["name"] for uni in get_all_universities()}

@router.post("/upload")
async def upload_note(
    title: str = Form(...),
    university: str = Form(...),
    department: str = Form(...),
    semester: int = Form(...),
    course: str = Form(...),
    file: UploadFile = File(...),
):
    # Validate university
    if university not in ALLOWED_UNIVERSITIES:
            raise HTTPException(
                status_code=400,
                detail="Invalid university selected"
            )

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

    # Check content type
    # A user could rename a text file: notes.txt → notes.pdf, so also check content type 
    if file.content_type != "application/pdf":
        raise HTTPException(
            status_code=400,
            detail="Invalid file content type",
        )

    # Generate a unique filename
    file_id = uuid4().hex
    file_path = UPLOAD_DIR / f"{file_id}.pdf"


    size = 0
    first_chunk = True

    try:
        with file_path.open("wb") as destination:
            while chunk := await file.read(1024 * 1024):

                # Check PDF signature in the first chunk
                if first_chunk:
                    if not chunk.startswith(b"%PDF-"):
                        raise HTTPException(
                            status_code=400,
                            detail="Invalid PDF file",
                        )

                    first_chunk = False     # verified PDF signature so make the condition False 


                size += len(chunk)

                if size > MAX_FILE_SIZE:
                    raise HTTPException(
                        status_code=413,
                        detail=f"PDF must be not be larger than {MAX_MB} MB",
                    )

                destination.write(chunk)

            # if loop not run even one time -> file was empty
            if first_chunk:
                raise HTTPException(
                    status_code=400,
                    detail="Uploaded file is empty",
                )

    # delete the file_path greater than MAX_FILE_SIZE
    except Exception:
        file_path.unlink(missing_ok=True)
        raise

    finally:
        await file.close()

    return {
        "message": "Notes uploaded successfully",
        "note": {
            "id": file_id,
            "title": title,
            "university": university,
            "department": department,
            "semester": semester,
            "course": course,
            "filename": file_path.name,
            "size": size,
        },
    }