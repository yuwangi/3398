package util;

import dao.LogDAO;
import java.io.PrintWriter;
import java.io.StringWriter;

public class LoggerUtil {
    private static final LogDAO logDAO = new LogDAO();

    public static void info(String message) {
        log("INFO", message, null, null);
    }

    public static void warn(String message) {
        log("WARN", message, null, null);
    }

    public static void error(String message, Throwable t) {
        error(message, t, null);
    }

    public static void error(String message, Throwable t, String uri) {
        String stackTrace = null;
        if (t != null) {
            StringWriter sw = new StringWriter();
            t.printStackTrace(new PrintWriter(sw));
            stackTrace = sw.toString();
        }
        log("ERROR", message, stackTrace, uri);
    }

    private static void log(String level, String message, String stackTrace, String uri) {
        // Log to console
        System.out.printf("[%s] %s %s%n", level, message, uri != null ? "(" + uri + ")" : "");
        if (stackTrace != null) {
            System.err.println(stackTrace);
        }

        // Persist to database
        new Thread(() -> {
            try {
                logDAO.addLog(level, message, stackTrace, uri);
            } catch (Exception e) {
                System.err.println("Failed to persist log: " + e.getMessage());
            }
        }).start();
    }
}
