## Prerequisites: Python 3.11+, PostgreSQL 18+


#### Backend Setup


#### 1. Create python virtual environment
`python -m venv .venv`


#### 2. Activate virtual environment
`.\.venv\Scripts\activate`


#### 3. Update the pip
`python.exe -m pip install --upgrade pip`


#### 4. Install dependencies
`pip install -r requirements.txt`


#### 5. Setup your PostgreSQL and make a db with name "studysync"


#### 6. Copy the .env.example as .eve and set environmental variables there
`cp .env.example .env`


#### 7. Build database
`python build_db.py`


#### 8. Put some default data into database
`python seed.py`


#### 9. Run the server
`uvicorn main:app --reload`