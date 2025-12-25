<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${car == null ? 'Добавление' : 'Редактирование'}"/> бибики</title>
    <style>
        :root {
            --dark: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --highlight: #3498db;
            --text: #ecf0f1;
            --error: #ff6b6b;
            --error-bg: rgba(255, 107, 107, 0.1);
            --success: #2ecc71;
            --success-bg: rgba(46, 204, 113, 0.1);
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

        .car-form-container {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            padding: 40px;
            width: 100%;
            max-width: 500px;
            transition: all 0.3s ease;
        }

        .car-form-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.4);
        }

        .form-title {
            color: var(--light);
            text-align: center;
            margin: 0 0 30px 0;
            font-size: 2.2rem;
            font-weight: 300;
            letter-spacing: 1px;
            position: relative;
            padding-bottom: 15px;
        }

        .form-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: var(--accent);
            border-radius: 3px;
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
            padding: 14px 16px;
            background-color: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 10px;
            font-size: 1rem;
            color: var(--light);
            transition: all 0.3s ease;
        }

        .form-input::placeholder {
            color: rgba(236, 240, 241, 0.5);
            font-weight: 300;
        }

        .form-input:focus {
            border-color: var(--highlight);
            outline: none;
            background-color: rgba(255, 255, 255, 0.15);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .form-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
            gap: 15px;
        }

        .btn-submit {
            flex: 1;
            padding: 14px;
            background-color: var(--accent);
            color: var(--light);
            border: none;
            border-radius: 10px;
            font-size: 1.05rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.3);
        }

        .btn-submit:hover {
            background-color: #c0392b;
            box-shadow: 0 6px 20px rgba(231, 76, 60, 0.4);
            transform: translateY(-2px);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        .btn-cancel {
            padding: 14px 20px;
            background-color: transparent;
            color: var(--light);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            text-align: center;
        }

        .btn-cancel:hover {
            background-color: rgba(255, 255, 255, 0.1);
            border-color: var(--highlight);
            color: var(--highlight);
        }

        .alert-message {
            border-radius: 10px;
            padding: 15px 20px;
            margin-bottom: 25px;
            text-align: center;
            font-size: 0.95rem;
            word-break: break-word;
            animation: fadeIn 0.5s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .error-message {
            background-color: var(--error-bg);
            color: var(--error);
            border-left: 4px solid var(--error);
        }

        .success-message {
            background-color: var(--success-bg);
            color: var(--success);
            border-left: 4px solid var(--success);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 600px) {
            .car-form-container {
                padding: 30px 25px;
                max-width: 100%;
            }

            .form-actions {
                flex-direction: column-reverse;
            }

            .btn-submit, .btn-cancel {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .car-form-container {
                padding: 25px 20px;
            }

            .form-title {
                font-size: 1.8rem;
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
<div class="car-form-container">
    <h1 class="form-title">
        <c:out value="${car == null ? 'Добавление новой бибики' : 'Редактирование бибики'}"/>
    </h1>

    <c:if test="${not empty error}">
        <div class="alert-message error-message">
            <i class="fas fa-exclamation-circle"></i>
            <c:out value="${error}"/>
        </div>
    </c:if>

    <c:if test="${not empty success}">
        <div class="alert-message success-message">
            <i class="fas fa-check-circle"></i>
            <c:out value="${success}"/>
        </div>
    </c:if>

    <form method="post"
          action="${pageContext.request.contextPath}${car == null ? '/user/car/add' : '/user/car/edit'}">

        <c:if test="${car != null}">
            <input type="hidden" name="id" value="${car.id}">
        </c:if>

        <div class="form-group">
            <label for="number" class="form-label">Номер машины:</label>
            <input type="text" id="number" name="number" class="form-input"
                   value="${car.number}" required
                   placeholder="А123БВ777">
        </div>

        <div class="form-group">
            <label for="year" class="form-label">Год выпуска:</label>
            <input type="number" id="year" name="year" class="form-input"
                   value="${car.year}" required min="1900" max="2025"
                   placeholder="2020">
        </div>

        <div class="form-group">
            <label for="vehiclePassport" class="form-label">ПТС:</label>
            <input type="text" id="vehiclePassport" name="vehiclePassport" class="form-input"
                   value="${car.vehiclePassport}" required
                   placeholder="12АВ345678">
        </div>

        <div class="form-group">
            <label for="vehicleRegistration" class="form-label">СТС:</label>
            <input type="text" id="vehicleRegistration" name="vehicleRegistration" class="form-input"
                   value="${car.vehicleRegistration}" required
                   placeholder="1234567890">
        </div>

        <div class="form-actions">
            <a href="${pageContext.request.contextPath}/user/profile" class="btn-cancel">
                Отмена
            </a>
            <button type="submit" class="btn-submit">
                <c:out value="${car == null ? 'Добавить' : 'Обновить'}"/> бибику
            </button>
        </div>
    </form>
</div>
</body>
</html>