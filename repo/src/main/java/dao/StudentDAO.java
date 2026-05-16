package dao;

import model.Student;
import util.DBUtil;
import util.LoggerUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    public boolean addStudent(Student s) {
        String sql = "INSERT INTO student (Sno, Sname, Ssex, Sage, Dno) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, s.getSno());
            ps.setString(2, s.getSname());
            ps.setString(3, s.getSsex());
            ps.setInt(4, s.getSage());
            ps.setString(5, s.getDno());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean studentExists(String sno) {
        String sql = "SELECT 1 FROM student WHERE Sno=? LIMIT 1";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sno);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LoggerUtil.error("studentExists check failed", e);
            return false;
        }
    }

    public boolean updateStudent(Student s, String oldSno) {
        String sql = "UPDATE student SET Sno=?, Sname=?, Ssex=?, Sage=?, Dno=? WHERE Sno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, s.getSno());
            ps.setString(2, s.getSname());
            ps.setString(3, s.getSsex());
            ps.setInt(4, s.getSage());
            ps.setString(5, s.getDno());
            ps.setString(6, oldSno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in StudentDAO", e);
            return false;
        }
    }

    public boolean deleteStudent(String sno) {
        String sql = "DELETE FROM student WHERE Sno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, sno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Student> getAllStudents() {
        return searchStudents(null);
    }

    public List<Student> searchStudents(String keyword) {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT * FROM student";
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql += " WHERE Sno LIKE ? OR Sname LIKE ?";
        }
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (keyword != null && !keyword.trim().isEmpty()) {
                String k = "%" + keyword.trim() + "%";
                ps.setString(1, k);
                ps.setString(2, k);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Student(
                        rs.getString("Sno"),
                        rs.getString("Sname"),
                        rs.getString("Ssex"),
                        rs.getInt("Sage"),
                        rs.getString("Dno")
                    ));
                }
            }
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in StudentDAO", e);
        }
        return list;
    }

    public List<Object[]> updateStudentScoreAndShow(String sno, String cno, int newScore) {
        List<Object[]> list = new ArrayList<>();
        String sql = "{CALL UpdateStudentScoreAndShow(?, ?, ?)}";
        try (Connection conn = DBUtil.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            cs.setString(1, sno);
            cs.setString(2, cno);
            cs.setInt(3, newScore);
            try (ResultSet rs = cs.executeQuery()) {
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
            LoggerUtil.error("Database operation failed in StudentDAO", e);
        }
        return list;
    }
}
