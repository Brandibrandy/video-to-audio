# Multi-stage Dockerfile for Video to Audio Converter
# Stage 1: Build the WAR file
FROM maven:3.9-eclipse-temurin-11 AS builder

WORKDIR /app

# Copy Maven project files
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Build the WAR file
RUN mvn clean package -DskipTests

# Stage 2: Run the application
FROM tomcat:9.0-jdk11-openjdk-slim

# Install FFmpeg and dependencies
RUN apt-get update && \
    apt-get install -y \
        ffmpeg \
        curl \
        wget \
        ca-certificates \
        && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    ffmpeg -version

# Set environment variables
ENV CATALINA_HOME=/usr/local/tomcat
ENV JAVA_OPTS="-Xms512m -Xmx1024m -Dfile.encoding=UTF-8 -Djava.security.egd=file:/dev/./urandom"
ENV FFMPEG_PATH=/usr/bin/ffmpeg
ENV VIDEO_AUDIO_BASE_PATH=/data/videotoaudio

# Disable the shutdown port for security
RUN sed -i 's/port="8005"/port="-1"/' ${CATALINA_HOME}/conf/server.xml

# Remove default ROOT app
RUN rm -rf ${CATALINA_HOME}/webapps/*

# Create directories for video and audio processing
RUN mkdir -p /tmp/video-to-audio && \
    chmod 777 /tmp/video-to-audio && \
    mkdir -p ${CATALINA_HOME}/temp/video-to-audio && \
    chmod 777 ${CATALINA_HOME}/temp/video-to-audio && \
    mkdir -p /data/videotoaudio/uploads && \
    mkdir -p /data/videotoaudio/outputs && \
    mkdir -p /data/videotoaudio/temp && \
    chmod -R 777 /data/videotoaudio

# Copy WAR from builder stage and rename to ROOT.war
COPY --from=builder /app/target/video-to-audio.war ${CATALINA_HOME}/webapps/ROOT.war

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

# Set user to tomcat for security
USER tomcat

# Start Tomcat
CMD ["catalina.sh", "run"]