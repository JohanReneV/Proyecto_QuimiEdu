package com.quimiedu.dao;

import com.quimiedu.config.DBConnection;
import com.quimiedu.model.Estadistica;
import com.quimiedu.model.Resultado;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ResultadoDAO {
    public void guardarResultado(int usuarioId, int moduloId, double calificacion, int correctas, int total) {
        String evalSql = "INSERT INTO evaluaciones(usuario_id, modulo_id, fecha) VALUES(?,?,NOW())";
        String resSql = "INSERT INTO resultados(evaluacion_id, calificacion, correctas, total) VALUES(?,?,?,?)";
        try (Connection cn = DBConnection.getConnection()) {
            cn.setAutoCommit(false);
            try (PreparedStatement eval = cn.prepareStatement(evalSql, Statement.RETURN_GENERATED_KEYS)) {
                eval.setInt(1, usuarioId);
                eval.setInt(2, moduloId);
                eval.executeUpdate();
                try (ResultSet keys = eval.getGeneratedKeys(); PreparedStatement res = cn.prepareStatement(resSql)) {
                    keys.next();
                    res.setInt(1, keys.getInt(1));
                    res.setDouble(2, calificacion);
                    res.setInt(3, correctas);
                    res.setInt(4, total);
                    res.executeUpdate();
                }
            }
            cn.commit();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public List<Resultado> porUsuario(int usuarioId) {
        List<Resultado> lista = new ArrayList<>();
        String sql = "SELECT u.nombre estudiante, m.nombre modulo, r.calificacion, r.correctas, r.total, e.fecha " +
                "FROM resultados r JOIN evaluaciones e ON r.evaluacion_id=e.id JOIN usuarios u ON e.usuario_id=u.id " +
                "JOIN modulos m ON e.modulo_id=m.id WHERE u.id=? ORDER BY e.fecha DESC";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, usuarioId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) lista.add(mapResultado(rs));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public List<Resultado> todos() {
        List<Resultado> lista = new ArrayList<>();
        String sql = "SELECT u.nombre estudiante, m.nombre modulo, r.calificacion, r.correctas, r.total, e.fecha " +
                "FROM resultados r JOIN evaluaciones e ON r.evaluacion_id=e.id JOIN usuarios u ON e.usuario_id=u.id " +
                "JOIN modulos m ON e.modulo_id=m.id ORDER BY e.fecha DESC";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) lista.add(mapResultado(rs));
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public List<Estadistica> estadisticas() {
        List<Estadistica> lista = new ArrayList<>();
        String sql = "SELECT m.nombre modulo, AVG(r.calificacion) promedio, MIN(r.calificacion) minimo, MAX(r.calificacion) maximo, " +
                "AVG(CASE WHEN r.calificacion >= 3.0 THEN 1 ELSE 0 END) * 100 aprobacion " +
                "FROM resultados r JOIN evaluaciones e ON r.evaluacion_id=e.id JOIN modulos m ON e.modulo_id=m.id GROUP BY m.id, m.nombre";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Estadistica e = new Estadistica();
                e.setModulo(rs.getString("modulo"));
                e.setPromedio(rs.getDouble("promedio"));
                e.setMinimo(rs.getDouble("minimo"));
                e.setMaximo(rs.getDouble("maximo"));
                e.setAprobacion(rs.getDouble("aprobacion"));
                lista.add(e);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    private Resultado mapResultado(ResultSet rs) throws SQLException {
        Resultado r = new Resultado();
        r.setEstudiante(rs.getString("estudiante"));
        r.setModulo(rs.getString("modulo"));
        r.setCalificacion(rs.getDouble("calificacion"));
        r.setCorrectas(rs.getInt("correctas"));
        r.setTotal(rs.getInt("total"));
        Timestamp fecha = rs.getTimestamp("fecha");
        if (fecha != null) r.setFecha(fecha.toLocalDateTime());
        return r;
    }
}
