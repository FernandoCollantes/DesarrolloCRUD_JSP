package model;

public class ResultadoAprendizaje {
    private int id;
    private String descripcion;
    private int idAsignatura; // Llave foránea

    public ResultadoAprendizaje() {}

    public ResultadoAprendizaje(int id, String descripcion, int idAsignatura) {
        this.id = id;
        this.descripcion = descripcion;
        this.idAsignatura = idAsignatura;
    }

    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public int getIdAsignatura() { return idAsignatura; }
    public void setIdAsignatura(int idAsignatura) { this.idAsignatura = idAsignatura; }
}