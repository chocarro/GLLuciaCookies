<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.Cookie" %>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado de la operación</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>

<div class="container">
    <header class="app-header">
        <h1>Resultado de la operación</h1>
    </header>

    <div class="card result">
        <%
            // Obtener parámetros del formulario
            String nombre = request.getParameter("cookieName");
            String valor = request.getParameter("cookieValue");
            String accion = request.getParameter("action");
            String mensaje = "";

            Cookie[] cookies = request.getCookies();

            if (accion != null && nombre != null && !nombre.trim().isEmpty()) {
                switch (accion) {
                    case "crear":
                        Cookie nueva = new Cookie(nombre, valor != null ? valor : "");
                        nueva.setMaxAge(60 * 60); // 1 hora
                        response.addCookie(nueva);
                        mensaje = "✅ Cookie creada correctamente.";
                        break;

                    case "ver":
                        boolean encontrada = false;
                        if (cookies != null) {
                            for (Cookie c : cookies) {
                                if (c.getName().equals(nombre)) {
                                    mensaje = "🍪 Cookie encontrada: " + c.getName() + " = " + c.getValue();
                                    encontrada = true;
                                    break;
                                }
                            }
                        }
                        if (!encontrada) mensaje = "⚠️ No existe una cookie con ese nombre.";
                        break;

                    case "modificar":
                        boolean modificada = false;
                        if (cookies != null) {
                            for (Cookie c : cookies) {
                                if (c.getName().equals(nombre)) {
                                    c.setValue(valor);
                                    c.setMaxAge(60 * 60);
                                    response.addCookie(c);
                                    modificada = true;
                                    mensaje = "🔄 Cookie modificada correctamente.";
                                    break;
                                }
                            }
                        }
                        if (!modificada) mensaje = "⚠️ No se encontró la cookie para modificar.";
                        break;

                    case "eliminar":
                        boolean eliminada = false;
                        if (cookies != null) {
                            for (Cookie c : cookies) {
                                if (c.getName().equals(nombre)) {
                                    c.setMaxAge(0);
                                    response.addCookie(c);
                                    eliminada = true;
                                    mensaje = "🗑️ Cookie eliminada correctamente.";
                                    break;
                                }
                            }
                        }
                        if (!eliminada) mensaje = "⚠️ No existe una cookie con ese nombre.";
                        break;
                }
            } else {
                mensaje = "⚠️ No se ha especificado el nombre de la cookie.";
            }
        %>

        <% if (mensaje.contains("✅") || mensaje.contains("🔄")) { %>
            <div class="msg-success"><p><%= mensaje %></p></div>
        <% } else if (mensaje.contains("🗑️") || mensaje.contains("⚠️")) { %>
            <div class="msg-error"><p><%= mensaje %></p></div>
        <% } else { %>
            <div class="msg-info"><p><%= mensaje %></p></div>
        <% } %>
    </div>

    <div class="footer">
        <a href="index.jsp" class="btn btn-ghost">← Volver</a>
        <span class="small-muted">GLLuciaCookies © 2025</span>
    </div>
</div>

</body>
</html>
