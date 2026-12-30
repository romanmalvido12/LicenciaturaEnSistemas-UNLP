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
public class Nadadores extends GruposColonia {
    private String nombreBañero;
    private double sueldoBañero;

    public Nadadores (String unNombreInstructor,double unSueldoInstructor,double unCostoInscripcion,int unMaxChicos ,String unNombreBañero, double unSueldoBañero) {
        super(unNombreInstructor,unSueldoInstructor,unCostoInscripcion,unMaxChicos);
        setNombreBañero(unNombreBañero);
        setSueldoBañero(unSueldoBañero);
    }
    
    public boolean agregarChico (Chico unChico) {
        if (unChico.getSabeNadar()){
            super.agregarChico(unChico);
            return true;
        }
        else return false;
    }
    
     @Override
    public double obtenerGananciaNeta () {
        double aux = super.obtenerGananciaNeta();
        return (aux - getSueldoBañero());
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
    
   
    
}
