FROM eclipse-temurin:8-jdk

WORKDIR /app

COPY target/*.war app.war

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.war"]
