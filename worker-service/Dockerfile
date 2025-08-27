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

# Build the worker service
COPY worker-service/pom.xml worker-service/pom.xml
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f worker-service/pom.xml dependency:go-offline
COPY worker-service/src worker-service/src
RUN --mount=type=cache,target=/root/.m2 mvn -q -DskipTests -f worker-service/pom.xml package

# -------- Runtime stage --------
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /workspace/worker-service/target/worker-service-*.jar /app/app.jar
ENTRYPOINT ["java","-XX:MaxRAMPercentage=75","-jar","/app/app.jar"]
