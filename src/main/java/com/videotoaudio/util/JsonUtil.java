package com.videotoaudio.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

public class JsonUtil {
    private static final Logger logger = LoggerFactory.getLogger(JsonUtil.class);
    private static final Gson gson = new GsonBuilder().setPrettyPrinting().create();

    public static void sendJsonResponse(HttpServletResponse response, int statusCode, Object data) {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.setStatus(statusCode);
        
        try (PrintWriter out = response.getWriter()) {
            out.print(gson.toJson(data));
            out.flush();
        } catch (IOException e) {
            logger.error("Failed to send JSON response: {}", e.getMessage());
        }
    }

    public static void sendErrorResponse(HttpServletResponse response, int statusCode, String message) {
        JsonObject json = new JsonObject();
        json.addProperty("success", false);
        json.addProperty("error", message);
        sendJsonResponse(response, statusCode, json);
    }

    public static void sendSuccessResponse(HttpServletResponse response, Object data) {
        JsonObject json = new JsonObject();
        json.addProperty("success", true);
        if (data != null) {
            if (data instanceof JsonObject) {
                json.add("data", (JsonObject) data);
            } else {
                json.addProperty("data", gson.toJson(data));
            }
        }
        sendJsonResponse(response, HttpServletResponse.SC_OK, json);
    }

    public static String toJson(Object object) {
        return gson.toJson(object);
    }

    public static <T> T fromJson(String json, Class<T> classOfT) {
        return gson.fromJson(json, classOfT);
    }
}