package servlet;

import dao.StatDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Map;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private StatDAO statDAO = new StatDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Map<String, Object> stats = statDAO.getDashboardStats();
        
        req.setAttribute("studentCount", stats.getOrDefault("studentCount", 0));
        req.setAttribute("deptCount", stats.getOrDefault("deptCount", 0));
        req.setAttribute("courseCount", stats.getOrDefault("courseCount", 0));
        req.setAttribute("avgScore", stats.getOrDefault("avgScore", 0.0));
        
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
}
