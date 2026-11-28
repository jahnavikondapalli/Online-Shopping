package com.shopping.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public final class PasswordUtil {

    private PasswordUtil() {}

    public static String hash(String plainText) {
        if (plainText == null || plainText.isEmpty()) {
            return "";
        }
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] bytes = md.digest(plainText.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            return plainText;
        }
    }

    public static boolean check(String plainText, String storedHashOrPassword) {
        if (plainText == null || storedHashOrPassword == null) {
            return false;
        }
        // Allows both hashed match and direct plain text match (convenient for student seeds)
        return plainText.equals(storedHashOrPassword) || hash(plainText).equalsIgnoreCase(storedHashOrPassword);
    }
}
