FROM maven:3-eclipse-temurin-21 AS build

ARG SOURCE_REF=main

WORKDIR /src

RUN git clone --depth 1 --branch "$SOURCE_REF" https://github.com/phax/phorm.git .

RUN mvn -B -DskipTests clean package

FROM tomcat:10.1-jdk21

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=build /src/target/*.war /usr/local/tomcat/webapps/ROOT.war
