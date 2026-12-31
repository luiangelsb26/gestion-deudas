<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
String error=(String)request.getAttribute("error");
String mensaje=(String)request.getAttribute("mensaje");
boolean demoMode=Boolean.parseBoolean(System.getenv().getOrDefault("DEMO_MODE","false"));
String activeTab=request.getAttribute("activeTab")!=null?String.valueOf(request.getAttribute("activeTab")):(request.getParameter("tab")!=null?request.getParameter("tab"):"login");
boolean registerTab="register".equals(activeTab);
%>
<!DOCTYPE html><html lang="es"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#101b32"><title>Acceso | Gestión de Deudas</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
<style>
:root{--ink:#17243b;--muted:#718096;--blue:#4169e1;--line:#e4eaf3}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;background:radial-gradient(circle at 78% 12%,#e6edff 0,transparent 34%),#f3f6fc;color:var(--ink);font-family:'DM Sans',sans-serif}
.page{min-height:100vh;display:grid;grid-template-columns:minmax(340px,.92fr) minmax(480px,1.08fr)}
.visual{position:relative;isolation:isolate;overflow:hidden;background:linear-gradient(150deg,#101b32 0%,#192d4d 58%,#24517e 100%);color:#fff;padding:clamp(30px,4vw,58px);display:flex;flex-direction:column;justify-content:space-between}
.visual:before,.visual:after{content:"";position:absolute;z-index:-1;border:1px solid #ffffff13;border-radius:50%;width:480px;height:480px;right:-210px;top:13%}
.visual:after{width:650px;height:650px;right:-300px;top:4%;border-color:#ffffff0b}
.brand{display:flex;align-items:center;gap:13px;font:800 17px Manrope,sans-serif;letter-spacing:-.3px}
.mark{width:46px;height:46px;border-radius:15px;background:linear-gradient(145deg,#7d9aff,#4169e1);display:grid;place-items:center;font-size:25px;box-shadow:0 12px 28px #06132e55}
.copy{max-width:500px;margin:65px 0}
.eyebrow{display:inline-flex;align-items:center;gap:9px;font-size:11px;letter-spacing:1.7px;font-weight:800;color:#b5c9ff}
.eyebrow:before{content:"";width:24px;height:2px;background:#7e9cff;border-radius:2px}
.copy h1{font:800 clamp(36px,4.1vw,57px)/1.1 Manrope,sans-serif;letter-spacing:-2px;margin:20px 0 18px;max-width:490px}
.copy p{color:#c7d4e8;line-height:1.8;font-size:15px;max-width:410px}
.feature{display:flex;align-items:center;gap:13px;color:#e0e9f7;font-size:13px;margin-top:22px}
.feature span{flex:0 0 36px;width:36px;height:36px;border:1px solid #ffffff30;border-radius:12px;display:grid;place-items:center;color:#b9ccff;background:#ffffff08;font-size:15px}
.main{display:flex;align-items:center;justify-content:center;padding:clamp(28px,5vw,76px)}
.auth{width:100%;max-width:460px}
.welcome{margin:0 0 26px 2px}
.welcome h2{font:800 34px Manrope,sans-serif;letter-spacing:-1.3px;margin:0 0 7px;color:#17243b}
.welcome p{color:#7b8799;margin:0;font-size:14px}
.card-auth{background:#fff;border:1px solid #e8edf5;border-radius:24px;padding:clamp(22px,3vw,34px);box-shadow:0 24px 70px #1a31551a,0 3px 10px #1a315508}
.tabs{display:flex;background:#f1f4f9;border:1px solid #edf1f7;border-radius:14px;padding:5px;gap:5px;margin-bottom:26px}
.tabs button,.tabs a{flex:1;display:flex;align-items:center;justify-content:center;text-decoration:none;min-height:44px;border:0;background:transparent;color:#748197;border-radius:10px;padding:11px 8px;font-weight:700;font-size:13px;transition:background .18s,color .18s,box-shadow .18s}
.tabs button:hover,.tabs a:hover{color:#3154bd}
.tabs button.active,.tabs a.active{background:#fff;color:#244bb7;box-shadow:0 3px 12px #1a315514}
.field{position:relative;margin-bottom:18px}
.field label{font-size:13px;font-weight:700;color:#35445a;margin-bottom:8px}
.field input{height:51px;border:1px solid var(--line);border-radius:12px;padding:12px 14px;font-size:14px;background:#fbfcfe;transition:border-color .18s,box-shadow .18s,background .18s}
.field input::placeholder{color:#a4afbd}
.field input:focus{border-color:#7894ed;box-shadow:0 0 0 4px #4169e116;background:#fff}
.toggle{position:absolute;right:11px;bottom:11px;border:0;background:transparent;color:#64748b;font-size:12px;font-weight:700;padding:5px 7px;border-radius:7px}
.toggle:hover{background:#eef2ff;color:#3154bd}
.submit{min-height:51px;border:0;border-radius:12px;background:linear-gradient(105deg,#4b72e9,#3154c5);color:#fff;font-weight:700;font-size:14px;box-shadow:0 9px 20px #4169e12e;transition:transform .18s,box-shadow .18s,filter .18s}
.submit:hover{filter:brightness(.97);transform:translateY(-1px);box-shadow:0 12px 24px #4169e13b}
.submit:focus-visible,.tabs button:focus-visible,.toggle:focus-visible{outline:3px solid #9bb2ff;outline-offset:3px}
.alert{border:0;border-radius:12px;font-size:13px;padding:12px 14px}
.hint{text-align:center;color:#8a96a7;font-size:12px;line-height:1.5;margin:16px 0 0}
.register-note{background:#f5f8ff;border:1px solid #e5edff;border-radius:11px;padding:11px 13px;color:#52678e;font-size:12px;margin-bottom:16px}
.hidden{display:none!important}
.captcha{display:flex;justify-content:center;margin:8px 0 16px;overflow:hidden}
@media(max-width:850px){.page{grid-template-columns:1fr}.visual{display:none}.main{min-height:100vh;padding:30px 18px}.auth{max-width:440px}.welcome{text-align:center;margin-left:0}}
@media(max-width:480px){.main{padding:22px 14px}.card-auth{padding:22px 18px;border-radius:19px}.welcome h2{font-size:29px}.welcome{margin-bottom:21px}}
@media(prefers-reduced-motion:reduce){*,*:before,*:after{transition:none!important;scroll-behavior:auto!important}}
</style></head><body><div class="page">
<aside class="visual"><div class="brand"><span class="mark">⬡</span>Gestión de Deudas</div><div class="copy"><div class="eyebrow">CONTROL CLARO. DECISIONES MEJORES.</div><h1>Tu gestión financiera, en orden.</h1><p>Centraliza clientes, organiza compromisos y mantén el seguimiento de cada pago desde un solo lugar.</p><div class="feature"><span>✓</span>Información organizada y fácil de consultar</div><div class="feature"><span>↗</span>Seguimiento de cuotas y pagos</div><div class="feature"><span>⌁</span>Acceso sencillo desde cualquier dispositivo</div></div></aside>
<main class="main"><section class="auth"><div class="welcome"><h2>Bienvenido</h2><p>Ingresa a tu cuenta para continuar.</p></div><div class="card-auth">
<div class="tabs" role="tablist"><a id="tab-login" class="<%= registerTab ? "" : "active" %>" href="login.jsp?tab=login">Iniciar sesión</a><a id="tab-register" class="<%= registerTab ? "active" : "" %>" href="login.jsp?tab=register">Crear cuenta</a></div>
${error==null?"":"<div class='alert alert-danger' role='alert'>"+error+"</div>"}
${mensaje==null?"":"<div class='alert alert-success' role='status'>"+mensaje+"</div>"}
<div id="login-panel" class="<%= registerTab ? "hidden" : "" %>"><form method="post" action="login" autocomplete="on">
<div class="field"><label for="username" class="form-label">Usuario</label><input id="username" type="text" name="username" class="form-control" placeholder="Escribe tu usuario" autocomplete="username" required></div>
<div class="field"><label for="password" class="form-label">Contraseña</label><input id="password" type="password" name="password" class="form-control" placeholder="Escribe tu contraseña" autocomplete="current-password" required><button type="button" class="toggle" data-toggle-password="password">Mostrar</button></div>
<% if (!demoMode) { %><div class="captcha"><div class="g-recaptcha" data-sitekey="<%= System.getenv().getOrDefault("RECAPTCHA_SITE_KEY", "") %>"></div></div><% } %>
<button class="submit w-100" type="submit">Entrar a mi cuenta →</button></form><p class="hint">Tu sesión está protegida. No compartas tus credenciales.</p></div>
<div id="register-panel" class="<%= registerTab ? "" : "hidden" %>"><form method="post" action="register" autocomplete="on">
<div class="field"><label class="form-label" for="nombre">Nombre completo</label><input id="nombre" type="text" name="nombre" class="form-control" placeholder="Tu nombre y apellido" required></div>
<div class="field"><label class="form-label" for="dni">DNI</label><input id="dni" type="text" name="dni" class="form-control" maxlength="15" placeholder="Número de documento" required></div>
<div class="field"><label class="form-label" for="direccion">Dirección (opcional)</label><input id="direccion" type="text" name="direccion" class="form-control" maxlength="200" placeholder="Dirección"></div>
<div class="field"><label class="form-label" for="telefono">Teléfono (opcional)</label><input id="telefono" type="text" name="telefono" class="form-control" maxlength="20" placeholder="Teléfono"></div>
<div class="field"><label class="form-label" for="newuser">Nombre de usuario</label><input id="newuser" type="text" name="username" class="form-control" placeholder="Elige un usuario" autocomplete="username" required></div>
<div class="field"><label class="form-label" for="newpass">Contraseña</label><input id="newpass" type="password" name="password" class="form-control" placeholder="Crea una contraseña" autocomplete="new-password" minlength="8" required><button type="button" class="toggle" data-toggle-password="newpass">Mostrar</button></div>
<div class="register-note">Tu cuenta se creará con perfil de cliente.</div><button class="submit w-100" type="submit">Crear mi cuenta</button></form></div>
</div></section></main></div>
<% if (!demoMode) { %><script src="https://www.google.com/recaptcha/api.js" async defer></script><% } %>
<script>
document.addEventListener('DOMContentLoaded', function () {
  function showTab(tab) {
    const login = tab === 'login';
    document.getElementById('login-panel').classList.toggle('hidden', !login);
    document.getElementById('register-panel').classList.toggle('hidden', login);
    document.getElementById('tab-login').classList.toggle('active', login);
    document.getElementById('tab-register').classList.toggle('active', !login);
  }
  document.querySelectorAll('[data-tab]').forEach(function (button) {
    button.addEventListener('click', function () { showTab(button.dataset.tab); });
  });
  document.querySelectorAll('[data-toggle-password]').forEach(function (button) {
    button.addEventListener('click', function () {
      const field = document.getElementById(button.dataset.togglePassword);
      const visible = field.type === 'password';
      field.type = visible ? 'text' : 'password';
      button.textContent = visible ? 'Ocultar' : 'Mostrar';
    });
  });
});
</script>
</body></html>