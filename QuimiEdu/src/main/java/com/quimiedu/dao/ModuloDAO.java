package com.quimiedu.dao;

import com.quimiedu.config.DBConnection;
import com.quimiedu.model.Modulo;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ModuloDAO {
    public List<Modulo> listar() {
        List<Modulo> modulos = new ArrayList<>();
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement("SELECT * FROM modulos ORDER BY id"); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) modulos.add(map(rs));
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return modulos;
    }

    public Modulo buscar(int id) {
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement("SELECT * FROM modulos WHERE id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    private Modulo map(ResultSet rs) throws SQLException {
        Modulo m = new Modulo();
        m.setId(rs.getInt("id"));
        m.setNombre(rs.getString("nombre"));
        m.setDescripcion(rs.getString("descripcion"));
        m.setContenidoHtml(rs.getString("contenido_html"));
        return m;
    }
}
