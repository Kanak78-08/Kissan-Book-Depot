FROM maven:3.9.9-eclipse-temurin-21 AS build
ARG SERVICE_MODULE
WORKDIR /workspace
COPY pom.xml .
COPY common-lib/pom.xml common-lib/pom.xml
COPY api-gateway/pom.xml api-gateway/pom.xml
COPY auth-service/pom.xml auth-service/pom.xml
COPY catalog-service/pom.xml catalog-service/pom.xml
COPY inventory-service/pom.xml inventory-service/pom.xml
COPY order-service/pom.xml order-service/pom.xml

COPY payment-service/pom.xml payment-service/pom.xml
COPY crm-service/pom.xml crm-service/pom.xml

COPY common-lib/src common-lib/src
COPY ${SERVICE_MODULE}/src ${SERVICE_MODULE}/src

RUN mvn -pl ${SERVICE_MODULE} -am clean package -DskipTests

FROM eclipse-temurin:21-jre-alpine
ARG SERVICE_MODULE
WORKDIR /app
COPY --from=build /workspace/${SERVICE_MODULE}/target/*.jar app.jar
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
