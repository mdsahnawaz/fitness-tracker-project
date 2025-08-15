<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fitness Tracker Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2196F3;
            --background-dark: #1a1a1a;
            --card-bg: #2d2d2d;
            --text-primary: #ffffff;
            --text-secondary: #b3b3b3;
            --accent-color: #FFC107;
        }

        body {
            background-color: var(--background-dark);
            color: var(--text-primary);
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            min-height: 100vh;
        }

        .container-fluid {
            display: flex;
            width: 100%;
        }

      
        .sidebar {
            width: 280px;
            background: linear-gradient(180deg, var(--card-bg) 0%, #242424 100%);
            height: 100vh;
            padding: 2rem 1rem;
            position: fixed;
            box-shadow: 4px 0 15px rgba(0, 0, 0, 0.1);
        }

        .sidebar .logo {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 2rem;
        }

        .sidebar .nav-link {
            display: flex;
            align-items: center;
            padding: 1rem;
            color: var(--text-secondary);
            text-decoration: none;
            border-radius: 10px;
            margin-bottom: 0.5rem;
            transition: all 0.3s ease;
        }

        .sidebar .nav-link:hover,
        .sidebar .nav-link.active {
            background: var(--primary-color);
            color: var(--text-primary);
            transform: translateX(5px);
        }

        .sidebar .nav-link i {
            margin-right: 1rem;
            font-size: 1.2rem;
        }

       
        .main-content {
            margin-left: 280px;
            padding: 2rem;
            width: calc(100% - 280px);
        }

      
        .stats-card {
            background: linear-gradient(145deg, var(--card-bg) 0%, #333333 100%);
            border-radius: 15px;
            padding: 1.5rem;
            height: 100%;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }

        .stats-card h3 {
            color: var(--accent-color);
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .stats-card .trend {
            display: flex;
            align-items: center;
            color: var(--primary-color);
            font-size: 0.9rem;
        }

		 .chart-container {
		    background: var(--card-bg);
		    border-radius: 15px;
		    padding: 1.5rem;
		    margin-bottom: 2rem;
		    border: 1px solid rgba(255, 255, 255, 0.1);
		    height: 400px;
		}

      
        .workout-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .workout-card:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .workout-card .workout-type {
            color: var(--primary-color);
            font-weight: 600;
        }

        .workout-card .workout-stats {
            display: flex;
            gap: 2rem;
            margin-top: 1rem;
        }

        .workout-card .stat {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

       
        .progress {
            height: 8px;
            background-color: rgba(255, 255, 255, 0.1);
        }

        .progress-bar {
            background-color: var(--primary-color);
        }
        
        .logo-icon {
	      font-size: 3rem;
	      color: #55F50F;
	      margin-bottom: 0.5rem;
	    }
	        

      
        @media (max-width: 768px) {
            .sidebar {
                width: 70px;
                padding: 1rem 0.5rem;
            }

            .sidebar .nav-link span {
                display: none;
            }

            .main-content {
                margin-left: 70px;
                width: calc(100% - 70px);
            }
        }
    </style>
</head>
<body>
    <div class="container-fluid">
      
        <div class="sidebar">
            <div class="logo mb-4">
            <i class="fas fa-dumbbell logo-icon"></i>
                <h4 class="m-0">FitTrack</h4>
            </div>
            <a href="dashboard.jsp" class="nav-link active">
                <i class="bi bi-house-door-fill"></i>
                <span>Dashboard</span>
            </a>
            <a href="addWorkout.jsp" class="nav-link">
                <i class="bi bi-plus-circle"></i>
                <span>Add Workout</span>
            </a>
           
            <a href="loginServlet?action=logout" class="nav-link mt-auto">
                <i class="bi bi-box-arrow-right"></i>
                <span>Logout</span>
            </a>
        </div>

        
        <div class="main-content">
          
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2>Welcome back, <span class="text-warning">${user.username}</span>!</h2>
                    <p class="text-secondary">Here's your fitness summary for today</p>
                </div>
                <button class="btn btn-success" onclick="location.href='addWorkout.jsp'">
                    <i class="bi bi-plus-lg"></i> Quick Add Workout
                </button>
            </div>

           
            <div class="row g-4 mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <small class="text-secondary">Total Workouts</small>
                        <h3>${sessionScope.workouts.size()}</h3>
                        <div class="trend">
                            <i class="bi bi-arrow-up-right me-1"></i>
                            <span>12% vs last week</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <small class="text-secondary">Active Minutes</small>
                          <h3>
                            <c:set var="totalDuration" value="0"/>
                            <c:forEach items="${sessionScope.workouts}" var="workout">
                                <c:set var="totalDuration" value="${totalDuration + workout.duration}"/>
                            </c:forEach>
                            <c:out value="${totalDuration}" default="0"/>
                        </h3>
                       
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <small class="text-secondary">Calories Burned</small>
                        <h3>
                            <c:set var="totalCalories" value="0"/>
                            <c:forEach items="${sessionScope.workouts}" var="workout">
                                <c:set var="totalCalories" value="${totalCalories + workout.caloriesBurned}"/>
                            </c:forEach>
                            <c:out value="${totalCalories}" default="0"/>
                        </h3>
                        <div class="trend">
                            <i class="bi bi-arrow-up-right me-1"></i>
                            <span>Daily Goal: 500</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <small class="text-secondary">Workout Streak</small>
                        <h3>0 Days</h3>
                        <div class="trend">
                            <i class="bi bi-fire me-1"></i>
                            <span>Personal Best!</span>
                        </div>
                    </div>
                </div>
            </div>
            
          
				<div class="chart-container">
				    <h4>Calories Burned Over Time</h4>
				    <canvas id="caloriesChart"></canvas>
				</div>
				
			
				<div class="chart-container">
				    <h4>Active Minutes Over Time</h4>
				    <canvas id="activeMinutesChart"></canvas>
				</div>
            

        
          
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4>Recent Workouts</h4>
                <a href="#" class="text-primary text-decoration-none">View All</a>
            </div>
            
            <c:forEach items="${sessionScope.workouts}" var="workout">
                <div class="workout-card">
                    <div class="d-flex justify-content-between align-items-start">
                        <div>
                            <span class="workout-type">${workout.workoutType}</span>
                            <p class="text-secondary mb-0">${workout.workoutDate}</p>
                        </div>
                          <form action="deleteWorkout" method="POST">
				            <input type="hidden" name="workoutId" value="${workout.workoutId}">
				            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
				        </form>
                    </div>
                    <div class="workout-stats">
                        <div class="stat">
                            <i class="bi bi-clock text-secondary"></i>
                            <span>${workout.duration} mins</span>
                        </div>
                        <div class="stat">
                            <i class="bi bi-fire text-secondary"></i>
                            <span>${workout.caloriesBurned} kcal</span>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

<script>

			const caloriesLabels = [
			    <c:forEach items="${sessionScope.workouts}" var="workout" varStatus="status">
			        '${workout.workoutDate}'<c:if test="${!status.last}">,</c:if>
			    </c:forEach>
			];
			
			const caloriesData = [
			    <c:forEach items="${sessionScope.workouts}" var="workout" varStatus="status">
			        ${workout.caloriesBurned}<c:if test="${!status.last}">,</c:if>
			    </c:forEach>
			];
			
			
			const activeMinutesData = [
			    <c:forEach items="${sessionScope.workouts}" var="workout" varStatus="status">
			        ${workout.duration}<c:if test="${!status.last}">,</c:if>
			    </c:forEach>
			];
			
			
			const caloriesChartCtx = document.getElementById('caloriesChart').getContext('2d');
			const caloriesChart = new Chart(caloriesChartCtx, {
			    type: 'bar',
			    data: {
			        labels: caloriesLabels,
			        datasets: [{
			            label: 'Calories Burned',
			            data: caloriesData,
			            backgroundColor: 'rgba(76, 175, 80, 0.6)', 
			            borderColor: 'rgba(76, 175, 80, 1)',
			            borderWidth: 1,
			            hoverBackgroundColor: 'rgba(76, 175, 80, 0.8)',
			            hoverBorderColor: 'rgba(76, 175, 80, 1)',
			        }]
			    },
			    options: {
			        responsive: true,
			        maintainAspectRatio: false,
			        scales: {
			            y: {
			                beginAtZero: true,
			                ticks: {
			                    stepSize: 50, 
			                    font: {
			                        size: 12
			                    }
			                },
			            },
			            x: {
			                ticks: {
			                    font: {
			                        size: 12
			                    }
			                }
			            }
			        },
			        plugins: {
			            tooltip: {
			                callbacks: {
			                    label: function(tooltipItem) {
			                        return tooltipItem.raw + ' kcal'; 
			                    }
			                }
			            }
			        },
			        layout: {
			            padding: {
			                left: 20,
			                right: 20,
			                top: 10,
			                bottom: 10
			            }
			        }
			    }
			});
			

				const activeMinutesChartCtx = document.getElementById('activeMinutesChart').getContext('2d');
				const activeMinutesChart = new Chart(activeMinutesChartCtx, {
				    type: 'line',
				    data: {
				        labels: caloriesLabels,
				        datasets: [{
				            label: 'Active Minutes',
				            data: activeMinutesData,
				            fill: false,
				            borderColor: 'rgba(33, 150, 243, 1)', 
				            tension: 0.4, 
				            borderWidth: 2,
				            pointBackgroundColor: 'rgba(33, 150, 243, 1)',
				            pointRadius: 5,
				            pointHoverRadius: 7
				        }]
				    },
				    options: {
				        responsive: true,
				        maintainAspectRatio: false,
				        scales: {
				            y: {
				                beginAtZero: true,
				                ticks: {
				                    stepSize: 5, 
				                    font: {
				                        size: 12
				                    }
				                },
				            },
				            x: {
				                ticks: {
				                    font: {
				                        size: 12
				                    }
				                }
				            }
				        },
				        plugins: {
				            tooltip: {
				                callbacks: {
				                    label: function(tooltipItem) {
				                        return tooltipItem.raw + ' mins'; 
				                    }
				                }
				            }
				        },
				        layout: {
				            padding: {
				                left: 20,
				                right: 20,
				                top: 10,
				                bottom: 10
				            }
				        }
				    }
				});
				
				
		
</script>

</body>
</html>