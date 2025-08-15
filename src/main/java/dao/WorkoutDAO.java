package dao;

import model.Workout;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WorkoutDAO {
    
    public boolean addWorkout(Workout workout) throws SQLException {
        String query = "INSERT INTO workouts (user_id, workout_date, workout_type, duration, calories_burned, notes) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, workout.getUserId());
            stmt.setDate(2, new java.sql.Date(workout.getWorkoutDate().getTime()));
            stmt.setString(3, workout.getWorkoutType());
            stmt.setInt(4, workout.getDuration());
            stmt.setInt(5, workout.getCaloriesBurned());
            stmt.setString(6, workout.getNotes());
            return stmt.executeUpdate() > 0;
        }
    }

    public List<Workout> getUserWorkouts(int userId) throws SQLException {
        List<Workout> workouts = new ArrayList<>();
        String query = "SELECT * FROM workouts WHERE user_id = ? ORDER BY workout_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Workout workout = new Workout();
                workout.setWorkoutId(rs.getInt("workout_id"));  
                workout.setUserId(rs.getInt("user_id"));
                workout.setWorkoutDate(rs.getDate("workout_date"));
                workout.setWorkoutType(rs.getString("workout_type"));
                workout.setDuration(rs.getInt("duration"));
                workout.setCaloriesBurned(rs.getInt("calories_burned"));
                workout.setNotes(rs.getString("notes"));
                workouts.add(workout);
            }
        }
        return workouts;
    }
    
    public boolean deleteWorkout(int workoutId) throws SQLException {
        String query = "DELETE FROM workouts WHERE workout_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {
            
            stmt.setInt(1, workoutId);
            
           
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;  
        }
    }

}
