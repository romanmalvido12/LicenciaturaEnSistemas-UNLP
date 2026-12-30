/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_NADADORES;

/**
 *
 * @author romanmalvido
 */
public class nadadores extends colonia{
    
    private String  nombreBañero;
    private double sueldoBañero;

    public nadadores(String nombreBañero, double sueldoBañero, String nombre, double sueldo, double costoInscripcion, int dimF) {
        super(nombre, sueldo, costoInscripcion,dimF);
        this.nombreBañero = nombreBañero;
        this.sueldoBañero = sueldoBañero;
    }

    public String getNombreBañero() {
        return nombreBañero;
    }

    public void setNombreBañero(String nombreBañero) {
        this.nombreBañero = nombreBañero;
    }

    public double getSueldoBañero() {
        return sueldoBañero;
    }

    public void setSueldoBañero(double sueldoBañero) {
        this.sueldoBañero = sueldoBañero;
    }
    
    public boolean agregarChico (chico c){
        if (c.isSabeNadar())
            return super.agregar(c);
        else 
            return false;
    }
    
    public double ganancia (){
        return (super.gananciaGeneral() - sueldoBañero);
    }
    
    
    
}
