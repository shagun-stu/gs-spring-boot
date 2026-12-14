FROM eclipse-temurin:17-jre

WORKDIR /app

COPY complete/target/spring-boot-complete-0.0.1-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
# DevOps pull request test
