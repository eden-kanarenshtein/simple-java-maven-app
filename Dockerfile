#============================Maven Build Stage=================================

FROM maven:3.9.12-eclipse-temurin-11-alpine AS build

RUN mkdir /java_calc_proj
COPY . /java_calc_proj
WORKDIR /java_calc_proj
RUN mvn -B -DskipTests clean package

#============================Last Stage========================================

FROM eclipse-temurin:21-jdk AS full

EXPOSE 8070
ENV APP_HOME=/usr/src/app

COPY --from=build /java_calc_proj/target/my-app-1.0-SNAPSHOT.jar $APP_HOME/app.jar

WORKDIR $APP_HOME
ENTRYPOINT exec java -jar app.jar
