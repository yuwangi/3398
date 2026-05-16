package filter;

import util.LoggerUtil;
import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class ExceptionFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        try {
            chain.doFilter(request, response);
        } catch (Throwable t) {
            String uri = req.getRequestURI();
            LoggerUtil.error("Unhandled exception occurred", t, uri);
            
            // If it's an AJAX/API request, return JSON or status
            String accept = req.getHeader("Accept");
            if (accept != null && accept.contains("application/json")) {
                resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                resp.getWriter().write("{\"error\": \"Internal Server Error\", \"message\": \"" + t.getMessage() + "\"}");
            } else {
                // Otherwise forward to error page or just show simple message
                req.setAttribute("exception", t);
                req.setAttribute("uri", uri);
                req.getRequestDispatcher("/error.jsp").forward(req, resp);
            }
        }
    }

    @Override
    public void destroy() {}
}
