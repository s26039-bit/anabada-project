# 1. Java 17 환경의 리눅스를 가져옵니다.
FROM openjdk:17-jdk-slim

# 2. 가상 컴퓨터 내부의 작업 폴더 위치 설정
WORKDIR /app

# 3. 빌드된 스프링부트 jar 파일을 가상 컴퓨터 안으로 복사
# (build/libs 폴더 안의 무거운 plain.jar는 제외하고 진짜 실행 파일만 가져옵니다)
COPY build/libs/*-SNAPSHOT.jar app.jar

# 4. 컨테이너가 켜질 때 스프링부트를 실행하는 명령어
ENTRYPOINT ["java", "-jar", "app.jar"]
