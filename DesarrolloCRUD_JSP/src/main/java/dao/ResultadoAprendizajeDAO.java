package dao;

import config.Database;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.ResultadoAprendizaje;

public class ResultadoAprendizajeDAO {

    // Listar RAs de una asignatura concreta
    public List<ResultadoAprendizaje> listarPorAsignatura(int idAsignatura) {
        List<ResultadoAprendizaje> lista = new ArrayList<>();
        String sql = "SELECT * FROM resultados_aprendizaje WHERE id_asignatura = ?";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idAsignatura);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(new ResultadoAprendizaje(
                    rs.getInt("id"), 
                    rs.getString("descripcion"), 
                    rs.getInt("id_asignatura")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

    public void insertar(ResultadoAprendizaje ra) {
        String sql = "INSERT INTO resultados_aprendizaje (descripcion, id_asignatura) VALUES (?, ?)";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, ra.getDescripcion());
            ps.setInt(2, ra.getIdAsignatura());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
    
    // Métodos para eliminar y editar se añaden igual que en Asignatura
    // Obtener un RA específico por su ID
public ResultadoAprendizaje obtenerPorId(int id) {
    ResultadoAprendizaje ra = null;
    String sql = "SELECT * FROM resultados_aprendizaje WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                ra = new ResultadoAprendizaje(rs.getInt("id"), rs.getString("descripcion"), rs.getInt("id_asignatura"));
            }
        }
    } catch (Exception e) { e.printStackTrace(); }
    return ra;
}

// Actualizar un RA
public void actualizar(ResultadoAprendizaje ra) {
    String sql = "UPDATE resultados_aprendizaje SET descripcion = ? WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setString(1, ra.getDescripcion());
        ps.setInt(2, ra.getId());
        ps.executeUpdate();
    } catch (Exception e) { e.printStackTrace(); }
}

// Eliminar un RA
public void eliminar(int id) {
    String sql = "DELETE FROM resultados_aprendizaje WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, id);
        ps.executeUpdate();
    } catch (Exception e) { e.printStackTrace(); }
}
}