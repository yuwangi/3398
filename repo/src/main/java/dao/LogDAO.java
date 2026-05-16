package dao;

import util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LogDAO {
    public void addLog(String level, String message, String stackTrace, String uri) {
        String sql = "INSERT INTO system_logs (level, message, stack_trace, uri) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, level);
            ps.setString(2, message);
            ps.setString(3, stackTrace);
            ps.setString(4, uri);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Object[]> getAllLogs() {
        List<Object[]> list = new ArrayList<>();
        String sql = "SELECT * FROM system_logs ORDER BY created_at DESC LIMIT 100";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Object[]{
                    rs.getInt("id"),
                    rs.getString("level"),
                    rs.getString("message"),
                    rs.getString("stack_trace"),
                    rs.getString("uri"),
                    rs.getTimestamp("created_at")
                });
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void clearLogs() {
        String sql = "TRUNCATE TABLE system_logs";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement()) {
            stmt.executeUpdate(sql);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
