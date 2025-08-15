FROM openjdk:24-jdk-slim

WORKDIR /app

COPY target/budgetmonitor-0.1.jar budgetmonitor-0.1.jar

CMD ["java", "-jar", "budgetmonitor-0.1.jar"]
