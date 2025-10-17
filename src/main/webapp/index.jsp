<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Cookies</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>

<div class="container">
    <header class="app-header">
        <h1>🍪 Gestión de Cookies (solo JSP)</h1>
    </header>

    <div class="card">
        <p class="app-sub">
            Crea, visualiza, modifica o elimina cookies usando solo JSP.
        </p>

        <form action="resultado.jsp" method="post">
            <div class="form-row">
                <label for="cookieName">Nombre de la cookie:</label>
                <input type="text" id="cookieName" name="cookieName" required placeholder="Ej: usuario">
            </div>

            <div class="form-row">
                <label for="cookieValue">Valor de la cookie (si aplica):</label>
                <input type="text" id="cookieValue" name="cookieValue" placeholder="Ej: Lucia123">
            </div>

            <div class="actions">
                <button class="btn btn-primary" type="submit" name="action" value="crear">Crear</button>
                <button class="btn btn-ghost" type="submit" name="action" value="ver">Ver</button>
                <button class="btn btn-warning" type="submit" name="action" value="modificar">Modificar</button>
                <button class="btn btn-danger" type="submit" name="action" value="eliminar">Eliminar</button>
            </div>
        </form>
    </div>

    <div class="footer">
        <span class="small-muted">Proyecto GLLuciaCookies - JSP puro</span>
    </div>
</div>

</body>
</html>
