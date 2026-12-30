package controller;

import dao.UsuarioDAO;
import util.Conexion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/register")
public class RegistroServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String nombre = req.getParameter("nombre");
        String dni = req.getParameter("dni");
        String direccion = req.getParameter("direccion");
        String telefono = req.getParameter("telefono");

        if (username == null || username.isBlank() || password == null || password.length() < 8
                || nombre == null || nombre.isBlank() || dni == null || dni.isBlank()) {
            req.setAttribute("error", "Completa los campos obligatorios. La contraseña debe tener al menos 8 caracteres.");
            req.setAttribute("activeTab", "register");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        boolean creado = false;
        try (Connection conn = Conexion.getConnection()) {
            if (conn != null) {
                UsuarioDAO dao = new UsuarioDAO(conn);
                creado = dao.crearUsuario(username.trim(), password, "CLIENTE",
                        nombre.trim(), dni.trim(), direccion, telefono);
            }
        } catch (Exception e) {
            getServletContext().log("Error al registrar usuario", e);
        }

        if (creado) {
            req.setAttribute("mensaje", "¡Cuenta creada correctamente! Ya puedes iniciar sesión.");
            req.setAttribute("activeTab", "login");
        } else {
            req.setAttribute("error", "No se pudo crear la cuenta. Comprueba que el usuario no exista e inténtalo nuevamente.");
            req.setAttribute("activeTab", "register");
        }
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}