package dao;

import model.Department;
import util.DBUtil;
import util.LoggerUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DepartmentDAO {
    public List<Department> getAllDepartments() {
        return searchDepartments(null);
    }

    public List<Department> searchDepartments(String keyword) {
        List<Department> list = new ArrayList<>();
        String sql = "SELECT * FROM department";
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql += " WHERE Dno LIKE ? OR Dname LIKE ?";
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
                    list.add(new Department(
                        rs.getString("Dno"),
                        rs.getString("Dname")
                    ));
                }
            }
        } catch (SQLException e) {
            LoggerUtil.error("Database operation failed in DepartmentDAO", e);
        }
        return list;
    }

    public boolean addDepartment(Department d) {
        String sql = "INSERT INTO department (Dno, Dname) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getDno());
            ps.setString(2, d.getDname());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateDepartment(Department d, String oldDno) {
        String sql = "UPDATE department SET Dno=?, Dname=? WHERE Dno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, d.getDno());
            ps.setString(2, d.getDname());
            ps.setString(3, oldDno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteDepartment(String dno) {
        String sql = "DELETE FROM department WHERE Dno=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, dno);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
