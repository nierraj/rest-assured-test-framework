# REST Assured + Cucumber Test Framework

## Prerequisites
- Java 17+
- Maven 3.6+

## Build
```bash
mvn clean compile
```

## Run Tests
```bash
# Run all tests
mvn test

# Run specific feature file
mvn test -Dcucumber.options="src/test/resources/features/api_test.feature"

# Run tests by tags
mvn test -Dcucumber.options="--tags @smoke"
mvn test -Dcucumber.options="--tags @regression"
mvn test -Dcucumber.options="--tags @users"
mvn test -Dcucumber.options="--tags @posts"
mvn test -Dcucumber.options="--tags @wallet"

# Run multiple tags
mvn test -Dcucumber.options="--tags '@smoke or @users'"
mvn test -Dcucumber.options="--tags '@regression and @posts'"

# Generate HTML reports (even if tests fail)
mvn clean test verify

# Force report generation on test failures
mvn clean verify -Dmaven.test.failure.ignore=true
```

## Configuration
Edit `src/test/resources/config.properties`:
- `base.url` - API base URL
- `test.data.path` - Path to JSON test data files

## Test Data
Place JSON files in `src/test/resources/testData/`:
- Request JSON files for POST/PUT operations
- Expected response JSON files for validation

## Supported Operations
- GET requests
- POST requests with JSON payload
- PUT requests with JSON payload
- Response validation against JSON files
- Status code validation

## Reports
- HTML reports: `target/cucumber-html-reports/cucumber-html-reports/overview-features.html`
- JSON reports: `target/cucumber-reports/cucumber.json`

## Deployment
See [DEPLOYMENT.md](DEPLOYMENT.md) for server deployment instructions.

### Quick Server Run
```bash
./run-tests.sh          # All tests
./run-tests.sh smoke     # Smoke tests only
./run-tests.sh wallet    # Wallet tests only
```