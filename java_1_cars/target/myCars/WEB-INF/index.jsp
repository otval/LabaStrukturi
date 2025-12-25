<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Добро пожаловать, водила</title>
    <style>
        :root {
            --dark: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --highlight: #3498db;
            --text: #333;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, var(--dark) 0%, #34495e 100%);
            color: var(--light);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }

        .welcome-card {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 500px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .welcome-card:hover {
            transform: translateY(-5px);
        }

        .welcome-title {
            color: var(--light);
            margin: 0 0 30px 0;
            font-size: 2.5rem;
            font-weight: 300;
            letter-spacing: 1px;
            position: relative;
            padding-bottom: 15px;
        }

        .welcome-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: var(--accent);
        }

        .button-container {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .auth-button {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            position: relative;
            overflow: hidden;
        }

        .auth-button:before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: 0.5s;
        }

        .auth-button:hover:before {
            left: 100%;
        }

        .register-btn {
            background-color: var(--accent);
            color: var(--light);
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.4);
        }

        .register-btn:hover {
            background-color: #c0392b;
            box-shadow: 0 6px 20px rgba(231, 76, 60, 0.6);
        }

        .login-btn {
            background-color: transparent;
            color: var(--light);
            border: 2px solid var(--light);
        }

        .login-btn:hover {
            background-color: rgba(255,255,255,0.1);
            border-color: var(--highlight);
            color: var(--highlight);
        }

        form {
            margin: 0;
            width: 100%;
        }

        @media (max-width: 480px) {
            .welcome-card {
                padding: 30px 20px;
            }

            .button-container {
                flex-direction: column;
                gap: 12px;
            }

            .welcome-title {
                font-size: 2rem;
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
</head>
<body>
<div class="welcome-card">
    <h1 class="welcome-title">Добро пожаловать, ездок</h1>
    <div class="button-container">
        <form action="${pageContext.request.contextPath}/auth/registration" method="get">
            <input type="submit" class="auth-button register-btn" value="Зарегистрироваться">
        </form>
        <form action="${pageContext.request.contextPath}/auth/login" method="get">
            <input type="submit" class="auth-button login-btn" value="Войти">
        </form>
    </div>
</div>
</body>
</html>