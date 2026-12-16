
package com.lms.letter_management_system.config;

import java.io.IOException;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.filter.OncePerRequestFilter;

public class SecurityFilter extends OncePerRequestFilter {

    private final JdbcTemplate jdbcTemplate;

    public SecurityFilter(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {

        String path = request.getRequestURI()
                .substring(request.getContextPath().length());

        // Allow public paths
        if (isPublicPath(path)) {
            filterChain.doFilter(request, response);
            return;
        }

        // Check login session
        HttpSession session = request.getSession(false);

        Object userId = session == null
                ? null
                : session.getAttribute("uid");

        if (!(userId instanceof Number)) {

            if (isApiPath(path)) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");

                response.getWriter().write(
                        "{\"message\":\"Authentication required.\"}"
                );
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }

            return;
        }

        // Check whether the requested URL is a registered page
        Integer pageCount = jdbcTemplate.queryForObject(
                """
                SELECT COUNT(*)
                FROM pages
                WHERE url = ?
                  AND status = 'active'
                """,
                Integer.class,
                path
        );

        // If it is a registered page, check permission
        if (pageCount != null && pageCount > 0) {

            Integer permissionCount = jdbcTemplate.queryForObject(
                    """
                    SELECT COUNT(*)
                    FROM pages p
                    JOIN users u ON u.id = ?
                    JOIN user_type ut ON ut.id = u.user_type
                    WHERE p.url = ?
                      AND p.status = 'active'
                      AND JSON_CONTAINS(
                          ut.pages,
                          CAST(p.id AS JSON)
                      )
                    """,
                    Integer.class,
                    ((Number) userId).intValue(),
                    path
            );

            if (permissionCount == null || permissionCount == 0) {

                response.setStatus(
                        HttpServletResponse.SC_FORBIDDEN
                );

                response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");

                response.getWriter().write(
                        "<h2>403 - Access Denied</h2>"
                        + "<p>You do not have permission to access this page.</p>"
                );

                return;
            }
        }

        // Prevent browser caching of protected pages
        response.setHeader(
                "Cache-Control",
                "no-store, no-cache, must-revalidate, max-age=0"
        );
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        filterChain.doFilter(request, response);
    }

    private boolean isPublicPath(String path) {
        return "/".equals(path)
                || "/login".equals(path)
                || "/error".equals(path)
                || "/favicon.ico".equals(path)
                || path.startsWith("/files/")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/images/")
                || path.startsWith("/fonts/")
                || path.startsWith("/webjars/");
    }

    private boolean isApiPath(String path) {
        return path.equals("/pages")
                || path.startsWith("/letter/")
                || path.startsWith("/dashboard/")
                || path.startsWith("/admin/")
                || path.equals("/allusers")
                || path.startsWith("/allusers/");
    }
}
