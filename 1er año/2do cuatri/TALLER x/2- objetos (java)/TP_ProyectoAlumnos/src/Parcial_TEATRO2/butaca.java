/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_TEATRO2;

/**
 *
 * @author romanmalvido
 */
public class butaca {
    
    private String descriptor;
    private double precio;
    private boolean ocupada;

    public butaca(String descriptor, double precio, boolean ocupada) {
        this.descriptor = descriptor;
        this.precio = precio;
        this.ocupada = ocupada;
    }

    public String getDescriptor() {
        return descriptor;
    }

    public void setDescriptor(String descriptor) {
        this.descriptor = descriptor;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    public boolean isOcupada() {
        return ocupada;
    }

    public void setOcupada(boolean ocupada) {
        this.ocupada = ocupada;
    }

    @Override
    public String toString() {
        return "{" + "descriptor=" + descriptor + ", precio=" + precio + ", ocupada=" + ocupada + '}';
    }
    
    
    
}
