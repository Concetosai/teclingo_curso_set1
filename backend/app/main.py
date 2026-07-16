# backend/app/main.py
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import course_router

app = FastAPI(
    title="TECLINGO AI Engine",
    version="1.0.0",
    description="API para el Curso MCER y Base de Conocimiento de Gramática"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "https://teclingo-curso-set1.vercel.app",
        "http://localhost:5173"
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(course_router.router)

@app.get("/")
def read_root():
    return {"message": "TECLINGO AI Backend is running!"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}
