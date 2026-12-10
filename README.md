# SecureFlow

An event-driven data loss prevention (DLP) and security policy evaluation platform built using Golang, Python, Apache Kafka and PostgreSQL.

## Project Objective

SecureFlow detects sensitive information in submitted content and evaluates security policies to identify potential data leakage.

## Architecture

The platform consists of two independently deployable microservices:

- **Submission Service (Golang):** REST APIs, submission management, asynchronous request processing and result tracking.
- **Scanner Service (Python):** Sensitive data detection, security policy evaluation and scan result generation.

## Technology Stack

- Golang
- Python / FastAPI
- Apache Kafka
- PostgreSQL
- Docker and Docker Compose
- Kubernetes
- AWS
- GitHub Actions

## Planned Features

- Asynchronous content scanning
- Sensitive data detection
- Security policy evaluation
- Kafka-based microservice communication
- Retry and dead-letter processing
- Idempotent event processing
- Automated testing and CI/CD
- Kubernetes-based cloud deployment

## Local Development

### Prerequisites

- Go
- Python 3.12
- Docker and Docker Compose
- Git
- Make

### Start Infrastructure

Copy `.env.example` to `.env` and configure local environment variables.

Run `make infra-up` to start PostgreSQL, Kafka and Kafka UI.

Run `make infra-status` to verify container status.

Kafka UI is available at http://localhost:8081.

## Project Status

Under active development. Currently implementing the project foundation and local infrastructure.

## Security Notice

This project is intended for educational and demonstration purposes. Use synthetic data only. Do not submit real customer information, credentials or confidential documents.

## License

MIT