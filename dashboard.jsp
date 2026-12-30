<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<%
Usuario user = (Usuario) session.getAttribute("user");
if (user == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
%>
<!DOCTYPE html>
<html><head><meta charset="utf-8"><title>Inicio - Gestión de Deudas</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head><body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark"><div class="container-fluid">
<a class="navbar-brand" href="index">Gestión de Deudas</a>
<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"><span class="navbar-toggler-icon"></span></button>
<div class="collapse navbar-collapse" id="navbarNav"><ul class="navbar-nav me-auto">
<% if ("CLIENTE".equals(user.getRol())) { %><li class="nav-item"><a class="nav-link" href="deudas">Mis Deudas</a></li><% } else { %>
<li class="nav-item"><a class="nav-link" href="clientes">Clientes</a></li><li class="nav-item"><a class="nav-link" href="deudas">Deudas</a></li><li class="nav-item"><a class="nav-link" href="pagos">Pagos</a></li><li class="nav-item"><a class="nav-link" href="reporte">Reporte</a></li><% } %>
</ul><ul class="navbar-nav ms-auto"><li class="nav-item"><span class="nav-link">Hola, <%= user.getNombre() != null ? user.getNombre() : user.getUsername() %></span></li><li class="nav-item"><a class="nav-link" href="logout">Cerrar sesión</a></li></ul></div></div></nav>
<div class="container mt-5 text-center"><h1>Bienvenido al sistema de Gestión de Deudas</h1><p>Utiliza el menú superior para continuar.</p></div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script></body></html>
