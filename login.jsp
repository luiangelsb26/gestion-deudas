<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
String error=(String)request.getAttribute("error");
String mensaje=(String)request.getAttribute("mensaje");
boolean demoMode=Boolean.parseBoolean(System.getenv().getOrDefault("DEMO_MODE","false"));
String activeTab=request.getAttribute("activeTab")==null?"login":String.valueOf(request.getAttribute("activeTab"));
%>
<!DOCTYPE html><html lang="es"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#101b32"><title>Acceso | Gestión de Deudas</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
<style>
*{box-sizing:border-box}body{margin:0;min-height:100vh;background:#f2f5fb;color:#17243b;font-family:'DM Sans',sans-serif}
.page{min-height:100vh;display:grid;grid-template-columns:.92fr 1.08fr}
.visual{position:relative;overflow:hidden;background:linear-gradient(145deg,#101b32,#1c3458 65%,#244b78);color:#fff;padding:38px clamp(26px,3.2vw,56px);display:flex;flex-direction:column;justify-content:space-between}
.visual:before,.visual:after{content:"";position:absolute;border:1px solid #ffffff12;border-radius:50%;width:460px;height:460px;right:-180px;top:16%}.visual:after{width:620px;height:620px;right:-260px;top:7%}
.brand,.copy{position:relative;z-index:1}.brand{display:flex;align-items:center;gap:13px;font:800 17px Manrope,sans-serif}.mark{width:44px;height:44px;border-radius:14px;background:linear-gradient(145deg,#7294ff,#4268db);display:grid;place-items:center;font-size:24px}
.copy{max-width:500px;margin:50px 0}.eyebrow{font-size:12px;letter-spacing:1.8px;font-weight:700;color:#a9c2ff}.copy h1{font:800 clamp(34px,4vw,54px)/1.12 Manrope,sans-serif;letter-spacing:-1.8px;margin:18px 0}.copy p{color:#c4d1e5;line-height:1.8;font-size:16px;max-width:420px}
.feature{display:flex;align-items:center;gap:12px;color:#d8e3f4;font-size:14px;margin-top:24px}.feature span{width:34px;height:34px;border:1px solid #ffffff2b;border-radius:11px;display:grid;place-items:center;color:#a9c2ff}
.main{display:flex;align-items:center;justify-content:center;padding:36px 24px}.auth{width:100%;max-width:470px}.welcome{margin-bottom:25px}.welcome h2{font:800 30px Manrope,sans-serif;letter-spacing:-1px;margin:0 0 8px}.welcome p{color:#718096;margin:0;font-size:14px}
.card-auth{background:#fff;border:1px solid #e9edf4;border-radius:22px;padding:30px;box-shadow:0 18px 55px #192d5014}
.tabs{display:flex;background:#f2f5fa;border-radius:12px;padding:5px;gap:4px;margin-bottom:24px}.tabs button{flex:1;border:0;background:transparent;color:#718096;border-radius:9px;padding:12px 8px;font-weight:700;font-size:13px}.tabs button.active{background:#fff;color:#254bba;box-shadow:0 2px 8px #15294a12}
.field{position:relative;margin-bottom:16px}.field label{font-size:13px;font-weight:700;color:#34435a;margin-bottom:8px}.field input{height:49px;border:1px solid #e5eaf2;border-radius:11px;padding:12px 14px;font-size:14px;background:#fbfcfe}.field input:focus{border-color:#7894ed;box-shadow:0 0 0 4px #4169e114;background:#fff}.toggle{position:absolute;right:10px;bottom:10px;border:0;background:transparent;color:#718096;font-size:12px;font-weight:700}
.submit{height:50px;border:0;border-radius:11px;background:linear-gradient(100deg,#4169e1,#3154c5);color:#fff;font-weight:700;font-size:14px;box-shadow:0 8px 18px #4169e133}.submit:hover{background:#3154c5}.alert{border:0;border-radius:11px;font-size:13px}.hint{text-align:center;color:#8290a3;font-size:12px;margin:15px 0 0}.register-note{background:#f5f8ff;border:1px solid #e5edff;border-radius:10px;padding:10px 12px;color:#52678e;font-size:12px;margin-bottom:16px}.hidden{display:none!important}.captcha{display:flex;justify-content:center;margin:8px 0 16px;overflow:hidden}
@media(max-width:850px){.page{grid-template-columns:1fr}.visual{display:none}.main{min-height:100vh;padding:28px 16px}.welcome{text-align:center}}@media(max-width:480px){.card-auth{padding:22px 18px}.welcome h2{font-size:26px}}
</style></head><body><div class="page">
<aside class="visual"><div class="brand"><span class="mark">⬡</span>Gestión de Deudas</div><div class="copy"><div class="eyebrow">CONTROL CLARO. DECISIONES MEJORES.</div><h1>Tu gestión financiera, en orden.</h1><p>Centraliza clientes, organiza compromisos y mantén el seguimiento de cada pago desde un solo lugar.</p><div class="feature"><span>✓</span>Información organizada y fácil de consultar</div><div class="feature"><span>↗</span>Seguimiento de cuotas y pagos</div><div class="feature"><span>⌁</span>Acceso sencillo desde cualquier dispositivo</div></div></aside>
<main class="main"><section class="auth"><div class="welcome"><h2>Bienvenido</h2><p>Ingresa a tu cuenta para continuar.</p></div><div class="card-auth">
<div class="tabs" role="tablist"><button type="button" id="tab-login" class="${activeTab.equals("register")?"":"active"}" onclick="showTab('login')">Iniciar sesión</button><button type="button" id="tab-register" class="${activeTab.equals("register")?"active":""}" onclick="showTab('register')">Crear cuenta</button></div>
${error==null?"":"<div class='alert alert-danger' role='alert'>"+error+"</div>"}
${mensaje==null?"":"<div class='alert alert-success' role='status'>"+mensaje+"</div>"}
<div id="login-panel" class="${activeTab.equals("register")?"hidden":""}"><form method="post" action="login" autocomplete="on">
<div class="field"><label for="username" class="form-label">Usuario</label><input id="username" type="text" name="username" class="form-control" placeholder="Escribe tu usuario" autocomplete="username" required></div>
<div class="field"><label for="password" class="form-label">Contraseña</label><input id="password" type="password" name="password" class="form-control" placeholder="Escribe tu contraseña" autocomplete="current-password" required><button type="button" class="toggle" onclick="togglePass('password',this)">Mostrar</button></div>
<% if (!demoMode) { %><div class="captcha"><div class="g-recaptcha" data-sitekey="<%= System.getenv().getOrDefault("RECAPTCHA_SITE_KEY", "") %>"></div></div><% } %>
<button class="submit w-100" type="submit">Entrar a mi cuenta →</button></form><p class="hint">Tu sesión está protegida. No compartas tus credenciales.</p></div>
<div id="register-panel" class="${activeTab.equals("register")?"":"hidden"}"><form method="post" action="register" autocomplete="on">
<div class="field"><label class="form-label" for="nombre">Nombre completo</label><input id="nombre" type="text" name="nombre" class="form-control" placeholder="Tu nombre y apellido" required></div>
<div class="field"><label class="form-label" for="dni">DNI</label><input id="dni" type="text" name="dni" class="form-control" maxlength="15" placeholder="Número de documento" required></div>
<div class="field"><label class="form-label" for="direccion">Dirección (opcional)</label><input id="direccion" type="text" name="direccion" class="form-control" maxlength="200" placeholder="Dirección"></div>
<div class="field"><label class="form-label" for="telefono">Teléfono (opcional)</label><input id="telefono" type="text" name="telefono" class="form-control" maxlength="20" placeholder="Teléfono"></div>
<div class="field"><label class="form-label" for="newuser">Nombre de usuario</label><input id="newuser" type="text" name="username" class="form-control" placeholder="Elige un usuario" autocomplete="username" required></div>
<div class="field"><label class="form-label" for="newpass">Contraseña</label><input id="newpass" type="password" name="password" class="form-control" placeholder="Crea una contraseña" autocomplete="new-password" minlength="8" required><button type="button" class="toggle" onclick="togglePass('newpass',this)">Mostrar</button></div>
<div class="register-note">Tu cuenta se creará con perfil de cliente.</div><button class="submit w-100" type="submit">Crear mi cuenta</button></form></div>
</div></section></main></div>
<% if (!demoMode) { %><script src="https://www.google.com/recaptcha/api.js" async defer></script><% } %>
<script>function showTab(tab){let l=tab==='login';document.getElementById('login-panel').classList.toggle('hidden',!l);document.getElementById('register-panel').classList.toggle('hidden',l);document.getElementById('tab-login').classList.toggle('active',l);document.getElementById('tab-register').classList.toggle('active',!l)}function togglePass(id,b){let f=document.getElementById(id),v=f.type==='password';f.type=v?'text':'password';b.textContent=v?'Ocultar':'Mostrar'}</script>
</body></html>