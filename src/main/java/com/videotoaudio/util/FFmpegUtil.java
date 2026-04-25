package com.videotoaudio.util;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;

public class FFmpegUtil {
    private static final Logger logger = LoggerFactory.getLogger(FFmpegUtil.class);
    private static final String FFMPEG_PATH = System.getenv().getOrDefault("FFMPEG_PATH", "/usr/bin/ffmpeg");

    public static boolean extractAudio(File videoFile, File audioFile, String audioFormat) {
        ProcessBuilder processBuilder = new ProcessBuilder();
        List<String> command = new ArrayList<>();
        
        command.add(FFMPEG_PATH);
        command.add("-i");
        command.add(videoFile.getAbsolutePath());
        command.add("-vn"); // No video
        command.add("-acodec");
        
        // Set codec based on format
        switch (audioFormat.toLowerCase()) {
            case "mp3":
                command.add("libmp3lame");
                command.add("-q:a");
                command.add("2"); // Quality: 0-9 (0=best, 2=high quality)
                break;
            case "wav":
                command.add("pcm_s16le");
                break;
            case "ogg":
                command.add("libvorbis");
                command.add("-q:a");
                command.add("4");
                break;
            case "m4a":
            case "mp4":
                command.add("aac");
                command.add("-b:a");
                command.add("192k");
                break;
            default:
                command.add("libmp3lame");
                command.add("-q:a");
                command.add("2");
        }
        
        command.add(audioFile.getAbsolutePath());
        command.add("-y"); // Overwrite output file
        
        processBuilder.command(command);
        processBuilder.redirectErrorStream(true);
        
        logger.info("Running FFmpeg command: {}", String.join(" ", command));
        
        try {
            Process process = processBuilder.start();
            StringBuilder output = new StringBuilder();
            
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    output.append(line).append("\n");
                    logger.debug("FFmpeg: {}", line);
                }
            }
            
            boolean completed = process.waitFor(5, TimeUnit.MINUTES);
            
            if (completed && process.exitValue() == 0) {
                logger.info("Audio extraction successful: {}", audioFile.getAbsolutePath());
                return true;
            } else {
                logger.error("FFmpeg failed with exit code: {} - Output: {}", process.exitValue(), output.toString());
                return false;
            }
        } catch (Exception e) {
            logger.error("Error during audio extraction: {}", e.getMessage(), e);
            return false;
        }
    }

    public static boolean isFFmpegAvailable() {
        try {
            ProcessBuilder processBuilder = new ProcessBuilder(FFMPEG_PATH, "-version");
            Process process = processBuilder.start();
            boolean completed = process.waitFor(3, TimeUnit.SECONDS);
            return completed && process.exitValue() == 0;
        } catch (Exception e) {
            logger.error("FFmpeg not available: {}", e.getMessage());
            return false;
        }
    }

    public static String getVideoInfo(File videoFile) {
        ProcessBuilder processBuilder = new ProcessBuilder(
            FFMPEG_PATH, "-i", videoFile.getAbsolutePath()
        );
        processBuilder.redirectErrorStream(true);
        
        try {
            Process process = processBuilder.start();
            StringBuilder output = new StringBuilder();
            
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    output.append(line).append("\n");
                }
            }
            
            process.waitFor(5, TimeUnit.SECONDS);
            return output.toString();
        } catch (Exception e) {
            logger.error("Failed to get video info: {}", e.getMessage());
            return null;
        }
    }
}