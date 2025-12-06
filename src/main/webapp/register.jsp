<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Регистрация</title>
    <link rel="stylesheet" href="css/general.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Times New Roman', Times, serif;
            background-color: #f6f1e9;
            color: #4F200D;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .auth-container {
            width: 100%;
            max-width: 400px;
            padding: 2rem;
            border: 2px solid #4F200D;
            text-align: center;
        }

        .auth-header {
            font-size: 2rem;
            margin-bottom: 2rem;
            border-bottom: 1px solid #4F200D;
            padding-bottom: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            text-align: left;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
        }

        .form-group input {
            width: 93%;
            padding: 10px;
            border: 1px solid #4F200D;
            background-color: transparent;
            font-family: inherit;
            font-size: 1rem;
            color: #4F200D;
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #4F200D;
            color: #f6f1e9;
            border: none;
            font-size: 1.1rem;
            cursor: pointer;
            font-family: inherit;
            transition: opacity 0.3s;
        }

        .btn-submit:hover {
            opacity: 0.9;
        }

        .auth-footer {
            margin-top: 1.5rem;
            font-size: 0.9rem;
        }

        .auth-footer a {
            color: #4F200D;
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="auth-container">
        <div class="auth-header">
            Регистрация
        </div>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div style="color: red; margin-bottom: 1rem; border: 1px solid red; padding: 10px;">
                <%= error %>
            </div>
        <%
            }
        %>

        <form action="register" method="post">
            <div class="form-group">
                <label for="name">Имя пользователя</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="password">Пароль</label>
                <input type="password" id="password" name="password" required>
            </div>

            <button type="submit" class="btn-submit">Зарегистрироваться</button>
        </form>

        <div class="auth-footer">
            Уже есть аккаунт? <a href="login">Войти</a>
        </div>
    </div>

</body>
</html>
