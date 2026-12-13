# Video to Audio Converter

A Java web application for extracting an audio track from an uploaded video. It runs in a servlet container and uses FFmpeg for conversion. You can run it on your own Windows machine with Maven and Apache Tomcat; Docker is not required.

## What the web app does

- Uploads video files up to 1 GB. The server accepts MP4, AVI, MOV, MKV, WEBM, FLV, WMV, M4V, MPG, and MPEG extensions.
- Lets you choose MP3, WAV, OGG, M4A, or FLAC as the output format. The app can also recommend a format based on the detected video codec.
- Shows upload and extraction status and progress, then provides a button to download the converted audio.
- Includes About, FAQ, Contact, Privacy, and Terms pages.
- Requires no account. Uploaded videos and converted audio are stored on the machine running the app; use **Clear** after conversion to remove the current request's files.

## Requirements

- Java JDK 11 or newer
- Maven
- Apache Tomcat 9 (Tomcat 10+ uses the incompatible `jakarta.servlet` API)
- FFmpeg installed on the same machine as Tomcat

## Run locally on Windows (CMD, no Docker)

Install the requirements above first. Download the Tomcat 9 Windows ZIP from the [Apache Tomcat 9 downloads page](https://tomcat.apache.org/download-90.cgi) and extract it to `C:\tools\apache-tomcat-9.0.125`. The commands below use the verified local paths for this setup; adjust `JAVA_HOME` or `FFMPEG_PATH` if yours are installed elsewhere. Open **Command Prompt** and run:

```cmd
cd /d C:\video-to-audio
set "JAVA_HOME=C:\Program Files\Java\jdk-25.0.2"
set "CATALINA_HOME=C:\tools\apache-tomcat-9.0.125"
set "FFMPEG_PATH=C:\ffmpeg\bin\ffmpeg.exe"
set "VIDEO_AUDIO_BASE_PATH=%USERPROFILE%\video-to-audio-data"
if not exist "%JAVA_HOME%\bin\javac.exe" echo ERROR: Set JAVA_HOME to your JDK installation folder.
if not exist "%CATALINA_HOME%\bin\catalina.bat" echo ERROR: Set CATALINA_HOME to your Tomcat 9 installation folder.
if not exist "%FFMPEG_PATH%" echo ERROR: Set FFMPEG_PATH to the location of ffmpeg.exe.
mvn clean package
copy /Y target\video-to-audio.war "%CATALINA_HOME%\webapps\video-to-audio.war"
call "%CATALINA_HOME%\bin\catalina.bat" run
```

If a check prints an error, correct the corresponding path before continuing. Confirm `mvn clean package` succeeds and creates `target\video-to-audio.war`; only then copy the WAR and start Tomcat. Keep this Command Prompt open while using the app. Open [http://localhost:8080/video-to-audio/](http://localhost:8080/video-to-audio/) in your browser. Press **Ctrl+C** in the Command Prompt to stop Tomcat.

The `set` commands apply to this Command Prompt and are inherited by Tomcat. The data directory is created automatically. If Tomcat is configured to use a different port, use that port in the browser URL.

## Publish a Docker image with GitHub Actions

The workflow at `.github/workflows/publish-dockerhub.yml` builds the Docker image and publishes it to `bmmtechs/video-to-audio` whenever a branch or Git tag is pushed.

Before the first push, create a Docker Hub access token with permission to push to the `bmmtechs/video-to-audio` repository. In GitHub, add it under **Settings > Secrets and variables > Actions** as a repository secret named `DOCKERHUB_TOKEN`. The workflow uses the Docker Hub username `bmmtechs`; the token is only provided to the Docker login action.

Branch pushes publish a branch tag and a short commit-SHA tag. Pushes to the default branch also update `latest`. Git tag pushes publish that tag and the short commit-SHA tag. For example, pushing `v1.2.0` publishes `bmmtechs/video-to-audio:v1.2.0`.

Pull and run the latest default-branch image with persistent conversion data:

```sh
docker pull bmmtechs/video-to-audio:latest
docker run --detach --name video-to-audio --publish 8080:8080 --volume video-to-audio-data:/data/videotoaudio bmmtechs/video-to-audio:latest
```

Open [http://localhost:8080/](http://localhost:8080/) to use the containerized app. To run a specific branch or release, replace `latest` with its branch or Git tag.

### Check the tools

Run these commands in the same Command Prompt before building if you want to confirm Java, Maven, and FFmpeg are available:

```cmd
java -version
mvn -version
"%FFMPEG_PATH%" -version
```

## Troubleshooting

- **Conversion cannot start:** Check that `FFMPEG_PATH` names the actual `ffmpeg.exe` and that the same Command Prompt was used to start Tomcat.
- **Tomcat fails to deploy the WAR:** Use Tomcat 9 and check its log files under `%CATALINA_HOME%\logs`.
- **Port 8080 is already in use:** Stop the other service or configure Tomcat to use another port, then update the browser URL.
- **Files or folders cannot be created:** Check that your Windows account can write to `%VIDEO_AUDIO_BASE_PATH%`.

## Technology

Java 11, JSP, Java Servlets, Maven, Apache Tomcat 9, and FFmpeg.
