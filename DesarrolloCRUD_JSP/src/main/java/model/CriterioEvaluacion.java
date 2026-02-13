package model;

public class CriterioEvaluacion {
    private int id;
    private String descripcion;
    private int idRa; // Llave foránea hacia Resultado de Aprendizaje

    public CriterioEvaluacion() {}

    public CriterioEvaluacion(int id, String descripcion, int idRa) {
        this.id = id;
        this.descripcion = descripcion;
        this.idRa = idRa;
    }

    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public int getIdRa() { return idRa; }
    public void setIdRa(int idRa) { this.idRa = idRa; }
}