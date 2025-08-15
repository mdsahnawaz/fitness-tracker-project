<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Fitness Tracker - Register</title>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
  <style>
    :root {
      --primary-color: #DF670B;
      --secondary-color: #9e9e9e;
      --bg-color: #f5f5f5;
      --text-color: #333333;
      --border-color: #e0e0e0;
      --gradient-color: linear-gradient(135deg, #3f51b5, #1a237e);
    }

    body {
      font-family: 'Roboto', sans-serif;
      background-image: url('https://images.unsplash.com/photo-1543858828-7cf1a9beb95c?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      margin: 0;
      padding: 1rem;
      color: var(--text-color);
    }

    .register-container {
      background-color: white;
      border-radius: 10px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
      max-width: 600px;
      padding: 2rem;
      animation: fadeIn 0.8s ease-in-out;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .register-header {
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .register-header h1 {
      font-size: 2rem;
      font-weight: 700;
      color: var(--primary-color);
    }

    .register-header p {
      color: var(--secondary-color);
      font-size: 1rem;
    }

    .form-container {
      display: flex;
      flex-wrap: wrap;
      gap: 1rem;
    }

    .form-group {
      flex: 1 1 calc(50% - 1rem);
    }

    .form-label {
      font-size: 0.9rem;
      font-weight: 500;
      color: var(--primary-color);
      margin-bottom: 0.4rem;
      display: block;
    }

    .form-control {
      width: 220px;
      padding: 0.8rem;
      font-size: 1rem;
      border: 1px solid var(--border-color);
      border-radius: 8px;
      transition: border-color 0.3s ease;
    }

    .form-control:focus {
      border-color: #3949ab;
      outline: none;
      box-shadow: 0 4px 8px rgba(63, 81, 181, 0.1);
    }

    .btn {
      width: 100%;
      padding: 1rem;
      margin-top: 1rem;
      font-weight: 600;
      color: #fff;
      background-color: var(--primary-color);
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    .btn:hover {
      background-color: #283593;
    }

    .register-footer {
      text-align: center;
      margin-top: 1.5rem;
      font-size: 0.9rem;
      color: var(--secondary-color);
    }

    .register-footer a {
      color: var(--primary-color);
      text-decoration: none;
      font-weight: 500;
    }

    .register-footer a:hover {
      color: #283593;
    }

    .brand-logo {
      text-align: center;
      margin-bottom: 1.5rem;
    }

    .logo-icon {
      font-size: 3rem;
      color: var(--primary-color);
    }

    .logo-text {
      font-size: 1.5rem;
      font-weight: 700;
      color: var(--text-color);
    }

    @media (max-width: 768px) {
      .form-group {
        flex: 1 1 100%;
      }
    }
  </style>
</head>
<body>
  <div class="register-container">
    <div class="brand-logo">
      <i class="fas fa-dumbbell logo-icon"></i>
      <div class="logo-text">Fitness Tracker</div>
    </div>
    <div class="register-header">
      <h1>Create an Account</h1>
      <p>Start your fitness journey today!</p>
    </div>
    <form action="loginServlet" method="post">
      <div class="form-container">
        <div class="form-group">
          <label for="username" class="form-label">Username</label>
          <input type="text" class="form-control" id="username" name="username" placeholder="Enter a username" required>
        </div>
        <div class="form-group">
          <label for="email" class="form-label">Email</label>
          <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="form-group">
          <label for="password" class="form-label">Password</label>
          <input type="password" class="form-control" id="password" name="password" placeholder="Create a password" required>
        </div>
        <div class="form-group">
          <label for="confirmPassword" class="form-label">Confirm Password</label>
          <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required>
        </div>
      </div>
      <button type="submit" class="btn" name="action" value="register">Register</button>
    </form>
    <div class="register-footer">
      <p>Already have an account? <a href="login.jsp">Sign in here</a></p>
    </div>
  </div>
</body>
</html>
