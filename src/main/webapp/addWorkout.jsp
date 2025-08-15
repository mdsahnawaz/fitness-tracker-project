<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Workout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #1c1e21;
            color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .form-container {
            background-color: #2d2f31;
            border-radius: 15px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }
        .form-title {
            text-align: center;
            margin-bottom: 20px;
        }
        .btn-primary {
            background-color: #55F50F;
            border-color: #55F50F;
        }
        .btn-primary:hover {
            background-color: #0bb3d9;
            border-color: #0bb3d9;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2 class="form-title">Add New Workout</h2>
        
      
        <form action="addWorkout" method="post">
        
            <div class="mb-3">
                <label for="workoutDate" class="form-label">Date:</label>
                <input type="date" class="form-control" id="workoutDate" name="workoutDate" required>
            </div>

           
            <div class="mb-3">
                <label for="workoutType" class="form-label">Workout Type:</label>
                <select class="form-select" id="workoutType" name="workoutType" required>
                    <option value="Running">Running</option>
                    <option value="Cycling">Cycling</option>
                    <option value="Swimming">Swimming</option>
                    <option value="Weight Training">Weight Training</option>
                    <option value="Yoga">Yoga</option>
                    <option value="HIIT">HIIT</option>
                    <option value="Pilates">Pilates</option>
                </select>
            </div>

            
            <div class="mb-3">
                <label for="duration" class="form-label">Duration (minutes):</label>
                <input type="number" class="form-control" id="duration" name="duration" min="1" required>
            </div>

         
            <div class="mb-3">
                <label for="caloriesBurned" class="form-label">Calories Burned:</label>
                <input type="number" class="form-control" id="caloriesBurned" name="caloriesBurned" min="0" required>
            </div>

          
            <button type="submit" class="btn btn-primary w-100">Add Workout</button>
        </form>

      
        <div class="text-center mt-4">
            <a href="dashboard.jsp" class="text-decoration-none text-info"><i class="bi bi-arrow-left-circle"></i> Back to Dashboard</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
