package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter("/*")
public class CspFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletResponse resp = (HttpServletResponse) response;
        resp.setHeader("X-Frame-Options", "DENY");
        resp.setHeader("Content-Security-Policy",
            "default-src 'self'; " +
            "script-src 'self' https://www.google.com https://www.gstatic.com https://cdn.jsdelivr.net 'unsafe-inline'; " +
            "script-src-elem 'self' https://www.google.com https://www.gstatic.com https://cdn.jsdelivr.net 'unsafe-inline'; " +
            "style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://fonts.googleapis.com; " +
            "img-src 'self' data: https://www.google.com https://www.gstatic.com https://cdn.jsdelivr.net; " +
            "frame-src https://www.google.com https://www.gstatic.com; " +
            "connect-src 'self' https://www.google.com https://www.gstatic.com; " +
            "object-src 'none'; base-uri 'self'; form-action 'self'; frame-ancestors 'none'; " +
            "font-src 'self' data: https://cdn.jsdelivr.net https://fonts.gstatic.com;");
        chain.doFilter(request, response);
    }
}