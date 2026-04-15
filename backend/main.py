from fastapi import FastAPI

app = FastAPI(title="Ticketo API", version="0.1.0")


@app.get("/")
def root():
    return {"message": "Backend started"}
