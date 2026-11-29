FROM eclipse-temurin:25-jre
WORKDIR /app
COPY ./controller/target/people-rest-1.0-SNAPSHOT.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]