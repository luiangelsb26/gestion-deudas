<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String error = (String) request.getAttribute("error");
    String mensaje = (String) request.getAttribute("mensaje");
    boolean demoMode = Boolean.parseBoolean(System.getenv().getOrDefault("DEMO_MODE", "false"));
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#101b32">
    <title>Acceso | Gestión de Deudas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
    <style>
      :root{--navy:#101b32;--navy2:#182744;--ink:#17243b;--muted:#718096;--blue:#4169e1;--line:#e5eaf2;--paper:#fff}
      *{box-sizing:border-box} body{margin:0;min-height:100vh;background:#f3f6fb;color:var(--ink);font-family:'DM Sans',sans-serif}
      .page{min-height:100vh;display:grid;grid-template-columns:minmax(300px, .92fr) 1.08fr}
      .visual{position:relative;overflow:hidden;background:linear-gradient(145deg,#101b32 0%,#1b3154 60%,#244b78 100%);color:#fff;padding:54px clamp(34px,6vw,92px);display:flex;flex-direction:column;justify-content:space-between}
      .visual:before,.visual:after{content:"";position:absolute;border:1px solid rgba(255,255,255,.1);border-radius:50%;width:460px;height:460px;right:-180px;top:16%}
      .visual:after{width:620px;height:620px;right:-260px;top:7%;border-color:rgba(255,255,255,.06)}
      .brand{position:relative;z-index:1;display:flex;align-items:center;gap:13px;font-family:Manrope,sans-serif;font-weight:800;letter-spacing:-.4px}
      .brand-mark{width:44px;height:44px;border-radius:14px;background:linear-gradient(145deg,#7294ff,#4268db);display:grid;place-items:center;box-shadow:0 10px 26px #07152e66}
      .brand-mark svg{width:24px;height:24px}
      .visual-copy{position:relative;z-index:1;max-width:510px;margin:70px 0}
      .eyebrow{font-size:12px;text-transform:uppercase;letter-spacing:2px;font-weight:700;color:#a9c2ff}
      .visual h1{font-family:Manrope,sans-serif;font-size:clamp(34px,4.1vw,56px);line-height:1.12;letter-spacing:-2px;font-weight:800;margin:18px 0}
      .visual-copy p{color:#c4d1e5;line-height:1.8;font-size:16px;max-width:420px}
      .feature{display:flex;align-items:center;gap:12px;color:#d8e3f4;font-size:14px;margin-top:28px}
      .feature-icon{width:34px;height:34px;border:1px solid #ffffff2b;border-radius:11px;display:grid;place-items:center;color:#a9c2ff}
      .visual-foot{position:relative;z-index:1;color:#9fb0c9;font-size:12px}
      .main{display:flex;align-items:center;justify-content:center;padding:42px 24px}
      .auth{width:100%;max-width:470px}
      .mobile-brand{display:none}
      .welcome{margin-bottom:26px}.welcome h2{font:800 30px Manrope,sans-serif;letter-spacing:-1px;margin:0 0 8px}.welcome p{color:var(--muted);margin:0;font-size:14px}
      .auth-card{background:var(--paper);border:1px solid #e9edf4;border-radius:22px;padding:30px;box-shadow:0 18px 55px rgba(25,45,80,.08)}
      .tabs{display:flex;background:#f2f5fa;border-radius:12px;padding:5px;gap:4px;margin-bottom:26px}
      .tabs button{flex:1;border:0;background:transparent;color:#718096;border-radius:9px;padding:11px 12px;font-weight:700;font-size:13px;transition:.2s}
      .tabs button.active{background:#fff;color:#254bba;box-shadow:0 2px 8px #15294a12}
      .form-label{font-size:13px;font-weight:700;color:#34435a;margin-bottom:8px}
      .field{position:relative;margin-bottom:18px}.field .form-control{height:49px;border:1px solid var(--line);border-radius:11px;padding:12px 14px;font-size:14px;background:#fbfcfe}
      .field .form-control:focus{border-color:#7894ed;box-shadow:0 0 0 4px #4169e114;background:#fff}
      .field .form-control::placeholder{color:#a6b0bf}
      .password-toggle{position:absolute;right:10px;top:34px;border:0;background:transparent;color:#8390a3;padding:5px 7px;font-size:12px;font-weight:700}
      .password-toggle:hover{color:#3156c7}
      .submit{height:50px;border:0;border-radius:11px;background:linear-gradient(100deg,#4169e1,#3154c5);color:#fff;font-weight:700;font-size:14px;box-shadow:0 8px 18px #4169e133;transition:transform .2s,box-shadow .2s}
      .submit:hover{transform:translateY(-1px);box-shadow:0 11px 22px #4169e144;background:linear-gradient(100deg,#365ed8,#2849b7)}
      .hint{font-size:12px;color:#8290a3;text-align:center;margin:16px 0 0;line-height:1.6}
      .alert{border:0;border-radius:11px;font-size:13px}
      .register-note{background:#f5f8ff;border:1px solid #e5edff;border-radius:10px;padding:11px 13px;color:#52678e;font-size:12px;margin:2px 0 17px}
      .captcha-wrap{display:flex;justify-content:center;overflow:hidden;margin:8px 0 18px}
      .hidden{display:none!important}
      @media(max-width:850px){.page{grid-template-columns:1fr}.visual{display:none}.main{min-height:100vh;padding:34px 18px}.mobile-brand{display:flex;justify-content:center;margin-bottom:35px}.welcome{text-align:center}}
      @media(max-width:480px){.auth-card{padding:22px 18px;border-radius:18px}.welcome h2{font-size:26px}}
    </style>
</head>
<body>
<div class="page">
  <aside class="visual">
    <div class="brand"><span class="brand-mark"><svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 7.5 12 3l8 4.5v9L12 21l-8-4.5z"/><path d="M8 12h8M12 8v8"/></svg></span><span>Gestión de Deudas</span></div>
    <div class="visual-copy">
      <div class="eyebrow">Control claro. Decisiones mejores.</div>
      <h1>Tu gestión financiera, en orden.</h1>
      <p>Centraliza clientes, organiza compromisos y mantén el seguimiento de cada pago desde un solo lugar.</p>
      <div class="feature"><span class="feature-icon">✓</span><span>Información organizada y fácil de consultar</span></div>
      <div class="feature"><span class="feature-icon">↗</span><span>Seguimiento de cuotas y pagos</span></div>
      <div class="feature"><span class="feature-icon">⌁</span><span>Acceso sencillo desde cualquier dispositivo</span></div>
    </div>
    <div class="visual-foot">PLATAFORMA DE ADMINISTRACIÓN · DEMO</div>
  </aside>
  <main class="main">
    <section class="auth">
      <div class="mobile-brand brand"><span class="brand-mark"><svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 7.5 12 3l8 4.5v9L12 21l-8-4.5z"/><path d="M8 12h8M12 8v8"/></svg></span><span>Gestión de Deudas</span></div>
      <div class="welcome"><h2>Bienvenido</h2><p>Ingresa a tu cuenta para continuar.</p></div>
      <div class="auth-card">
        <div class="tabs" role="tablist" aria-label="Acceso a la cuenta">
          <button type="button" class="active" id="tab-login" role="tab" aria-selected="true" aria-controls="panel-login" onclick="showPanel('login')">Iniciar sesión</button>
          <button type="button" id="tab-register" role="tab" aria-selected="false" aria-controls="panel-register" onclick="showPanel('register')">Crear cuenta</button>
        </div>
        <% if (error != null) { %><div class="alert alert-danger" role="alert"><%= error %></div><% } %>
        <% if (mensaje != null) { %><div class="alert alert-success" role="status"><%= mensaje %></div><% } %>
        <div id="panel-login" role="tabpanel" aria-labelledby="tab-login">
          <form method="post" action="login" autocomplete="on">
            <div class="field"><label class="form-label" for="login-user">Usuario</label><input id="login-user" type="text" name="username" class="form-control" placeholder="Escribe tu usuario" autocomplete="username" required></div>
            <div class="field"><label class="form-label" for="login-pass">Contraseña</label><input id="login-pass" type="password" name="password" class="form-control" placeholder="Escribe tu contraseña" autocomplete="current-password" required><button class="password-toggle" type="button" onclick="togglePassword('login-pass',this)" aria-label="Mostrar contraseña">Mostrar</button></div>
            <% if (!demoMode) { %><div class="captcha-wrap"><div class="g-recaptcha" data-sitekey="<%= System.getenv().getOrDefault("RECAPTCHA_SITE_KEY", "") %>"></div></div><% } %>
            <button class="submit w-100" type="submit">Entrar a mi cuenta <span aria-hidden="true">→</span></button>
          </form>
          <p class="hint">Tu sesión está protegida. No compartas tus credenciales.</p>
        </div>
        <div id="panel-register" class="hidden" role="tabpanel" aria-labelledby="tab-register">
          <form method="post" action="register" autocomplete="on">
            <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
            <div class="field"><label class="form-label" for="reg-name">Nombre completo</label><input id="reg-name" type="text" name="nombre" class="form-control" placeholder="Tu nombre y apellido" autocomplete="name" required></div>
            <div class="field"><label class="form-label" for="reg-dni">DNI</label><input id="reg-dni" type="text" name="dni" class="form-control" maxlength="15" placeholder="Número de documento" required></div>
            <div class="field"><label class="form-label" for="reg-address">Dirección</label><input id="reg-address" type="text" name="direccion" class="form-control" maxlength="200" placeholder="Dirección (opcional)" autocomplete="street-address"></div>
            <div class="field"><label class="form-label" for="reg-phone">Teléfono</label><input id="reg-phone" type="text" name="telefono" class="form-control" maxlength="20" placeholder="Teléfono (opcional)" autocomplete="tel"></div>
            <div class="field"><label class="form-label" for="reg-user">Nombre de usuario</label><input id="reg-user" type="text" name="username" class="form-control" placeholder="Elige un usuario" autocomplete="username" required></div>
            <div class="field"><label class="form-label" for="reg-pass">Contraseña</label><input id="reg-pass" type="password" name="password" class="form-control" placeholder="Crea una contraseña" autocomplete="new-password" required><button class="password-toggle" type="button" onclick="togglePassword('reg-pass',this)" aria-label="Mostrar contraseña">Mostrar</button></div>
            <div class="register-note">La cuenta creada desde aquí tendrá el perfil de <strong>CLIENTE</strong>.</div>
            <button class="submit w-100" type="submit">Crear mi cuenta <span aria-hidden="true">→</span></button>
          </form>
        </div>
      </div>
    </section>
  </main>
</div>
<% if (!demoMode) { %><script src="https://www.google.com/recaptcha/api.js" async defer></script><% } %>
<script>
function showPanel(which){
 const login=which==='login';
 document.getElementById('panel-login').classList.toggle('hidden',!login);
 document.getElementById('panel-register').classList.toggle('hidden',login);
 document.getElementById('tab-login').classList.toggle('active',login);
 document.getElementById('tab-register').classList.toggle('active',!login);
 document.getElementById('tab-login').setAttribute('aria-selected',String(login));
 document.getElementById('tab-register').setAttribute('aria-selected',String(!login));
}
function togglePassword(id,button){
 const field=document.getElementById(id); const visible=field.type==='password';
 field.type=visible?'text':'password'; button.textContent=visible?'Ocultar':'Mostrar';
 button.setAttribute('aria-label',visible?'Ocultar contraseña':'Mostrar contraseña');
}
</script>
</body>
</html>
