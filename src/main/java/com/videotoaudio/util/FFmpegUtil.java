package com.videotoaudio.util;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import java.util.function.IntConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class FFmpegUtil {
    private static final Logger logger = LoggerFactory.getLogger(FFmpegUtil.class);
    private static final String FFMPEG_PATH = System.getenv().getOrDefault("FFMPEG_PATH", "/usr/bin/ffmpeg");
    private static final Pattern DURATION_PATTERN = Pattern.compile("Duration:\\s*(\\d+):(\\d+):(\\d+(?:\\.\\d+)?)");

    public static boolean extractAudio(File videoFile, File audioFile, String audioFormat) {
        return extractAudio(videoFile, audioFile, audioFormat, progress -> { });
    }

    public static boolean extractAudio(File videoFile, File audioFile, String audioFormat, IntConsumer progressListener) {
        List<String> command = new ArrayList<>();
        if (audioFormat == null) {
            throw new IllegalArgumentException("Audio format is required");
        }
        if (progressListener == null) {
            throw new IllegalArgumentException("Progress listener is required");
        }

        command.add(FFMPEG_PATH);
        command.add("-nostdin");
        command.add("-progress");
        command.add("pipe:1");
        command.add("-stats_period");
        command.add("0.25");
        command.add("-nostats");
        command.add("-y");
        command.add("-i");
        command.add(videoFile.getAbsolutePath());
        command.add("-map");
        command.add("0:a:0");
        command.add("-vn"); // No video
        command.add("-acodec");
        
        // Set codec based on format
        switch (audioFormat.toLowerCase(Locale.ROOT)) {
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
            case "flac":
                command.add("flac");
                break;
            default:
                throw new IllegalArgumentException("Unsupported audio format: " + audioFormat);
        }
        
        command.add(audioFile.getAbsolutePath());
        
        ProcessBuilder processBuilder = new ProcessBuilder();
        Process process = null;
        processBuilder.command(command);
        processBuilder.redirectErrorStream(true);
        
        logger.info("Running FFmpeg command: {}", String.join(" ", command));
        
        try {
            process = processBuilder.start();
            StringBuilder output = new StringBuilder();
            double[] durationSeconds = {0};
            int[] lastReportedProgress = {-1};

            final Process runningProcess = process;
            Thread outputReader = new Thread(() -> {
                try (BufferedReader reader = new BufferedReader(new InputStreamReader(runningProcess.getInputStream()))) {
                    String line;
                    while ((line = reader.readLine()) != null) {
                        output.append(line).append("\n");
                        logger.debug("FFmpeg: {}", line);

                        Matcher durationMatcher = DURATION_PATTERN.matcher(line);
                        if (durationMatcher.find()) {
                            durationSeconds[0] = Integer.parseInt(durationMatcher.group(1)) * 3600d
                                + Integer.parseInt(durationMatcher.group(2)) * 60d
                                + Double.parseDouble(durationMatcher.group(3));
                            continue;
                        }

                        if (durationSeconds[0] > 0 && line.startsWith("out_time_ms=")) {
                            try {
                                long processedMicroseconds = Long.parseLong(line.substring("out_time_ms=".length()));
                                int progress = (int) Math.min(99,
                                    Math.max(0, Math.floor(processedMicroseconds / (durationSeconds[0] * 10000d))));
                                if (progress > lastReportedProgress[0]) {
                                    lastReportedProgress[0] = progress;
                                    progressListener.accept(progress);
                                }
                            } catch (NumberFormatException e) {
                                logger.debug("Ignoring invalid FFmpeg progress value: {}", line);
                            }
                        }
                    }
                } catch (IOException e) {
                    logger.warn("Could not read FFmpeg output: {}", e.getMessage());
                }
            }, "ffmpeg-output-reader");
            outputReader.setDaemon(true);
            outputReader.start();

            boolean completed = process.waitFor(5, TimeUnit.MINUTES);
            if (!completed) {
                process.destroyForcibly();
                process.waitFor();
                logger.error("FFmpeg timed out after five minutes for: {}", videoFile.getName());
                return false;
            }

            outputReader.join(TimeUnit.SECONDS.toMillis(5));
            if (process.exitValue() == 0) {
                logger.info("Audio extraction successful: {}", audioFile.getAbsolutePath());
                return true;
            } else {
                logger.error("FFmpeg failed with exit code: {} - Output: {}", process.exitValue(), output);
                return false;
            }
        } catch (InterruptedException e) {
            if (process != null) process.destroyForcibly();
            Thread.currentThread().interrupt();
            logger.warn("FFmpeg extraction was interrupted for: {}", videoFile.getName());
            return false;
        } catch (IOException | SecurityException e) {
            logger.error("Error during audio extraction: {}", e.getMessage(), e);
            return false;
        }
    }

    public static boolean isFFmpegAvailable() {
        Process process = null;
        try {
            ProcessBuilder processBuilder = new ProcessBuilder(FFMPEG_PATH, "-version");
            process = processBuilder.start();
            boolean completed = process.waitFor(3, TimeUnit.SECONDS);
            if (!completed) {
                process.destroyForcibly();
                process.waitFor();
                logger.error("FFmpeg availability check timed out");
                return false;
            }
            return process.exitValue() == 0;
        } catch (IOException | SecurityException e) {
            logger.error("FFmpeg not available: {}", e.getMessage());
            return false;
        } catch (InterruptedException e) {
            if (process != null) process.destroyForcibly();
            Thread.currentThread().interrupt();
            logger.warn("FFmpeg availability check was interrupted");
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
        } catch (IOException | SecurityException e) {
            logger.error("Failed to get video info: {}", e.getMessage());
            return null;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            logger.error("Failed to get video info: {}", e.getMessage());
            return null;
        }
    }
}