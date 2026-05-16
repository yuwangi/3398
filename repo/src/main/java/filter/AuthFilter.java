package filter;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.LoggerUtil;
import java.io.IOException;

public class AuthFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        String path = req.getServletPath();

        // Allow access to login page, login servlet, and static assets
        if (path.equals("/login.jsp") || path.equals("/login") || path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/lib/") || path.contains("font-awesome") || path.contains("fontawesome")) {
            chain.doFilter(request, response);
            return;
        }

        if (session != null && session.getAttribute("user") != null) {
            chain.doFilter(request, response);
        } else {
            LoggerUtil.warn("Unauthorized access attempt to: " + path + " from " + req.getRemoteAddr());
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        }
    }

    @Override
    public void destroy() {}
}
