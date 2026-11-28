package com.shopping.util;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

public final class WebUtil {

    private WebUtil() {}

    public static int parseInt(String val, int defaultVal) {
        if (val == null || val.trim().isEmpty()) {
            return defaultVal;
        }
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return defaultVal;
        }
    }

    public static double parseDouble(String val, double defaultVal) {
        if (val == null || val.trim().isEmpty()) {
            return defaultVal;
        }
        try {
            return Double.parseDouble(val.trim());
        } catch (NumberFormatException e) {
            return defaultVal;
        }
    }

    public static void redirectSuccess(HttpServletRequest req, HttpServletResponse resp, String path, String message)
            throws IOException {
        String enc = URLEncoder.encode(message, StandardCharsets.UTF_8);
        String sep = path.contains("?") ? "&" : "?";
        resp.sendRedirect(req.getContextPath() + path + sep + "msg=" + enc);
    }

    public static void redirectError(HttpServletRequest req, HttpServletResponse resp, String path, String error)
            throws IOException {
        String enc = URLEncoder.encode(error, StandardCharsets.UTF_8);
        String sep = path.contains("?") ? "&" : "?";
        resp.sendRedirect(req.getContextPath() + path + sep + "error=" + enc);
    }

    public static String formatCurrency(double amount) {
        return String.format("%,.2f", amount);
    }
}
