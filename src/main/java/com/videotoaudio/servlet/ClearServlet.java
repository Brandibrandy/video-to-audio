package com.videotoaudio.servlet;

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

@WebServlet("/api/clear")
public class ClearServlet extends HttpServlet {
    private static final Logger logger = LoggerFactory.getLogger(ClearServlet.class);

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String requestId = request.getParameter("requestId");
        HttpSession session = request.getSession();
        
        if (requestId == null || requestId.trim().isEmpty()) {
            requestId = (String) session.getAttribute("currentRequestId");
        }
        
        if (requestId != null) {
            AudioExtractionService.cleanupRequest(requestId);
            session.removeAttribute("currentRequestId");
            JsonUtil.sendSuccessResponse(response, "Cleaned up successfully");
            logger.info("Cleaned up request: {}", requestId);
        } else {
            JsonUtil.sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST, "No request ID provided");
        }
    }
}