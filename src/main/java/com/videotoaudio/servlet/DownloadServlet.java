package com.videotoaudio.servlet;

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
import java.net.URLDecoder;
import java.net.URLEncoder;

@WebServlet(name = "DownloadServlet", urlPatterns = {"/api/download/*"})
public class DownloadServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(DownloadServlet.class);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        // Get filename from URL path: /api/download/audio_file_name.mp3
        String pathInfo = request.getPathInfo();
        
        logger.info("Download requested for path: {}", pathInfo);
        
        // Validate path
        if (pathInfo == null || pathInfo.equals("/") || pathInfo.trim().isEmpty()) {
            try {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"success\":false,\"error\":\"No filename provided\"}");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Extract filename (remove leading slash)
        String fileName = pathInfo.substring(1);
        
        // Decode URL encoded filename
        try {
            fileName = URLDecoder.decode(fileName, "UTF-8");
        } catch (Exception e) {
            logger.error("Failed to decode filename: {}", e.getMessage());
        }
        
        logger.info("Looking for file: {}", fileName);
        
        // Security: Prevent directory traversal attacks
        if (fileName.contains("..") || fileName.contains("/") || fileName.contains("\\")) {
            logger.error("Invalid filename detected: {}", fileName);
            try {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("Invalid filename");
            } catch (Exception e) {
                logger.error("Error sending error response: {}", e.getMessage());
            }
            return;
        }
        
        // Get audio file from output directory
        File audioFile = new File(FileUtil.getOutputDir(), fileName);
        
        if (!audioFile.exists() || !audioFile.isFile()) {
            logger.error("Download failed: Audio file not found at: {}", audioFile.getAbsolutePath());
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
        
        // Determine MIME type from file extension
        String mimeType = getMimeType(fileName);
        response.setContentType(mimeType);
        response.setContentLengthLong(audioFile.length());
        
        // Set Content-Disposition header for download
        try {
            String encodedFileName = URLEncoder.encode(fileName, "UTF-8")
                .replaceAll("\\+", "%20")
                .replaceAll("%28", "(")
                .replaceAll("%29", ")")
                .replaceAll("%5B", "[")
                .replaceAll("%5D", "]");
            response.setHeader("Content-Disposition", "attachment; filename*=UTF-8''" + encodedFileName);
        } catch (Exception e) {
            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName.replaceAll("[^a-zA-Z0-9.-]", "_") + "\"");
        }
        
        // Set CORS headers
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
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
            
            logger.info("Download completed successfully: {} ({} bytes)", fileName, totalBytes);
            
        } catch (Exception e) {
            logger.error("Download failed while streaming file {}: {}", fileName, e.getMessage(), e);
        }
    }
    
    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "GET, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        response.setStatus(HttpServletResponse.SC_OK);
    }
    
    private String getMimeType(String fileName) {
        if (fileName == null) {
            return "application/octet-stream";
        }
        
        String extension = "";
        int lastDot = fileName.lastIndexOf(".");
        if (lastDot > 0) {
            extension = fileName.substring(lastDot + 1).toLowerCase();
        }
        
        switch (extension) {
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