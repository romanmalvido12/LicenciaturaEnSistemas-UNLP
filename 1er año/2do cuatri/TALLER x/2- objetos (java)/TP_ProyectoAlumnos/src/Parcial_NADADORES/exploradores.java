/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_NADADORES;

/**
 *
 * @author romanmalvido
 */
public class exploradores extends colonia{
    
    private double costoAlquiler;

    public exploradores(double costoAlquiler, String nombre, double sueldo, double costoInscripcion, int dimF) {
        super(nombre, sueldo, costoInscripcion, dimF);
        this.costoAlquiler = costoAlquiler;
    }

    public double getCostoAlquiler() {
        return costoAlquiler;
    }

    public void setCostoAlquiler(double costoAlquiler) {
        this.costoAlquiler = costoAlquiler;
    }
    
    public boolean agregarChico (chico c){
        return super.agregar(c);   
    }
    
    public double ganancia (){
        return (super.gananciaGeneral() - costoAlquiler);
    }
    
    
    
}
