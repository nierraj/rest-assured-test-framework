# Deployment Guide

## Server Requirements
- Java 17+
- Maven 3.6+
- Docker (optional)

## Manual Deployment

### 1. Copy project to server
```bash
scp -r rest-assured-test-framework user@server:/opt/
```

### 2. Run on server
```bash
cd /opt/rest-assured-test-framework
./run-tests.sh
```

### 3. Run specific test suites
```bash
./run-tests.sh smoke      # Smoke tests
./run-tests.sh regression # Regression tests  
./run-tests.sh wallet     # Wallet tests
```

## Docker Deployment

### 1. Build and run with Docker
```bash
docker build -t api-tests .
docker run -v $(pwd)/target:/app/target api-tests
```

### 2. Using Docker Compose
```bash
docker-compose up --build
```

## Jenkins CI/CD

### 1. Create Jenkins job
- Pipeline job
- Use `jenkins/Jenkinsfile`
- Configure Maven and JDK tools

### 2. Schedule execution
```bash
# Cron: Run daily at 2 AM
0 2 * * *
```

## View Reports
- HTML: `target/cucumber-html-reports/cucumber-html-reports/overview-features.html`
- JSON: `target/cucumber-reports/cucumber.json`