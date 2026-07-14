FROM gradle:8.14-jdk21 AS build

WORKDIR /app

COPY . .

RUN gradle bootJar --no-daemon

FROM eclipse-temurin:21-jre-jammy

WORKDIR /app

RUN groupadd -r appuser && useradd -r -g appuser appuser

COPY --from=build /app/build/libs/*.jar app.jar

RUN rm -f /app/*-plain.jar || true

USER appuser

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.jar"]