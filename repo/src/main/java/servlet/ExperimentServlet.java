package servlet;

import dao.StudentDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ExperimentServlet extends HttpServlet {
    private StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/experiment.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String sno = req.getParameter("sno");
        String cno = req.getParameter("cno");
        String scoreStr = req.getParameter("score");

        if (sno != null && cno != null && scoreStr != null) {
            try {
                int score = Integer.parseInt(scoreStr);
                List<Object[]> results = studentDAO.updateStudentScoreAndShow(sno, cno, score);
                req.setAttribute("results", results);
                req.setAttribute("successMessage", "存储过程执行成功！");
            } catch (NumberFormatException e) {
                req.setAttribute("errorMessage", "成绩必须是数字。");
            }
        }
        req.getRequestDispatcher("/experiment.jsp").forward(req, resp);
    }
}
