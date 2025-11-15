from fastapi import FastAPI
from app.api import routes

app = FastAPI(
    title="Cyber Threat Intelligence API",
    description="API for querying a CTI database based on a complex relational schema",
    version="1.0.0",
)

app.include_router(routes.router, prefix="/api")


@app.get("/", tags=["Root"])
def read_root():
    return {
        "message": "Welcome to the CTI API. Visit /docs for interactive API documentation"
    }
