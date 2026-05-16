package dao;

import model.Grade;
import util.DBUtil;
import util.LoggerUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GradeDAO {
    public List<Grade> getGradesBySno(String sno) {
        List<Grade> list = new ArrayList<>();
        String sql = "SELECT * FROM grade WHERE Sno = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sno);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Grade(
                        rs.getString("Sno"),
                        rs.getString("Cno"),
                        rs.getInt("Score")
                    ));
                }
            }
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in GradeDAO", e);
        }
        return list;
    }

    public List<Object[]> getAllGrades() {
        return searchGrades(null);
    }

    public List<Object[]> searchGrades(String keyword) {
        List<Object[]> list = new ArrayList<>();
        // Joining student table to allow searching by Sname
        String sql = "SELECT g.Sno, s.Sname, g.Cno, g.Score FROM grade g JOIN student s ON g.Sno = s.Sno";
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql += " WHERE g.Sno LIKE ? OR s.Sname LIKE ? OR g.Cno LIKE ?";
        }
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (keyword != null && !keyword.trim().isEmpty()) {
                String k = "%" + keyword.trim() + "%";
                ps.setString(1, k);
                ps.setString(2, k);
                ps.setString(3, k);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Object[]{
                        rs.getString("Sno"),
                        rs.getString("Sname"),
                        rs.getString("Cno"),
                        rs.getInt("Score")
                    });
                }
            }
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in GradeDAO", e);
        }
        return list;
    }

    public boolean addGrade(Grade g) {
        String sql = "INSERT INTO grade (Sno, Cno, Score) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, g.getSno());
            ps.setString(2, g.getCno());
            ps.setInt(3, g.getScore());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateGrade(Grade g, String oldSno, String oldCno) {
        String sql = "UPDATE grade SET Sno=?, Cno=?, Score=? WHERE Sno=? AND Cno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, g.getSno());
            ps.setString(2, g.getCno());
            ps.setInt(3, g.getScore());
            ps.setString(4, oldSno);
            ps.setString(5, oldCno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in GradeDAO", e);
            return false;
        }
    }

    public boolean deleteGrade(String sno, String cno) {
        String sql = "DELETE FROM grade WHERE Sno=? AND Cno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sno);
            ps.setString(2, cno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
