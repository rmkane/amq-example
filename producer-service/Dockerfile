# syntax=docker/dockerfile:1.7-labs

# -------- Build stage --------
FROM maven:3.9.11-eclipse-temurin-21 AS build
WORKDIR /workspace

# Prime dependency cache (BOM first)
COPY common/bom/pom.xml common/bom/pom.xml
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f common/bom/pom.xml install

# Build/install shared code (if present)
COPY common/lib/pom.xml common/lib/pom.xml
COPY common/lib/src common/lib/src
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f common/lib/pom.xml install

# Build the producer service
COPY producer-service/pom.xml producer-service/pom.xml
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f producer-service/pom.xml dependency:go-offline
COPY producer-service/src producer-service/src
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f producer-service/pom.xml package

# -------- Runtime stage --------
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /workspace/producer-service/target/producer-service-*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java","-XX:MaxRAMPercentage=75","-jar","/app/app.jar"]
