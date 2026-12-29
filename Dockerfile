
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY .mvn/render-settings.xml ./.mvn/render-settings.xml
COPY src ./src
COPY database/local-setup.sql database/letters.sql ./database/

RUN mvn --settings .mvn/render-settings.xml --batch-mode --no-transfer-progress clean package -DskipTests

FROM eclipse-temurin:21-jre

WORKDIR /app

COPY --from=build /app/target/letter-management-system-0.0.1-SNAPSHOT.war app.war

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.war"]
