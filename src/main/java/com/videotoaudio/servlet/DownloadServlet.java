package com.videotoaudio.servlet;

import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.service.AudioExtractionService;
import com.videotoaudio.util.FileUtil;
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

@WebServlet("/api/download")
public class DownloadServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(DownloadServlet.class);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        String requestId = request.getParameter("requestId");
        
        if (requestId == null || requestId.trim().isEmpty()) {
            try {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No request ID provided");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
        
        if (extractionRequest == null || extractionRequest.getStatus() != ExtractionRequest.Status.COMPLETED) {
            try {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Audio file not ready for download");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        File audioFile = new File(extractionRequest.getAudioFilePath());
        
        if (!audioFile.exists()) {
            try {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Audio file not found");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        String downloadFileName = extractionRequest.getOriginalFileName().replaceFirst("[.][^.]+$", "") + 
                                 "_audio." + extractionRequest.getAudioFormat();
        
        response.setContentType(getMimeType(extractionRequest.getAudioFormat()));
        response.setContentLengthLong((int) audioFile.length());
        response.setHeader("Content-Disposition", "attachment; filename=\"" + downloadFileName + "\"");
        
        try (FileInputStream fileInputStream = new FileInputStream(audioFile);
             OutputStream outputStream = response.getOutputStream()) {
            
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = fileInputStream.read(buffer)) != -1) {
                outputStream.write(buffer, 0, bytesRead);
            }
            outputStream.flush();
            
            extractionRequest.setStatus(ExtractionRequest.Status.DOWNLOADED);
            logger.info("File downloaded: {} - Request: {}", downloadFileName, requestId);
            
        } catch (Exception e) {
            logger.error("Download failed: {}", e.getMessage(), e);
            try {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Download failed");
            } catch (Exception ex) {
                logger.error("Error sending error response: {}", ex.getMessage());
            }
        }
    }
    
    private String getMimeType(String format) {
        switch (format.toLowerCase()) {
            case "mp3": return "audio/mpeg";
            case "wav": return "audio/wav";
            case "ogg": return "audio/ogg";
            case "m4a": return "audio/mp4";
            case "flac": return "audio/flac";
            default: return "application/octet-stream";
        }
    }
}