# Build stage
FROM docker.io/library/gradle:7.6-jdk17 AS build
WORKDIR /app

# Copy just the build files first for better layer caching
COPY build.gradle settings.gradle ./

# Create and configure Gradle cache directory
RUN mkdir -p /home/gradle/.gradle && \
    chmod -R 777 /home/gradle/.gradle

# Download dependencies first (this layer will be cached)
RUN gradle dependencies --no-daemon

# Then copy source and build
COPY src ./src
RUN gradle bootJar --no-daemon --build-cache

# Runtime stage with optimized settings
FROM gcr.io/distroless/java17:nonroot
WORKDIR /app
COPY --from=build /app/build/libs/*.jar /app/app.jar
EXPOSE 8080
USER nonroot
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-jar", "/app/app.jar"]
