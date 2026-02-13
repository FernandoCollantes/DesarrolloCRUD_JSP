package dao;

import config.Database;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.CriterioEvaluacion;

public class CriterioEvaluacionDAO {

    public List<CriterioEvaluacion> listarPorRA(int idRa) {
        List<CriterioEvaluacion> lista = new ArrayList<>();
        String sql = "SELECT * FROM criterios_evaluacion WHERE id_ra = ?";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idRa);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(new CriterioEvaluacion(
                    rs.getInt("id"), 
                    rs.getString("descripcion"), 
                    rs.getInt("id_ra")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return lista;
    }

   public void insertar(CriterioEvaluacion ce) {
    String sql = "INSERT INTO criterios_evaluacion (descripcion, id_ra) VALUES (?, ?)";
    Connection con = null;
    try {
        con = Database.getConnection();
        // 1. Iniciamos la transacción desactivando el autocommit
        con.setAutoCommit(false); 

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, ce.getDescripcion());
            ps.setInt(2, ce.getIdRa());
            ps.executeUpdate();
            
            // 2. Si todo ha ido bien, confirmamos los cambios
            con.commit(); 
            System.out.println("Transacción completada con éxito.");
        } catch (SQLException e) {
            // 3. Si hay un error en la SQL, deshacemos cualquier cambio
            if (con != null) con.rollback();
            throw e;
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // 4. Siempre cerramos la conexión y restauramos el estado
        try {
            if (con != null) con.close();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }
}
    public void eliminar(int id) {
        String sql = "DELETE FROM criterios_evaluacion WHERE id = ?";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
    
    // Método para obtener por ID y Actualizar (Similares a los anteriores)
    // Obtener un criterio por su ID
public CriterioEvaluacion obtenerPorId(int id) {
    CriterioEvaluacion ce = null;
    String sql = "SELECT * FROM criterios_evaluacion WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                ce = new CriterioEvaluacion(rs.getInt("id"), rs.getString("descripcion"), rs.getInt("id_ra"));
            }
        }
    } catch (Exception e) { e.printStackTrace(); }
    return ce;
}

public void actualizar(CriterioEvaluacion ce) {
    String sql = "UPDATE criterios_evaluacion SET descripcion = ? WHERE id = ?";
    Connection con = null;
    try {
        con = Database.getConnection();
        // Desactivamos autocommit para iniciar la transacción manualmente
        con.setAutoCommit(false); 

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, ce.getDescripcion());
            ps.setInt(2, ce.getId());
            ps.executeUpdate();
            
            // Si la ejecución es correcta, confirmamos en la BD
            con.commit(); 
        } catch (SQLException e) {
            // Si algo falla, deshacemos cualquier cambio pendiente
            if (con != null) con.rollback();
            throw e;
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (con != null) con.close();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }
}
}