# Etapa 1: Construccion
FROM gradle:9.8.2-jdk17 AS build
WORKDIR /app
COPY . .
RUN gradle bootWar --no-daemon

# Etapa 2: Ejecucion
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/build/libs/discografia-1.war app.war
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.war"]