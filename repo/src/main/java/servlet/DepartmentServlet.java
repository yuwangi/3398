package servlet;

import dao.DepartmentDAO;
import model.Department;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class DepartmentServlet extends HttpServlet {
    private DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<Department> departmentList = departmentDAO.searchDepartments(keyword);
        req.setAttribute("departments", departmentList);
        req.setAttribute("keyword", keyword);
        String errMsg = (String) req.getSession().getAttribute("errorMsg");
        if (errMsg != null) { req.setAttribute("errorMsg", errMsg); req.getSession().removeAttribute("errorMsg"); }
        String okMsg = (String) req.getSession().getAttribute("successMsg");
        if (okMsg != null) { req.setAttribute("successMsg", okMsg); req.getSession().removeAttribute("successMsg"); }
        req.getRequestDispatcher("/departments.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String dno = req.getParameter("dno");
        String dname = req.getParameter("dname");
        
        if (dno != null) dno = dno.trim();
        if (dname != null) dname = dname.trim();

        if ("add".equals(action)) {
            if (dno != null && !dno.isEmpty() && dname != null && !dname.isEmpty()) {
                boolean ok = departmentDAO.addDepartment(new Department(dno, dname));
                if (ok) req.getSession().setAttribute("successMsg", "系别 " + dname + " 添加成功！");
                else req.getSession().setAttribute("errorMsg", "添加失败，系号可能已存在！");
            } else {
                req.getSession().setAttribute("errorMsg", "系号和系名不能为空！");
            }
        } else if ("update".equals(action)) {
            String oldDno = req.getParameter("oldDno");
            if (oldDno != null) oldDno = oldDno.trim();
            else oldDno = dno;
            
            if (dno != null && !dno.isEmpty() && dname != null && !dname.isEmpty()) {
                boolean ok = departmentDAO.updateDepartment(new Department(dno, dname), oldDno);
                if (ok) req.getSession().setAttribute("successMsg", "系别信息已更新！");
                else req.getSession().setAttribute("errorMsg", "更新失败，请稍后重试！");
            } else {
                req.getSession().setAttribute("errorMsg", "系号和系名不能为空！");
            }
        } else if ("delete".equals(action)) {
            if (dno != null && !dno.isEmpty()) {
                boolean ok = departmentDAO.deleteDepartment(dno);
                if (ok) req.getSession().setAttribute("successMsg", "系别 " + dno + " 已删除！");
                else req.getSession().setAttribute("errorMsg", "删除失败，该系别可能有关联数据！");
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/departments");
    }
}
