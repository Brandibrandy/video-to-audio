package com.videotoaudio.servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.google.gson.JsonObject;
import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.service.AudioExtractionService;
import com.videotoaudio.service.FormatDetectorService;
import com.videotoaudio.util.JsonUtil;

@WebServlet("/api/extract")
public class ExtractServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(ExtractServlet.class);

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        HttpSession session = request.getSession();
        
        try {
            // Get request parameters
            String requestId = request.getParameter("requestId");
            String audioFormat = request.getParameter("audioFormat");
            
            if (requestId == null || requestId.trim().isEmpty()) {
                requestId = (String) session.getAttribute("currentRequestId");
            }
            
            if (requestId == null) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No request ID provided");
                return;
            }
            
            // Get the extraction request
            ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
            
            if (extractionRequest == null) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_NOT_FOUND, "Extraction request not found");
                return;
            }
            
            // Check if already extracting or completed
            if (extractionRequest.getStatus() == ExtractionRequest.Status.EXTRACTING) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_CONFLICT, "Extraction already in progress");
                return;
            }
            
            if (extractionRequest.getStatus() == ExtractionRequest.Status.COMPLETED) {
                // Return download URL if already completed
                JsonObject completedResponse = new JsonObject();
                completedResponse.addProperty("success", true);
                completedResponse.addProperty("status", "COMPLETED");
                completedResponse.addProperty("requestId", extractionRequest.getId());
                
                // Generate download URL
                String audioFileName = new File(extractionRequest.getAudioFilePath()).getName();
                String downloadUrl = request.getContextPath() + "/api/download/" + audioFileName;
                completedResponse.addProperty("downloadUrl", downloadUrl);
                completedResponse.addProperty("fileName", audioFileName);
                completedResponse.addProperty("fileSize", extractionRequest.getAudioSize());
                
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write(completedResponse.toString());
                return;
            }
            
            // Validate video file exists
            File videoFile = new File(extractionRequest.getVideoFilePath());
            if (!videoFile.exists()) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_NOT_FOUND, "Video file not found");
                return;
            }
            
            // Update audio format if provided
            if (audioFormat != null && !audioFormat.trim().isEmpty()) {
                if (FormatDetectorService.isAudioFormatSupported(audioFormat)) {
                    extractionRequest.setAudioFormat(audioFormat);
                } else {
                    JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "Unsupported audio format: " + audioFormat);
                    return;
                }
            } else {
                // Auto-detect recommended format
                String recommendedFormat = FormatDetectorService.getRecommendedAudioFormat(videoFile);
                extractionRequest.setAudioFormat(recommendedFormat);
            }
            
            // Start extraction
            AudioExtractionService.startExtraction(extractionRequest);
            
            logger.info("Extraction started for request: {} - Format: {}", requestId, extractionRequest.getAudioFormat());
            
            // Return immediate response with extraction started status
            JsonObject startedResponse = new JsonObject();
            startedResponse.addProperty("success", true);
            startedResponse.addProperty("status", "EXTRACTING");
            startedResponse.addProperty("requestId", extractionRequest.getId());
            startedResponse.addProperty("message", "Extraction started");
            
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(startedResponse.toString());
            
        } catch (IOException | RuntimeException e) {
            logger.error("Extraction failed to start: {}", e.getMessage(), e);
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                "Failed to start extraction: " + e.getMessage());
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        HttpSession session = request.getSession();
        String requestId = (String) session.getAttribute("currentRequestId");
        
        if (requestId == null) {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No active extraction request");
            return;
        }
        
        ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
        
        if (extractionRequest == null) {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_NOT_FOUND, "No extraction found");
            return;
        }
        
        // Return format recommendations
        File videoFile = new File(extractionRequest.getVideoFilePath());
        if (videoFile.exists()) {
            String recommendedFormat = FormatDetectorService.getRecommendedAudioFormat(videoFile);
            extractionRequest.setAudioFormat(recommendedFormat);
        }
        
        JsonUtil.sendSuccessResponse(response, extractionRequest);
    }
}