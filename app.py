import os

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

app = FastAPI(title="Free Fullstack Server")

frontend_origin = os.getenv("FRONTEND_ORIGIN", "*")
allowed_origins = ["*"] if frontend_origin == "*" else [frontend_origin]
app.add_middleware(
    CORSMiddleware,
    allow_origins=allowed_origins,
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/api/health")
def health():
    return JSONResponse({"ok": True, "message": "python backend is running"})


@app.get("/")
def index():
    return JSONResponse(
        {
            "ok": True,
            "service": "backend",
            "message": "deploy this API to Render, frontend to Cloudflare Pages",
        }
    )
