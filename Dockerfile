# openjdk 대신 가장 안정적인 temurin 이미지로 변경합니다.
FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY build/libs/*-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
