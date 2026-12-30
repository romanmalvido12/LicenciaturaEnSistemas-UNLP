/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package malvido;

/**
 *
 * @author Roman Malvido
 */
public class Exploradores extends GruposColonia {
    private double costoAlquiler;

    public Exploradores (String unNombreInstructor,double unSueldoInstructor,double unCostoInscripcion,int unMaxChicos ,double unCostoAlquiler) {
        super(unNombreInstructor,unSueldoInstructor,unCostoInscripcion,unMaxChicos);
        setCostoAlquiler(unCostoAlquiler);
    }
    
    @Override
    public double obtenerGananciaNeta () {
        double aux = super.obtenerGananciaNeta();
        return (aux - getCostoAlquiler());
    }
    
    public double getCostoAlquiler() {
        return costoAlquiler;
    }

     public void setCostoAlquiler(double costoAlquiler) {
        this.costoAlquiler = costoAlquiler;
    }
    
    
    
    
}
