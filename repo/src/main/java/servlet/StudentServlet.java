package servlet;

import dao.StudentDAO;
import dao.DepartmentDAO;
import model.Student;
import model.Department;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO = new StudentDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "list":
                listStudents(req, resp);
                break;
            default:
                listStudents(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if ("add".equals(action)) {
            addStudent(req, resp);
        } else if ("delete".equals(action)) {
            deleteStudent(req, resp);
        } else if ("update".equals(action)) {
            updateStudent(req, resp);
        }
    }

    private void listStudents(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<Student> studentList = studentDAO.searchStudents(keyword);
        List<Department> departmentList = departmentDAO.getAllDepartments();
        req.setAttribute("students", studentList);
        req.setAttribute("departments", departmentList);
        req.setAttribute("keyword", keyword);
        // Forward any session error/success message to the page
        String errorMsg = (String) req.getSession().getAttribute("errorMsg");
        if (errorMsg != null) {
            req.setAttribute("errorMsg", errorMsg);
            req.getSession().removeAttribute("errorMsg");
        }
        String successMsg = (String) req.getSession().getAttribute("successMsg");
        if (successMsg != null) {
            req.setAttribute("successMsg", successMsg);
            req.getSession().removeAttribute("successMsg");
        }
        req.getRequestDispatcher("/students.jsp").forward(req, resp);
    }

    private void addStudent(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String sno = req.getParameter("sno");
        String sname = req.getParameter("sname");
        String ssex = req.getParameter("ssex");
        String sageStr = req.getParameter("sage");
        String dno = req.getParameter("dno");

        if (sno == null || sno.trim().isEmpty() || sname == null || sname.trim().isEmpty()) {
            req.getSession().setAttribute("errorMsg", "学号和姓名不能为空！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        // Check for duplicate SNO
        if (studentDAO.studentExists(sno.trim())) {
            req.getSession().setAttribute("errorMsg", "学号 " + sno.trim() + " 已存在，不允许重复！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        int sage = 18;
        try {
            if (sageStr != null && !sageStr.trim().isEmpty()) {
                sage = Integer.parseInt(sageStr.trim());
            }
        } catch (NumberFormatException e) {
            req.getSession().setAttribute("errorMsg", "年龄格式不正确，请输入数字！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        boolean ok = studentDAO.addStudent(new Student(sno.trim(), sname.trim(), ssex, sage, dno));
        if (ok) {
            req.getSession().setAttribute("successMsg", "学生 " + sname.trim() + " 登记成功！");
        } else {
            req.getSession().setAttribute("errorMsg", "登记失败，请稍后重试！");
        }
        resp.sendRedirect(req.getContextPath() + "/students");
    }

    private void deleteStudent(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String sno = req.getParameter("sno");
        if (sno != null && !sno.isEmpty()) {
            boolean ok = studentDAO.deleteStudent(sno);
            if (ok) {
                req.getSession().setAttribute("successMsg", "学生 " + sno + " 已成功删除！");
            } else {
                req.getSession().setAttribute("errorMsg", "删除失败，请稍后重试！");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/students");
    }

    private void updateStudent(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String sno = req.getParameter("sno");
        String oldSno = req.getParameter("oldSno");
        String sname = req.getParameter("sname");
        String ssex = req.getParameter("ssex");
        String sageStr = req.getParameter("sage");
        String dno = req.getParameter("dno");

        if (sno == null || sno.trim().isEmpty() || sname == null || sname.trim().isEmpty()) {
            req.getSession().setAttribute("errorMsg", "学号和姓名不能为空！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        String effectiveOldSno = (oldSno != null && !oldSno.trim().isEmpty()) ? oldSno.trim() : sno.trim();

        // Only check for duplicate if the SNO is being CHANGED to a new value
        if (!sno.trim().equals(effectiveOldSno) && studentDAO.studentExists(sno.trim())) {
            req.getSession().setAttribute("errorMsg", "学号 " + sno.trim() + " 已存在，无法修改为此学号！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        int sage = 18;
        try {
            if (sageStr != null && !sageStr.trim().isEmpty()) {
                sage = Integer.parseInt(sageStr.trim());
            }
        } catch (NumberFormatException e) {
            req.getSession().setAttribute("errorMsg", "年龄格式不正确，请输入数字！");
            resp.sendRedirect(req.getContextPath() + "/students");
            return;
        }

        boolean ok = studentDAO.updateStudent(new Student(sno.trim(), sname.trim(), ssex, sage, dno), effectiveOldSno);
        if (ok) {
            req.getSession().setAttribute("successMsg", "学生信息已更新！");
        } else {
            req.getSession().setAttribute("errorMsg", "更新失败，请稍后重试！");
        }
        resp.sendRedirect(req.getContextPath() + "/students");
    }
}
