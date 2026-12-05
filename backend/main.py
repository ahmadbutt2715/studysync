from fastapi import FastAPI
from api.routers import universities, departments, courses, notes


app = FastAPI(title="StydySync API")


app.include_router(
    universities.router,
    prefix="/api/v1"
)

app.include_router(
    departments.router,
    prefix="/api/v1"
)

app.include_router(
    courses.router,
    prefix="/api/v1"
)

app.include_router(
    notes.router,
    prefix="/api/v1"
)