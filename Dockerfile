# STEP 1 - Use Java 21 as base image
FROM eclipse-temurin:21-jdk-alpine

# STEP 2 - Set working directory inside container
WORKDIR /app

# STEP 3 - Copy the JAR file into container
COPY target/DockerProject-0.0.1-SNAPSHOT.jar app.jar

# STEP 4 - Run the JAR file
ENTRYPOINT ["java", "-jar", "app.jar"]