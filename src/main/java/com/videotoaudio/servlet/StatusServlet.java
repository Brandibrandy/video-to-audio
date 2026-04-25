package com.videotoaudio.servlet;

import com.videotoaudio.model.ExtractionRequest;
import com.videotoaudio.service.AudioExtractionService;
import com.videotoaudio.util.JsonUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/api/status")
public class StatusServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(StatusServlet.class);

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String requestId = request.getParameter("requestId");
        HttpSession session = request.getSession();
        
        if (requestId == null || requestId.trim().isEmpty()) {
            requestId = (String) session.getAttribute("currentRequestId");
        }
        
        if (requestId == null) {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No request ID provided");
            return;
        }
        
        ExtractionRequest extractionRequest = AudioExtractionService.getExtractionStatus(requestId);
        
        if (extractionRequest == null) {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_NOT_FOUND, "Request not found");
            return;
        }
        
        JsonUtil.sendSuccessResponse(response, extractionRequest);
        logger.debug("Status checked for request: {} - Status: {}", requestId, extractionRequest.getStatus());
    }
}