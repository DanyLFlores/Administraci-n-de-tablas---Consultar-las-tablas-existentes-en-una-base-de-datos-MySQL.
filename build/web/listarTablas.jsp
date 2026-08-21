<%-- 
    Document   : listarTablas
    Created on : 20 ago 2026, 8:04:41 p. m.
    Author     : danil
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Administración de Tablas</title>
    <style>
    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
        min-height: 100vh;
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #eef2ff 0%, #f5f3ff 45%, #ecfeff 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 30px 15px;
    }

    .contenedor {
        width: 100%;
        max-width: 620px;
        background: #ffffff;
        border-radius: 18px;
        box-shadow: 0 20px 45px rgba(99, 102, 241, 0.12);
        padding: 36px 40px 40px;
        border: 1px solid #e5e7eb;
    }

    h1 {
        color: #312e81;
        font-size: 1.6rem;
        margin-bottom: 6px;
    }

    p.subtitulo {
        color: #6b7280;
        margin-bottom: 26px;
        font-size: 0.95rem;
    }

    .tabla-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: #f8fafc;
        border: 1.5px solid #e2e8f0;
        border-radius: 10px;
        padding: 14px 18px;
        margin-bottom: 12px;
        transition: border-color 0.2s ease, background 0.2s ease;
    }

    .tabla-item:hover {
        border-color: #a5b4fc;
        background: #eef2ff;
    }

    .tabla-nombre {
        color: #1e293b;
        font-family: 'Consolas', 'Courier New', monospace;
        font-size: 0.95rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .tabla-nombre .icono { color: #6366f1; }

    button.eliminar {
        background: linear-gradient(135deg, #fb7185, #e11d48);
        color: #fff;
        border: none;
        padding: 8px 18px;
        border-radius: 8px;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }

    button.eliminar:hover {
        transform: translateY(-1px);
        box-shadow: 0 6px 16px rgba(225, 29, 72, 0.3);
    }

    .vacio {
        color: #94a3b8;
        text-align: center;
        padding: 30px 0;
        font-size: 0.9rem;
    }

    .resultado {
        margin-top: 20px;
        padding: 16px 20px;
        border-radius: 12px;
        animation: aparecer 0.35s ease;
        border-left: 5px solid;
        font-size: 0.9rem;
        line-height: 1.5;
    }

    @keyframes aparecer {
        from { opacity: 0; transform: translateY(-8px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    .resultado.exito { background: #f0fdf4; border-color: #22c55e; color: #15803d; }
    .resultado.error { background: #fef2f2; border-color: #ef4444; color: #b91c1c; }
</style>
</head>
<body>
    <div class="contenedor">
        <h1>🗄️ Administración de Tablas</h1>
        <p class="subtitulo">Consulta las tablas de tu base de datos y elimínalas si lo necesitas.</p>

        <%
            List<String> tablas = (List<String>) request.getAttribute("tablas");
            if (tablas == null || tablas.isEmpty()) {
        %>
        <div class="vacio">No hay tablas disponibles en la base de datos.</div>
        <%
            } else {
                for (String tabla : tablas) {
        %>
        <div class="tabla-item">
            <span class="tabla-nombre"><span class="icono">▤</span> <%= tabla %></span>
            <form action="eliminar-tabla" method="post"
                  onsubmit="return confirm('¿Seguro que deseas eliminar la tabla \'<%= tabla %>\'? Esta acción no se puede deshacer.');">
                <input type="hidden" name="tabla" value="<%= tabla %>">
                <button type="submit" class="eliminar">Eliminar</button>
            </form>
        </div>
        <%
                }
            }
        %>

        <%
            Object exitoObj = request.getAttribute("exito");
            String mensaje = (String) request.getAttribute("mensaje");
            String error = (String) request.getAttribute("error");

            if (mensaje != null) {
                boolean exito = exitoObj != null && (Boolean) exitoObj;
                String clase = exito ? "exito" : "error";
        %>
        <div class="resultado <%= clase %>"><%= mensaje %></div>
        <%
            } else if (error != null) {
        %>
        <div class="resultado error"><%= error %></div>
        <%
            }
        %>
    </div>
</body>
</html>