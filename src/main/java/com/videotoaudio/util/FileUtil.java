package com.videotoaudio.util;

import org.apache.commons.io.FileUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

public class FileUtil {
    private static final Logger logger = LoggerFactory.getLogger(FileUtil.class);
    private static final String BASE_PATH = System.getenv().getOrDefault("VIDEO_AUDIO_BASE_PATH", "/data/videotoaudio");
    private static final String UPLOAD_DIR = BASE_PATH + "/uploads";
    private static final String OUTPUT_DIR = BASE_PATH + "/outputs";
    private static final String TEMP_DIR = BASE_PATH + "/temp";

    static {
        createDirectories();
    }

    private static void createDirectories() {
        try {
            Files.createDirectories(Paths.get(UPLOAD_DIR));
            Files.createDirectories(Paths.get(OUTPUT_DIR));
            Files.createDirectories(Paths.get(TEMP_DIR));
            logger.info("Directories created successfully: {}", BASE_PATH);
        } catch (IOException e) {
            logger.error("Failed to create directories: {}", e.getMessage());
        }
    }

    public static String getUploadDir() {
        return UPLOAD_DIR;
    }

    public static String getOutputDir() {
        return OUTPUT_DIR;
    }

    public static String getTempDir() {
        return TEMP_DIR;
    }

    public static String generateUniqueFileName(String originalFileName) {
        String extension = "";
        int lastDot = originalFileName.lastIndexOf(".");
        if (lastDot > 0) {
            extension = originalFileName.substring(lastDot);
        }
        return UUID.randomUUID().toString() + extension;
    }

    public static String generateOutputFileName(String originalFileName, String audioFormat) {
        String baseName = originalFileName.substring(0, originalFileName.lastIndexOf("."));
        return baseName + "_audio_" + System.currentTimeMillis() + "." + audioFormat;
    }

    public static boolean deleteFile(File file) {
        if (file != null && file.exists()) {
            try {
                FileUtils.forceDelete(file);
                logger.info("Deleted file: {}", file.getAbsolutePath());
                return true;
            } catch (IOException e) {
                logger.error("Failed to delete file: {}", file.getAbsolutePath(), e);
            }
        }
        return false;
    }

    public static void deleteDirectory(File directory) throws IOException {
        if (directory != null && directory.exists()) {
            FileUtils.deleteDirectory(directory);
            logger.info("Deleted directory: {}", directory.getAbsolutePath());
        }
    }

    public static long getFileSize(File file) {
        if (file != null && file.exists()) {
            return file.length();
        }
        return 0;
    }

    public static String getFileExtension(String fileName) {
        int lastDot = fileName.lastIndexOf(".");
        if (lastDot > 0) {
            return fileName.substring(lastDot + 1).toLowerCase();
        }
        return "";
    }

    public static boolean isVideoFile(String fileName) {
        String extension = getFileExtension(fileName);
        String[] videoExtensions = {"mp4", "avi", "mov", "mkv", "webm", "flv", "wmv", "m4v", "mpg", "mpeg"};
        for (String ext : videoExtensions) {
            if (ext.equals(extension)) {
                return true;
            }
        }
        return false;
    }
}