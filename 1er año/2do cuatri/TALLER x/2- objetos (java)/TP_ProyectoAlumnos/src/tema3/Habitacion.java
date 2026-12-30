/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Habitacion {
    
    private double costo;
    private boolean ocupada;
    private Cliente c;

    public Habitacion() {
    }

    public Habitacion(double costo, boolean ocupada, Cliente c) {
        this.costo = costo;
        this.ocupada = ocupada;
        this.c = c;
    }

    public double getCosto() {
        return costo;
    }

    public void setCosto(double costo) {
        this.costo = costo;
    }

    public boolean isOcupada() {
        return ocupada;
    }

    public void setOcupada(boolean ocupada) {
        this.ocupada = ocupada;
    }

    public Cliente getC() {
        return c;
    }

    public void setC(Cliente c) {
        this.c = c;
    }

    @Override
    public String toString() {
        if(ocupada == true)
            return ("costo=" + costo + ", ocupada? =" + ocupada + ", info cliente=" + c.toString());
        else 
            return ("costo=" + costo + ", ocupada? =" + ocupada);
    }
    
    
    
    
    
    
    
}
