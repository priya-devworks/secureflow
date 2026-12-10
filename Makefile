.PHONY: infra-up infra-down infra-status infra-logs run-go run-python

infra-up:
	docker compose up -d

infra-down:
	docker compose down

infra-status:
	docker compose ps

infra-logs:
	docker compose logs -f

run-go:
	cd services/submission-service && go run ./cmd/server

run-python:
	cd services/scanner-service && .venv/bin/python -m app.main