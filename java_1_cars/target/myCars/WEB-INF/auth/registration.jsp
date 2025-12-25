<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Регистрация</title>
    <style>
        :root {
            --dark: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --highlight: #3498db;
            --text: #ecf0f1;
            --error: #ff6b6b;
            --error-bg: rgba(255, 107, 107, 0.1);
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, var(--dark) 0%, #34495e 100%);
            color: var(--text);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }

        .auth-card {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 500px;
            transition: transform 0.3s ease;
        }

        .auth-card:hover {
            transform: translateY(-5px);
        }

        .auth-title {
            color: var(--light);
            text-align: center;
            margin: 0 0 30px 0;
            font-size: 2.5rem;
            font-weight: 300;
            letter-spacing: 1px;
            position: relative;
            padding-bottom: 15px;
        }

        .auth-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: var(--accent);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            color: var(--light);
            margin-bottom: 10px;
            font-weight: 400;
            font-size: 1rem;
            letter-spacing: 0.5px;
        }

        .form-input {
            width: 100%;
            padding: 15px;
            background-color: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            font-size: 1rem;
            color: var(--light);
            transition: all 0.3s ease;
        }

        .form-input::placeholder {
            color: rgba(236, 240, 241, 0.7);
        }

        .form-input:focus {
            border-color: var(--highlight);
            outline: none;
            background-color: rgba(255, 255, 255, 0.15);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .submit-btn {
            width: 100%;
            padding: 15px;
            background-color: var(--accent);
            color: var(--light);
            border: none;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 15px;
            letter-spacing: 1px;
            text-transform: uppercase;
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.4);
        }

        .submit-btn:hover {
            background-color: #c0392b;
            box-shadow: 0 6px 20px rgba(231, 76, 60, 0.6);
            transform: translateY(-2px);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .auth-footer {
            margin-top: 25px;
            text-align: center;
            font-size: 0.95rem;
            color: rgba(236, 240, 241, 0.8);
        }

        .auth-link {
            color: var(--highlight);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .auth-link:hover {
            color: #2980b9;
            text-decoration: underline;
        }

        .error-alert {
            background-color: var(--error-bg);
            color: var(--error);
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 25px;
            text-align: center;
            font-size: 0.95rem;
            word-break: break-word;
            border-left: 4px solid var(--error);
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 480px) {
            .auth-card {
                padding: 30px 20px;
            }

            .auth-title {
                font-size: 2rem;
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
</head>
<body>
<div class="auth-card">
    <h2 class="auth-title">Создать аккаунт</h2>

    <c:if test="${not empty error}">
        <div class="error-alert">
            <c:out value="${error}"/>
        </div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/auth/registration">
        <div class="form-group">
            <label for="login" class="form-label">Логин</label>
            <input type="text" id="login" name="login" class="form-input"
                   value="${param.login}"
                   placeholder="Введите логин (минимум 5 символов)"
                   required minlength="5">
        </div>

        <div class="form-group">
            <label for="password" class="form-label">Пароль</label>
            <input type="password" id="password" name="password" class="form-input"
                   placeholder="Введите пароль (минимум 7 символов)"
                   required minlength="7">
        </div>

        <div class="form-group">
            <label for="passwordConfirmation" class="form-label">Подтвердите пароль</label>
            <input type="password" id="passwordConfirmation" name="passwordConfirmation" class="form-input"
                   placeholder="Повторите пароль" required minlength="7">
        </div>

        <button type="submit" class="submit-btn">Зарегистрироваться</button>
    </form>

    <div class="auth-footer">
        Уже зарегистрированы? <a href="${pageContext.request.contextPath}/auth/login" class="auth-link">Войти</a>
    </div>
</div>
</body>
</html>