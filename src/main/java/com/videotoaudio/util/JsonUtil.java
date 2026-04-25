package com.videotoaudio.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

public class JsonUtil {
    private static final Logger logger = LoggerFactory.getLogger(JsonUtil.class);
    private static final Gson gson = new GsonBuilder().setPrettyPrinting().create();

    public static void sendJsonResponse(HttpServletResponse response, int statusCode, Object data) {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setStatus(statusCode);
        
        try (PrintWriter out = response.getWriter()) {
            String json = gson.toJson(data);
            out.print(json);
            out.flush();
            logger.debug("JSON response sent: {}", json);
        } catch (IOException e) {
            logger.error("Failed to send JSON response: {}", e.getMessage());
        }
    }

    public static void sendErrorResponse(HttpServletResponse response, int statusCode, String message) {
        Map<String, Object> errorResponse = new HashMap<>();
        errorResponse.put("success", false);
        errorResponse.put("error", message);
        sendJsonResponse(response, statusCode, errorResponse);
    }

    public static void sendSuccessResponse(HttpServletResponse response, Object data) {
        Map<String, Object> successResponse = new HashMap<>();
        successResponse.put("success", true);
        successResponse.put("data", data);
        sendJsonResponse(response, HttpServletResponse.SC_OK, successResponse);
    }

    public static String toJson(Object object) {
        return gson.toJson(object);
    }

    public static <T> T fromJson(String json, Class<T> classOfT) {
        return gson.fromJson(json, classOfT);
    }
}