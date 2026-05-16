package servlet;

import dao.GradeDAO;
import model.Grade;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class GradeServlet extends HttpServlet {
    private GradeDAO gradeDAO = new GradeDAO();
    private dao.StudentDAO studentDAO = new dao.StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<Object[]> gradeList = gradeDAO.searchGrades(keyword);
        List<model.Student> studentList = studentDAO.getAllStudents();
        
        req.setAttribute("grades", gradeList);
        req.setAttribute("students", studentList);
        req.setAttribute("keyword", keyword);
        String errMsg = (String) req.getSession().getAttribute("errorMsg");
        if (errMsg != null) { req.setAttribute("errorMsg", errMsg); req.getSession().removeAttribute("errorMsg"); }
        String okMsg = (String) req.getSession().getAttribute("successMsg");
        if (okMsg != null) { req.setAttribute("successMsg", okMsg); req.getSession().removeAttribute("successMsg"); }
        req.getRequestDispatcher("/grades.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String sno = req.getParameter("sno");
        String cno = req.getParameter("cno");
        String scoreStr = req.getParameter("score");
        
        if (sno != null) sno = sno.trim();
        if (cno != null) cno = cno.trim();

        if ("add".equals(action)) {
            if (sno != null && !sno.isEmpty() && cno != null && !cno.isEmpty() && scoreStr != null && !scoreStr.isEmpty()) {
                try {
                    int score = Integer.parseInt(scoreStr.trim());
                    boolean ok = gradeDAO.addGrade(new Grade(sno, cno, score));
                    if (ok) req.getSession().setAttribute("successMsg", "成绩登记成功！");
                    else req.getSession().setAttribute("errorMsg", "登记失败，该学生该课程成绩可能已存在！");
                } catch (NumberFormatException e) {
                    req.getSession().setAttribute("errorMsg", "成绩格式不正确，请输入数字！");
                }
            } else {
                req.getSession().setAttribute("errorMsg", "学号、课程号和成绩不能为空！");
            }
        } else if ("update".equals(action)) {
            if (sno != null && !sno.isEmpty() && cno != null && !cno.isEmpty() && scoreStr != null && !scoreStr.isEmpty()) {
                try {
                    int score = Integer.parseInt(scoreStr.trim());
                    String oldSno = req.getParameter("oldSno");
                    String oldCno = req.getParameter("oldCno");
                    if (oldSno != null) oldSno = oldSno.trim(); else oldSno = sno;
                    if (oldCno != null) oldCno = oldCno.trim(); else oldCno = cno;
                    
                    boolean ok = gradeDAO.updateGrade(new Grade(sno, cno, score), oldSno, oldCno);
                    if (ok) req.getSession().setAttribute("successMsg", "成绩已更新！");
                    else req.getSession().setAttribute("errorMsg", "更新失败，请稍后重试！");
                } catch (NumberFormatException e) {
                    req.getSession().setAttribute("errorMsg", "成绩格式不正确，请输入数字！");
                }
            } else {
                req.getSession().setAttribute("errorMsg", "学号、课程号和成绩不能为空！");
            }
        } else if ("delete".equals(action)) {
            if (sno != null && !sno.isEmpty() && cno != null && !cno.isEmpty()) {
                boolean ok = gradeDAO.deleteGrade(sno, cno);
                if (ok) req.getSession().setAttribute("successMsg", "成绩记录已删除！");
                else req.getSession().setAttribute("errorMsg", "删除失败，请稍后重试！");
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/grades");
    }
}
