<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Мои вёдра</title>
    <style>
        :root {
            --dark: #2c3e50;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --highlight: #3498db;
            --text: #ecf0f1;
            --error: #ff6b6b;
            --error-bg: rgba(255, 107, 107, 0.1);
            --table-bg: rgba(255, 255, 255, 0.05);
            --table-border: rgba(255, 255, 255, 0.1);
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, var(--dark) 0%, #34495e 100%);
            color: var(--text);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
        }

        .cars-card {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            padding: 30px;
            width: 100%;
            max-width: 1200px;
            transition: transform 0.3s ease;
            margin-bottom: 20px;
        }

        .cars-card:hover {
            transform: translateY(-5px);
        }

        .cars-title {
            color: var(--light);
            text-align: center;
            margin: 0 0 30px 0;
            font-size: 2.5rem;
            font-weight: 300;
            letter-spacing: 1px;
            position: relative;
            padding-bottom: 15px;
        }

        .cars-title:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: var(--accent);
        }

        .search-form {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            width: 100%;
        }

        .search-input {
            flex: 1;
            padding: 12px 15px;
            background-color: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 8px;
            font-size: 1rem;
            color: var(--light);
            transition: all 0.3s ease;
        }

        .search-input::placeholder {
            color: rgba(236, 240, 241, 0.7);
        }

        .search-input:focus {
            border-color: var(--highlight);
            outline: none;
            background-color: rgba(255, 255, 255, 0.15);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .search-btn {
            padding: 12px 25px;
            background-color: var(--accent);
            color: var(--light);
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            letter-spacing: 0.5px;
        }

        .search-btn:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(231, 76, 60, 0.3);
        }

        .cars-table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            background-color: var(--table-bg);
            border-radius: 8px;
            overflow: hidden;
        }

        .cars-table th, .cars-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid var(--table-border);
        }

        .cars-table th {
            background-color: rgba(255, 255, 255, 0.1);
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.9rem;
        }

        .cars-table tr:hover {
            background-color: rgba(255, 255, 255, 0.05);
        }

        .action-links {
            display: flex;
            gap: 10px;
            align-items: center; /* Добавлено для вертикального выравнивания */
        }

        .action-link {
            color: var(--highlight);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s ease;
            padding: 5px 0;
        }

        .action-link:hover {
            text-decoration: underline;
        }
        .action-links form {
            margin: 0; /* Убираем отступы у формы */
        }
        .action-links form button {
            background: none;
            border: none;
            padding: 0;
            margin: 0;
            font: inherit;
            color: var(--error);
            cursor: pointer;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .action-links form button:hover {
            text-decoration: underline;
        }


        .delete-link {
            color: var(--error);
        }

        .error-alert {
            background-color: var(--error-bg);
            color: var(--error);
            border-radius: 8px;
            padding: 15px;
            margin: 20px 0;
            text-align: center;
            font-size: 0.95rem;
            word-break: break-word;
            border-left: 4px solid var(--error);
            animation: fadeIn 0.5s ease;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 25px;
        }

        .footer-link {
            color: var(--highlight);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s ease;
            padding: 10px 15px;
            border-radius: 8px;
            background-color: rgba(255, 255, 255, 0.05);
        }

        .footer-link:hover {
            background-color: rgba(52, 152, 219, 0.2);
            text-decoration: none;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .cars-table {
                display: block;
                overflow-x: auto;
            }

            .search-form {
                flex-direction: column;
            }

            .search-btn {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            .cars-card {
                padding: 20px 15px;
            }

            .cars-title {
                font-size: 2rem;
            }

            .action-links {
                flex-direction: row; /* Изменяем на row, чтобы элементы шли в линию */
                gap: 5px;
            }
        }
    </style>
    <script>
        function confirmDelete(recordId) {
            return confirm('Уверены, что хотите удалить запись?');
        }
    </script>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
</head>
<body>
<div class="container">
    <div class="cars-card">
        <h2 class="cars-title">Мои вёдра</h2>

        <form method="GET" action="${pageContext.request.contextPath}/user/profile" class="search-form">
            <input type="text" name="search" class="search-input"
                   placeholder="Введите номер машины" value="${searchQuery}">
            <button type="submit" class="search-btn">Найти</button>
        </form>

        <c:choose>
            <c:when test="${not empty cars}">
                <table class="cars-table">
                    <thead>
                    <tr>
                        <th>Номер</th>
                        <th>Год</th>
                        <th>ПТС</th>
                        <th>СТС</th>
                        <th>Действия</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${cars}" var="car">
                        <tr>
                            <td><c:out value="${car.number}"/></td>
                            <td><c:out value="${car.year}"/></td>
                            <td><c:out value="${car.vehiclePassport}"/></td>
                            <td><c:out value="${car.vehicleRegistration}"/></td>
                            <td class="action-links">
                                <a href="${pageContext.request.contextPath}/user/car/edit?id=${car.id}"
                                   class="action-link">Редактировать</a>
                                <form action="${pageContext.request.contextPath}/user/car/delete" method="post" onsubmit="return confirmDelete(${car.id})">
                                    <input type="hidden" name="id" value="${car.id}">
                                    <button type="submit" class="action-link delete-link">Удалить</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="error-alert">
                    <c:choose>
                        <c:when test="${not empty searchQuery}">
                            Машин с номером "${searchQuery}" не найдено
                        </c:when>
                        <c:otherwise>
                            У вас пока нет машин
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="footer-links">
            <a href="${pageContext.request.contextPath}/user/car/add" class="footer-link">Добавить бибику</a>
            <a href="${pageContext.request.contextPath}/auth/logout" class="footer-link">Выйти</a>
        </div>
    </div>
</div>
</body>
</html>