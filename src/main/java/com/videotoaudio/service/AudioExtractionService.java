package com.videotoaudio.service;

import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.util.FFmpegUtil;
import com.videotoaudio.util.FileUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.File;
import java.util.Date;
import java.util.concurrent.ConcurrentHashMap;

public class AudioExtractionService {
    private static final Logger logger = LoggerFactory.getLogger(AudioExtractionService.class);
    private static final ConcurrentHashMap<String, ExtractionRequest> extractionRequests = new ConcurrentHashMap<>();

    // Save request without starting extraction
    public static void saveRequest(ExtractionRequest request) {
        extractionRequests.put(request.getId(), request);
        logger.info("Saved extraction request: {} - Status: {}", request.getId(), request.getStatus());
    }

    // Start extraction for an existing request
    public static void startExtraction(ExtractionRequest request) {
        // Update status and store
        request.setStatus(ExtractionRequest.Status.EXTRACTING);
        request.setExtractionStartTime(new Date());
        extractionRequests.put(request.getId(), request);
        
        // Start async extraction thread
        Thread extractionThread = new Thread(() -> {
            try {
                performExtraction(request);
            } catch (Exception e) {
                logger.error("Extraction thread error for request {}: {}", request.getId(), e.getMessage(), e);
                request.setStatus(ExtractionRequest.Status.FAILED);
                request.setErrorMessage("Extraction error: " + e.getMessage());
            }
        });
        
        extractionThread.start();
        logger.info("Started extraction thread for request: {}", request.getId());
    }
    
    // Actual extraction logic
    private static void performExtraction(ExtractionRequest request) {
        try {
            request.setProgress(10);
            
            File videoFile = new File(request.getVideoFilePath());
            if (!videoFile.exists()) {
                throw new Exception("Video file not found: " + request.getVideoFilePath());
            }
            
            request.setProgress(30);
            logger.info("Starting audio extraction for request: {} - File: {} - Format: {}", 
                request.getId(), request.getOriginalFileName(), request.getAudioFormat());
            
            // Generate output filename
            String outputFileName = FileUtil.generateOutputFileName(
                request.getOriginalFileName(), 
                request.getAudioFormat()
            );
            
            File audioFile = new File(FileUtil.getOutputDir(), outputFileName);
            request.setAudioFilePath(audioFile.getAbsolutePath());
            
            request.setProgress(50);
            
            // Execute FFmpeg extraction
            boolean success = FFmpegUtil.extractAudio(videoFile, audioFile, request.getAudioFormat());
            
            if (success && audioFile.exists() && audioFile.length() > 0) {
                request.setStatus(ExtractionRequest.Status.COMPLETED);
                request.setAudioSize(audioFile.length());
                request.setExtractionEndTime(new Date());
                request.setProgress(100);
                logger.info("Extraction completed for request: {} - Audio size: {} bytes", 
                    request.getId(), audioFile.length());
            } else {
                throw new Exception("FFmpeg extraction failed - no audio file created");
            }
            
        } catch (Exception e) {
            request.setStatus(ExtractionRequest.Status.FAILED);
            request.setErrorMessage(e.getMessage());
            request.setProgress(0);
            logger.error("Extraction failed for request {}: {}", request.getId(), e.getMessage(), e);
        }
        
        // Update the stored request
        extractionRequests.put(request.getId(), request);
    }

    // Get extraction status
    public static ExtractionRequest getExtractionStatus(String requestId) {
        return extractionRequests.get(requestId);
    }

    // Clean up files for a request
    public static void cleanupRequest(String requestId) {
        ExtractionRequest request = extractionRequests.get(requestId);
        if (request != null) {
            // Delete video file
            if (request.getVideoFilePath() != null) {
                FileUtil.deleteFile(new File(request.getVideoFilePath()));
                logger.info("Deleted video file for request: {}", requestId);
            }
            
            // Delete audio file
            if (request.getAudioFilePath() != null) {
                FileUtil.deleteFile(new File(request.getAudioFilePath()));
                logger.info("Deleted audio file for request: {}", requestId);
            }
            
            request.setStatus(ExtractionRequest.Status.CLEANED);
            extractionRequests.remove(requestId);
            logger.info("Cleaned up request: {}", requestId);
        }
    }

    // Get all active requests (for admin/monitoring)
    public static ConcurrentHashMap<String, ExtractionRequest> getAllRequests() {
        return extractionRequests;
    }
    
    // Clean up old requests (scheduled job)
    public static void cleanupOldRequests(int hoursOld) {
        long cutoffTime = System.currentTimeMillis() - (hoursOld * 60 * 60 * 1000);
        
        extractionRequests.forEach((id, request) -> {
            if (request.getUploadTime().getTime() < cutoffTime) {
                cleanupRequest(id);
                logger.info("Auto-cleaned old request: {}", id);
            }
        });
    }
}