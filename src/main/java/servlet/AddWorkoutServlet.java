package servlet;

import dao.WorkoutDAO;
import model.Workout;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class AddWorkoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private WorkoutDAO workoutDAO;

    public void init() {
        workoutDAO = new WorkoutDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

       
        String workoutType = request.getParameter("workoutType");
        int duration = Integer.parseInt(request.getParameter("duration"));
        int caloriesBurned = Integer.parseInt(request.getParameter("caloriesBurned"));
        String notes = request.getParameter("notes");
        Date workoutDate = java.sql.Date.valueOf(request.getParameter("workoutDate"));

        Workout workout = new Workout();
        workout.setUserId(userId);
        workout.setWorkoutDate(workoutDate);
        workout.setWorkoutType(workoutType);
        workout.setDuration(duration);
        workout.setCaloriesBurned(caloriesBurned);
        workout.setNotes(notes);

        try {
           
            workoutDAO.addWorkout(workout);

            List<Workout> updatedWorkouts = workoutDAO.getUserWorkouts(userId);
            session.setAttribute("workouts", updatedWorkouts);
         
            response.sendRedirect("dashboard.jsp");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
