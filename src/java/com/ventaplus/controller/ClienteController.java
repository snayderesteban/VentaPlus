package com.ventaplus.controller;

import com.ventaplus.dao.ClienteDAO;
import com.ventaplus.model.Cliente;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ClienteController", urlPatterns = {"/ClienteController"})
public class ClienteController extends HttpServlet {
    
    private ClienteDAO cdao = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");

        // Si no hay acción, o la acción es "listar", mostramos la tabla
        if (accion == null || accion.equals("listar")) {
            List<Cliente> clientes = cdao.listar();
            request.setAttribute("listaClientes", clientes);
            request.getRequestDispatcher("gestionClientes.jsp").forward(request, response);
            
        } else if (accion.equals("Buscar")) {
            String dniBuscar = request.getParameter("txtDniBuscar");
            List<Cliente> clientes = cdao.buscarPorDni(dniBuscar);
            request.setAttribute("listaClientes", clientes);
            request.getRequestDispatcher("gestionClientes.jsp").forward(request, response);
            
        } else if (accion.equals("cargar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Cliente c = cdao.listarId(id);
            request.setAttribute("clienteSeleccionado", c);
            request.getRequestDispatcher("actualizarCliente.jsp").forward(request, response);
            
        } else if (accion.equals("GuardarNuevo")) {
            Cliente c = new Cliente();
            c.setDni(request.getParameter("txtDni"));
            c.setNombres(request.getParameter("txtNombres"));
            c.setApellidoPaterno(request.getParameter("txtApePat"));
            c.setApellidoMaterno(request.getParameter("txtApeMat"));
            c.setTelefono(request.getParameter("txtTel"));
            c.setCorreo(request.getParameter("txtCorreo"));
            c.setEstado(request.getParameter("txtEstado"));

            cdao.agregar(c);
            response.sendRedirect("ClienteController?accion=listar");
            
        } else if (accion.equals("ActualizarCliente")) {
            Cliente c = new Cliente();
            c.setId(Integer.parseInt(request.getParameter("txtId")));
            c.setDni(request.getParameter("txtDni"));
            c.setNombres(request.getParameter("txtNombres"));
            c.setApellidoPaterno(request.getParameter("txtApePat"));
            c.setApellidoMaterno(request.getParameter("txtApeMat"));
            c.setTelefono(request.getParameter("txtTel"));
            c.setCorreo(request.getParameter("txtCorreo"));
            c.setEstado(request.getParameter("txtEstado"));

            cdao.actualizar(c);
            response.sendRedirect("ClienteController?accion=listar");
            
        } else if (accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            cdao.eliminarLogico(id);
            response.sendRedirect("ClienteController?accion=listar");
        }
    }
}