package com.ventaplus.controller;

import com.ventaplus.dao.UsuarioDAO;
import com.ventaplus.model.Usuario;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "HomeController", urlPatterns = {"/HomeController"})
public class HomeController extends HttpServlet {
    
    private UsuarioDAO udao = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");

        if (accion != null && accion.equals("Ingresar")) {
            String correo = request.getParameter("txtCorreo");
            String contrasena = request.getParameter("txtContra");

            // Llamamos al DAO para ver si el usuario existe
            Usuario u = udao.validar(correo, contrasena);

            if (u != null) {
                HttpSession sesion = request.getSession();
                sesion.setAttribute("usuarioLogueado", u);
                // Si existe, lo mandamos al menú principal
                request.getRequestDispatcher("principal.jsp").forward(request, response);
            } else {
                // Si no existe  lo devolvemos al login con un error
                request.setAttribute("errorLogin", "Credenciales inválidas o usuario inactivo");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String opcion = request.getParameter("opcion");
        
        if (opcion != null && opcion.equals("gestionClientes")) {
            response.sendRedirect("ClienteController?accion=listar");
        } else {
            request.getRequestDispatcher("principal.jsp").forward(request, response);
        }
    }
}