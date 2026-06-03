package com.ventaplus.dao;

import com.ventaplus.config.Conexion;
import com.ventaplus.model.Usuario;
import java.sql.*;

public class UsuarioDAO {
    
    // Este método viaja a la BD para validar si el correo y la contraseña existen
    public Usuario validar(String correo, String contrasena) {
        Usuario user = null;
        String sql = "SELECT * FROM usuario WHERE correo = ? AND contraseña = ? AND estado = 'A'";
        
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, correo);
            ps.setString(2, contrasena);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new Usuario();
                    user.setId(rs.getInt("id"));
                    user.setCorreo(rs.getString("correo"));
                    user.setNombres(rs.getString("nombres"));
                    user.setApellidos(rs.getString("apellidos"));
                }
            }
        } catch (Exception e) {
            System.err.println("Error al validar usuario: " + e.getMessage());
        }
        return user;
    }
}