package com.videotoaudio.servlet;

import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.service.AudioExtractionService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.net.URLEncoder;

@WebServlet(name = "DownloadServlet", urlPatterns = {"/api/download"})
public class DownloadServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(DownloadServlet.class);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        String requestId = request.getParameter("requestId");
        
        logger.info("Download requested for requestId: {}", requestId);
        
        // Validate requestId
        if (requestId == null || requestId.trim().isEmpty()) {
            logger.error("Download failed: No request ID provided");
            try {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"No request ID provided\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Get extraction request
        ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
        
        if (extractionRequest == null) {
            logger.error("Download failed: Extraction request not found for ID: {}", requestId);
            try {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"Extraction request not found\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Check if extraction is complete
        if (extractionRequest.getStatus() != ExtractionRequest.Status.COMPLETED) {
            logger.error("Download failed: Audio not ready. Status: {} for ID: {}", extractionRequest.getStatus(), requestId);
            try {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"Audio not ready yet. Current status: " + extractionRequest.getStatus() + "\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Get audio file
        String audioFilePath = extractionRequest.getAudioFilePath();
        if (audioFilePath == null || audioFilePath.trim().isEmpty()) {
            logger.error("Download failed: No audio file path for ID: {}", requestId);
            try {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"Audio file path not found\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        File audioFile = new File(audioFilePath);
        
        if (!audioFile.exists() || !audioFile.isFile()) {
            logger.error("Download failed: Audio file not found at: {}", audioFilePath);
            try {
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"Audio file not found on server\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Prepare download filename
        String originalFileName = extractionRequest.getOriginalFileName();
        String baseName = originalFileName;
        int lastDot = originalFileName.lastIndexOf(".");
        if (lastDot > 0) {
            baseName = originalFileName.substring(0, lastDot);
        }
        String downloadFileName = baseName + "_audio." + extractionRequest.getAudioFormat();
        
        // Set response headers
        String mimeType = getMimeType(extractionRequest.getAudioFormat());
        response.setContentType(mimeType);
        response.setContentLengthLong(audioFile.length());
        
        // Set Content-Disposition header with proper encoding for international characters
        try {
            String encodedFileName = URLEncoder.encode(downloadFileName, "UTF-8")
                .replaceAll("\\+", "%20")
                .replaceAll("%28", "(")
                .replaceAll("%29", ")")
                .replaceAll("%5B", "[")
                .replaceAll("%5D", "]");
            response.setHeader("Content-Disposition", "attachment; filename*=UTF-8''" + encodedFileName);
        } catch (Exception e) {
            // Fallback to simple filename if encoding fails
            response.setHeader("Content-Disposition", "attachment; filename=\"" + downloadFileName.replaceAll("[^a-zA-Z0-9.-]", "_") + "\"");
        }
        
        // Set CORS headers
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, HEAD, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        // Stream the file to client
        try (FileInputStream fileInputStream = new FileInputStream(audioFile);
             OutputStream outputStream = response.getOutputStream()) {
            
            byte[] buffer = new byte[8192];
            int bytesRead;
            long totalBytes = 0;
            
            while ((bytesRead = fileInputStream.read(buffer)) != -1) {
                outputStream.write(buffer, 0, bytesRead);
                totalBytes += bytesRead;
            }
            outputStream.flush();
            
            // Update status to downloaded
            extractionRequest.setStatus(ExtractionRequest.Status.DOWNLOADED);
            logger.info("Download completed successfully: {} ({} bytes) - Request ID: {}", 
                downloadFileName, totalBytes, requestId);
            
        } catch (Exception e) {
            logger.error("Download failed while streaming file for request {}: {}", requestId, e.getMessage(), e);
            // Don't send error response here as headers may already be sent
        }
    }
    
    @Override
    protected void doHead(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        String requestId = request.getParameter("requestId");
        
        logger.info("HEAD request received for requestId: {}", requestId);
        
        // Validate requestId
        if (requestId == null || requestId.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        
        // Get extraction request
        ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
        
        if (extractionRequest == null) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        
        // Check if extraction is complete
        if (extractionRequest.getStatus() != ExtractionRequest.Status.COMPLETED) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        
        // Get audio file
        String audioFilePath = extractionRequest.getAudioFilePath();
        if (audioFilePath == null || audioFilePath.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        
        File audioFile = new File(audioFilePath);
        
        if (!audioFile.exists() || !audioFile.isFile()) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        
        // Return success with file info
        response.setStatus(HttpServletResponse.SC_OK);
        response.setContentType(getMimeType(extractionRequest.getAudioFormat()));
        response.setContentLengthLong(audioFile.length());
        
        // Set CORS headers
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, HEAD, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        logger.info("HEAD request successful for requestId: {}, file size: {} bytes", requestId, audioFile.length());
    }
    
    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, HEAD, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        response.setStatus(HttpServletResponse.SC_OK);
    }
    
    private String getMimeType(String format) {
        if (format == null) {
            return "application/octet-stream";
        }
        
        switch (format.toLowerCase()) {
            case "mp3":
                return "audio/mpeg";
            case "wav":
                return "audio/wav";
            case "ogg":
                return "audio/ogg";
            case "m4a":
                return "audio/mp4";
            case "flac":
                return "audio/flac";
            case "aac":
                return "audio/aac";
            case "webm":
                return "audio/webm";
            default:
                return "application/octet-stream";
        }
    }
}