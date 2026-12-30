/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Autor {
    
    private String nombre;
    private String biografia;
    private String origen;

    public Autor(String nombre, String biografia, String origen) {
        this.nombre = nombre;
        this.biografia = biografia;
        this.origen = origen;
    }
    

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String unnombre) {
        this.nombre = unnombre;
    }

    public String getBiografia() {
        return biografia;
    }

    public void setBiografia(String unabiografia) {
        this.biografia = unabiografia;
    }

    public String getOrigen() {
        return origen;
    }

    public void setOrigen(String unorigen) {
        this.origen = unorigen;
    }
    
    public String toString (){
        return (nombre + biografia + origen);
    }
    
}
