import os

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from dotenv import load_dotenv

from api.routers import universities, departments, courses, notes

load_dotenv()

app = FastAPI(title="StudySync API")

frontend_origins = os.getenv(
    "FRONTEND_ORIGINS",
    "http://localhost:5500,http://127.0.0.1:5500",
)
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        origin.strip()
        for origin in frontend_origins.split(",")
        if origin.strip()
    ],
    allow_credentials=False,
    allow_methods=["GET", "POST"],
    allow_headers=["*"],
)

app.include_router(universities.router, prefix="/api/v1")

app.include_router(departments.router, prefix="/api/v1")

app.include_router(courses.router, prefix="/api/v1")

app.include_router(notes.router, prefix="/api/v1")
