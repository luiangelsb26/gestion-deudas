<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<%
Usuario user = (Usuario) session.getAttribute("user");
if (user == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
String nombre = user.getNombre() != null && !user.getNombre().trim().isEmpty() ? user.getNombre() : user.getUsername();
boolean cliente = "CLIENTE".equals(user.getRol());
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Panel principal - Gestión de Deudas</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
:root{--ink:#17233b;--muted:#718096;--brand:#3157d5;--line:#e7ebf3;--surface:#fff;--bg:#f5f7fb}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font-family:Inter,system-ui,-apple-system,"Segoe UI",sans-serif}
.topbar{background:#17233b;box-shadow:0 5px 22px #17233b18}.navbar-brand{font-weight:750;letter-spacing:-.3px}.brand-mark{display:inline-grid;place-items:center;width:34px;height:34px;margin-right:9px;border-radius:11px;background:#ffffff1c;color:#fff;font-weight:800}
.navbar-nav .nav-link{color:#dce4f5!important;padding:.65rem .9rem!important;border-radius:9px;font-weight:550}.navbar-nav .nav-link:hover{background:#ffffff16;color:#fff!important}
.user-chip{border:1px solid #ffffff30;border-radius:999px;padding:.35rem .8rem;color:#eef2ff;font-size:.88rem}
main{max-width:1180px;margin:0 auto;padding:54px 24px}.eyebrow{color:var(--brand);font-size:.76rem;font-weight:800;letter-spacing:1.5px;text-transform:uppercase}
h1{font-size:clamp(1.8rem,4vw,2.55rem);font-weight:780;letter-spacing:-1.2px;margin:.55rem 0}.lead-copy{color:var(--muted);font-size:1.03rem;max-width:650px}
.section-title{font-size:1.05rem;font-weight:750;margin:38px 0 16px}.module-card{height:100%;display:block;padding:23px;border:1px solid var(--line);border-radius:18px;background:var(--surface);color:inherit;text-decoration:none;box-shadow:0 5px 18px #24365b08;transition:transform .18s ease,box-shadow .18s ease,border-color .18s ease}
.module-card:hover{transform:translateY(-3px);box-shadow:0 14px 30px #24365b12;border-color:#cbd6f7;color:inherit}.module-icon{display:grid;place-items:center;width:45px;height:45px;border-radius:14px;background:#edf2ff;color:var(--brand);font-size:1.25rem;margin-bottom:18px}
.module-card h2{font-size:1.08rem;font-weight:750;margin:0 0 7px}.module-card p{font-size:.9rem;color:var(--muted);margin:0;line-height:1.5}.arrow{float:right;color:#9aa8c1;font-size:1.2rem}
.welcome-panel{padding:30px;border-radius:22px;background:linear-gradient(120deg,#233b83,#3157d5);color:#fff;box-shadow:0 14px 35px #3157d526}
.welcome-panel .eyebrow{color:#c9d6ff}.welcome-panel p{color:#e0e8ff;margin:0}.welcome-tag{display:inline-block;margin-top:18px;padding:7px 12px;border-radius:999px;background:#ffffff1c;color:#fff;font-size:.83rem}
footer{max-width:1180px;margin:0 auto;padding:0 24px 28px;color:#98a2b3;font-size:.82rem}
@media(max-width:767px){main{padding:34px 18px}.welcome-panel{padding:24px}.navbar-nav .nav-link{padding:.55rem .7rem!important}.user-chip{display:inline-block;margin:8px 0}}
</style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark topbar">
 <div class="container-fluid px-lg-4">
  <a class="navbar-brand d-flex align-items-center" href="index"><span class="brand-mark">GD</span>Gestión de Deudas</a>
  <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Abrir menú"><span class="navbar-toggler-icon"></span></button>
  <div class="collapse navbar-collapse" id="navbarNav">
   <ul class="navbar-nav me-auto">
    <% if (cliente) { %>
    <li class="nav-item"><a class="nav-link" href="deudas">Mis deudas</a></li>
    <% } else { %>
    <li class="nav-item"><a class="nav-link" href="clientes">Clientes</a></li>
    <li class="nav-item"><a class="nav-link" href="deudas">Deudas</a></li>
    <li class="nav-item"><a class="nav-link" href="pagos">Pagos</a></li>
    <li class="nav-item"><a class="nav-link" href="reporte">Reportes</a></li>
    <% } %>
   </ul>
   <div class="d-lg-flex align-items-center gap-3">
    <span class="user-chip">Hola, <%= nombre %></span>
    <a class="nav-link" href="logout">Cerrar sesión</a>
   </div>
  </div>
 </div>
</nav>
<main>
 <section class="welcome-panel">
  <div class="eyebrow">Panel principal</div>
  <h1>¡Bienvenido, <%= nombre %>!</h1>
  <p>Administra tu información de forma sencilla desde los accesos del sistema.</p>
  <span class="welcome-tag"><%= cliente ? "Área de cliente" : "Área de administración" %></span>
 </section>
 <h2 class="section-title">Accesos rápidos</h2>
 <div class="row g-3">
  <% if (cliente) { %>
  <div class="col-12 col-md-6 col-lg-4"><a class="module-card" href="deudas"><span class="arrow">↗</span><div class="module-icon">▤</div><h2>Mis deudas</h2><p>Consulta tus deudas y revisa la información disponible.</p></a></div>
  <% } else { %>
  <div class="col-12 col-md-6 col-lg-3"><a class="module-card" href="clientes"><span class="arrow">↗</span><div class="module-icon">♙</div><h2>Clientes</h2><p>Accede al módulo de gestión de clientes.</p></a></div>
  <div class="col-12 col-md-6 col-lg-3"><a class="module-card" href="deudas"><span class="arrow">↗</span><div class="module-icon">▤</div><h2>Deudas</h2><p>Consulta y administra los registros de deuda.</p></a></div>
  <div class="col-12 col-md-6 col-lg-3"><a class="module-card" href="pagos"><span class="arrow">↗</span><div class="module-icon">＄</div><h2>Pagos</h2><p>Revisa el módulo de pagos registrados.</p></a></div>
  <div class="col-12 col-md-6 col-lg-3"><a class="module-card" href="reporte"><span class="arrow">↗</span><div class="module-icon">▥</div><h2>Reportes</h2><p>Consulta los reportes del sistema.</p></a></div>
  <% } %>
 </div>
</main>
<footer>Gestión de Deudas · Panel de trabajo</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
