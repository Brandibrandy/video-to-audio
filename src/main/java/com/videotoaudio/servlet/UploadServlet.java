package com.videotoaudio.servlet;

import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.service.AudioExtractionService;
import com.videotoaudio.util.FileUtil;
import com.videotoaudio.util.JsonUtil;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/upload")
public class UploadServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(UploadServlet.class);
    private static final long MAX_FILE_SIZE = 1024 * 1024 * 1024; // 1GB
    private static final int MAX_MEMORY_SIZE = 1024 * 1024 * 10; // 10MB

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException {
        HttpSession session = request.getSession();
        
        // Set CORS headers
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        if (!ServletFileUpload.isMultipartContent(request)) {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No multipart content");
            return;
        }

        DiskFileItemFactory factory = new DiskFileItemFactory();
        factory.setSizeThreshold(MAX_MEMORY_SIZE);
        factory.setRepository(new File(FileUtil.getTempDir()));
        
        ServletFileUpload upload = new ServletFileUpload(factory);
        upload.setSizeMax(MAX_FILE_SIZE);
        
        try {
            List<FileItem> formItems = upload.parseRequest(request);
            String audioFormat = "mp3";
            FileItem videoFileItem = null;
            
            for (FileItem item : formItems) {
                if (item.isFormField()) {
                    if (item.getFieldName().equals("audioFormat")) {
                        audioFormat = item.getString();
                        logger.info("Audio format selected: {}", audioFormat);
                    }
                } else if (!item.isFormField() && item.getFieldName().equals("videoFile")) {
                    videoFileItem = item;
                }
            }
            
            if (videoFileItem == null) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No video file found");
                return;
            }
            
            String fileName = new File(videoFileItem.getName()).getName();
            
            if (!FileUtil.isVideoFile(fileName)) {
                JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "Invalid video file format");
                return;
            }
            
            String uniqueFileName = FileUtil.generateUniqueFileName(fileName);
            File uploadedFile = new File(FileUtil.getUploadDir(), uniqueFileName);
            videoFileItem.write(uploadedFile);
            
            // Create extraction request
            ExtractionRequest extractionRequest = new ExtractionRequest();
            extractionRequest.setSessionId(session.getId());
            extractionRequest.setOriginalFileName(fileName);
            extractionRequest.setVideoFilePath(uploadedFile.getAbsolutePath());
            extractionRequest.setVideoSize(uploadedFile.length());
            extractionRequest.setAudioFormat(audioFormat);
            extractionRequest.setStatus(ExtractionRequest.Status.UPLOADED);
            extractionRequest.setProgress(0);
            
            // Save request
            AudioExtractionService.saveRequest(extractionRequest);
            
            // Store in session
            session.setAttribute("currentRequestId", extractionRequest.getId());
            
            logger.info("Video file uploaded successfully: {} - Request ID: {} (waiting for extraction)", 
                fileName, extractionRequest.getId());
            
            // Create response map
            Map<String, Object> responseData = new HashMap<>();
            responseData.put("id", extractionRequest.getId());
            responseData.put("status", extractionRequest.getStatus().toString());
            responseData.put("originalFileName", extractionRequest.getOriginalFileName());
            responseData.put("videoSize", extractionRequest.getVideoSize());
            responseData.put("audioFormat", extractionRequest.getAudioFormat());
            responseData.put("uploadTime", extractionRequest.getUploadTime().getTime());
            
            // Send success response
            JsonUtil.sendSuccessResponse(response, responseData);
            
        } catch (Exception e) {
            logger.error("Upload failed: {}", e.getMessage(), e);
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Upload failed: " + e.getMessage());
        }
    }
    
    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response) {
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST, OPTIONS");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        response.setStatus(HttpServletResponse.SC_OK);
    }
}