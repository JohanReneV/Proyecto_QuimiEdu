package com.quimiedu.model;

public class Respuesta {
    private int id;
    private int preguntaId;
    private String texto;
    private boolean correcta;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getPreguntaId() { return preguntaId; }
    public void setPreguntaId(int preguntaId) { this.preguntaId = preguntaId; }
    public String getTexto() { return texto; }
    public void setTexto(String texto) { this.texto = texto; }
    public boolean isCorrecta() { return correcta; }
    public void setCorrecta(boolean correcta) { this.correcta = correcta; }
}
