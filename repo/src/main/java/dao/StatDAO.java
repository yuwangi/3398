package dao;

import util.DBUtil;
import util.LoggerUtil;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;

public class StatDAO {
    public Map<String, Object> getDashboardStats() {
        Map<String, Object> stats = new HashMap<>();
        
        String sqlStudents = "SELECT COUNT(*) FROM student";
        String sqlDepts = "SELECT COUNT(*) FROM department";
        String sqlCourses = "SELECT COUNT(DISTINCT Cno) FROM grade";
        String sqlAvgScore = "SELECT AVG(Score) FROM grade";
        
        try (Connection conn = DBUtil.getConnection()) {
            // Student Count
            try (PreparedStatement ps = conn.prepareStatement(sqlStudents);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) stats.put("studentCount", rs.getInt(1));
            }
            
            // Dept Count
            try (PreparedStatement ps = conn.prepareStatement(sqlDepts);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) stats.put("deptCount", rs.getInt(1));
            }
            
            // Course Count (from grades)
            try (PreparedStatement ps = conn.prepareStatement(sqlCourses);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) stats.put("courseCount", rs.getInt(1));
            }
            
            // Average Score
            try (PreparedStatement ps = conn.prepareStatement(sqlAvgScore);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) stats.put("avgScore", Math.round(rs.getDouble(1) * 10.0) / 10.0);
            }
            
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in StatDAO", e);
        }
        
        return stats;
    }
}
