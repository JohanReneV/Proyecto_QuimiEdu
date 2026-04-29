package com.quimiedu.dao;

import com.quimiedu.config.DBConnection;
import com.quimiedu.model.Pregunta;
import com.quimiedu.model.Respuesta;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PreguntaDAO {
    public List<Pregunta> listar() {
        List<Pregunta> preguntas = new ArrayList<>();
        String sql = "SELECT p.*, m.nombre modulo_nombre FROM preguntas p JOIN modulos m ON p.modulo_id=m.id ORDER BY p.id";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) preguntas.add(mapPregunta(rs, false));
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return preguntas;
    }

    public List<Pregunta> aleatoriasPorModulo(int moduloId, int limite) {
        List<Pregunta> preguntas = new ArrayList<>();
        String sql = "SELECT p.*, m.nombre modulo_nombre FROM preguntas p JOIN modulos m ON p.modulo_id=m.id WHERE p.modulo_id=? ORDER BY RAND() LIMIT ?";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, moduloId);
            ps.setInt(2, limite);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Pregunta p = mapPregunta(rs, true);
                    p.setRespuestas(respuestas(p.getId()));
                    preguntas.add(p);
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return preguntas;
    }

    public Pregunta buscar(int id) {
        String sql = "SELECT p.*, m.nombre modulo_nombre FROM preguntas p JOIN modulos m ON p.modulo_id=m.id WHERE p.id=?";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapPregunta(rs, false);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    public void guardarConRespuestas(Pregunta p, String[] textos, int correctaIndex) {
        String sql = "INSERT INTO preguntas(modulo_id, enunciado, retroalimentacion) VALUES(?,?,?)";
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, p.getModuloId());
            ps.setString(2, p.getEnunciado());
            ps.setString(3, p.getRetroalimentacion());
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) insertarRespuestas(cn, keys.getInt(1), textos, correctaIndex);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public void actualizarConRespuestas(Pregunta p, String[] textos, int correctaIndex) {
        try (Connection cn = DBConnection.getConnection()) {
            try (PreparedStatement ps = cn.prepareStatement("UPDATE preguntas SET modulo_id=?, enunciado=?, retroalimentacion=? WHERE id=?")) {
                ps.setInt(1, p.getModuloId());
                ps.setString(2, p.getEnunciado());
                ps.setString(3, p.getRetroalimentacion());
                ps.setInt(4, p.getId());
                ps.executeUpdate();
            }
            try (PreparedStatement del = cn.prepareStatement("DELETE FROM respuestas WHERE pregunta_id=?")) {
                del.setInt(1, p.getId());
                del.executeUpdate();
            }
            insertarRespuestas(cn, p.getId(), textos, correctaIndex);
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public void eliminar(int id) {
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement("DELETE FROM preguntas WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public Respuesta buscarRespuesta(int id) {
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement("SELECT * FROM respuestas WHERE id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Respuesta r = new Respuesta();
                    r.setId(rs.getInt("id"));
                    r.setPreguntaId(rs.getInt("pregunta_id"));
                    r.setTexto(rs.getString("texto"));
                    r.setCorrecta(rs.getBoolean("correcta"));
                    return r;
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    public List<Respuesta> respuestas(int preguntaId) {
        List<Respuesta> respuestas = new ArrayList<>();
        try (Connection cn = DBConnection.getConnection(); PreparedStatement ps = cn.prepareStatement("SELECT * FROM respuestas WHERE pregunta_id=? ORDER BY id")) {
            ps.setInt(1, preguntaId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Respuesta r = new Respuesta();
                    r.setId(rs.getInt("id"));
                    r.setPreguntaId(rs.getInt("pregunta_id"));
                    r.setTexto(rs.getString("texto"));
                    r.setCorrecta(rs.getBoolean("correcta"));
                    respuestas.add(r);
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return respuestas;
    }

    private void insertarRespuestas(Connection cn, int preguntaId, String[] textos, int correctaIndex) throws SQLException {
        try (PreparedStatement ps = cn.prepareStatement("INSERT INTO respuestas(pregunta_id, texto, correcta) VALUES(?,?,?)")) {
            for (int i = 0; i < textos.length; i++) {
                if (textos[i] == null || textos[i].trim().isEmpty()) continue;
                ps.setInt(1, preguntaId);
                ps.setString(2, textos[i]);
                ps.setBoolean(3, i == correctaIndex);
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private Pregunta mapPregunta(ResultSet rs, boolean simple) throws SQLException {
        Pregunta p = new Pregunta();
        p.setId(rs.getInt("id"));
        p.setModuloId(rs.getInt("modulo_id"));
        p.setModuloNombre(rs.getString("modulo_nombre"));
        p.setEnunciado(rs.getString("enunciado"));
        p.setRetroalimentacion(rs.getString("retroalimentacion"));
        return p;
    }
}
