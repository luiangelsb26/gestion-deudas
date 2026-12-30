# Gestión de Deudas — Demo web

Aplicación Java/Jakarta EE para registrar clientes, deudas, cuotas y pagos.

## Despliegue
El Dockerfile de la raíz extrae `gestion_deuda_source.zip`, compila con Maven y ejecuta el WAR en Tomcat 10.1.

Variables de entorno de Render:
- `DATABASE_URL`: `jdbc:postgresql://db.sikklxfgxcloyfeklrrn.supabase.co:5432/postgres?currentSchema=gestion_deuda&sslmode=require`
- `DB_USER`: usuario PostgreSQL (normalmente `postgres`)
- `DB_PASSWORD`: contraseña de Supabase
- `DEMO_MODE`: `true` para demostración (omite reCAPTCHA)

No introduzcas datos personales ni financieros reales. Proyecto de demostración.
