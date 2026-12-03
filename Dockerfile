# Runtime-only image. No build stage, no Maven, no GitHub Packages, no token.
#
# The fat jar is built LOCALLY first, resolving the blue.underwater.*.admin
# libraries from your local ~/.m2 (built from the monorepo, see build.sh):
#
#   mvn clean package -DskipTests
#   docker build -t ghcr.io/maxidigital/courses.app:latest .
#   docker push  ghcr.io/maxidigital/courses.app:latest
#
# Railway pulls this pre-built image; it never compiles anything.
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

COPY target/courses.app-1.12.jar app.jar
COPY docker-entrypoint.sh .
RUN chmod +x docker-entrypoint.sh

ENTRYPOINT ["./docker-entrypoint.sh"]
