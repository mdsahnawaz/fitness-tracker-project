package servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.WorkoutDAO;

public class DeleteWorkoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int workoutId = Integer.parseInt(request.getParameter("workoutId"));
        WorkoutDAO workoutDAO = new WorkoutDAO();

        try {
            boolean deleted = workoutDAO.deleteWorkout(workoutId);
            
            // Check if it's an AJAX request
            String xRequestedWith = request.getHeader("X-Requested-With");
            boolean isAjaxRequest = "XMLHttpRequest".equals(xRequestedWith);
            
            if (deleted) {
                if (isAjaxRequest) {
                    // Send JSON response for AJAX requests
                    response.setContentType("application/json");
                    response.getWriter().write("{\"success\": true}");
                } else {
                    // Redirect for regular form submissions
                    response.sendRedirect("dashboard.jsp");
                }
            } else {
                if (isAjaxRequest) {
                    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                    response.getWriter().write("{\"success\": false, \"error\": \"Failed to delete workout.\"}");
                } else {
                    request.setAttribute("error", "Failed to delete workout.");
                    request.getRequestDispatcher("dashboard.jsp").forward(request, response);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            if ("XMLHttpRequest".equals(request.getHeader("X-Requested-With"))) {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"success\": false, \"error\": \"Database error occurred.\"}");
            } else {
                request.setAttribute("error", "An error occurred while deleting the workout.");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            }
        }
    }
}