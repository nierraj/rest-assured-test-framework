#!/bin/bash

# Set environment variables
export JAVA_HOME=${JAVA_HOME:-/usr/lib/jvm/java-17-openjdk}
export MAVEN_HOME=${MAVEN_HOME:-/usr/share/maven}
export PATH=$JAVA_HOME/bin:$MAVEN_HOME/bin:$PATH

# Create reports directory
mkdir -p target/cucumber-html-reports

# Run tests with different options
case "$1" in
  "smoke")
    mvn clean test verify -Dcucumber.options="--tags @smoke" -Dmaven.test.failure.ignore=true
    ;;
  "regression")
    mvn clean test verify -Dcucumber.options="--tags @regression" -Dmaven.test.failure.ignore=true
    ;;
  "wallet")
    mvn clean test verify -Dcucumber.options="--tags @wallet" -Dmaven.test.failure.ignore=true
    ;;
  *)
    mvn clean test verify -Dmaven.test.failure.ignore=true
    ;;
esac

# Display results
echo "Test execution completed!"
echo "HTML Report: target/cucumber-html-reports/cucumber-html-reports/overview-features.html"
echo "JSON Report: target/cucumber-reports/cucumber.json"