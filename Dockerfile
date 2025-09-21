FROM openjdk:17-jdk-slim

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN apt-get update && apt-get install -y maven && \
    mvn clean compile test-compile && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

CMD ["mvn", "clean", "test", "verify"]