.PHONY: help backend frontend up

help:
	@echo "Targets disponibles:"
	@echo "  make backend  - Lance le backend FastAPI"
	@echo "  make frontend - Lance le frontend Vue"
	@echo "  make up       - Lance backend et frontend ensemble"

backend:
	cd backend && uv run uvicorn main:app --reload

frontend:
	cd frontend && npm run dev

up:
	sh ./start.sh
