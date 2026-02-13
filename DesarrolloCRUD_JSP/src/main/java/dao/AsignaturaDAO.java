
package dao;
import config.Database;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Asignatura;
/**
 *
 * @author DAW2
 */
public class AsignaturaDAO {

    // Método para listar todas las asignaturas 
    public List<Asignatura> listarAsignaturas() {
        List<Asignatura> asignaturas = new ArrayList<>();
        String sql = "SELECT * FROM asignaturas";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                asignaturas.add(new Asignatura(
                    rs.getInt("id"), 
                    rs.getString("nombre"), 
                    rs.getString("codigo")
                )); 
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
        return asignaturas;
    }

    // Método para insertar una nueva asignatura 
    public void insertarAsignatura(Asignatura asignatura) {
        String sql = "INSERT INTO asignaturas (nombre, codigo) VALUES (?, ?)"; 
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, asignatura.getNombre()); 
            ps.setString(2, asignatura.getCodigo());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    // Método para eliminar una asignatura
public void eliminarAsignatura(int id) {
    String sql = "DELETE FROM asignaturas WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, id);
        ps.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
}

// Método para obtener una sola asignatura (necesario para editar)
public Asignatura obtenerPorId(int id) {
    Asignatura a = null;
    String sql = "SELECT * FROM asignaturas WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                a = new Asignatura(rs.getInt("id"), rs.getString("nombre"), rs.getString("codigo"));
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return a;
}

// Método para actualizar los datos
public void actualizarAsignatura(Asignatura asignatura) {
    String sql = "UPDATE asignaturas SET nombre = ?, codigo = ? WHERE id = ?";
    try (Connection con = Database.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {
        ps.setString(1, asignatura.getNombre());
        ps.setString(2, asignatura.getCodigo());
        ps.setInt(3, asignatura.getId());
        ps.executeUpdate();
    } catch (Exception e) {
        e.printStackTrace();
    }
}
    
    
}
