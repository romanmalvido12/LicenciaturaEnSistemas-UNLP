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
public abstract class GruposColonia {
    private String nombreInstructor;
    private double sueldoInstructor;
    private double costoInscripcion;
    private int maxChicos;
    private Chico [] chicosInscriptos;
    private int dimL;
    
    public GruposColonia (String unNombreInstructor, double unSueldoInstructor, double unCostoInscripcion, int unMaxChicos) {
        setNombreInstructor(unNombreInstructor);
        setSueldoInstructor(unSueldoInstructor);
        setCostoInscripcion(unCostoInscripcion);
        setMaxChicos(unMaxChicos);
        chicosInscriptos = new Chico [unMaxChicos];
        setDimL(0);
    }
    
    public boolean agregarChico (Chico unChico) {
        chicosInscriptos[dimL] = unChico;
        dimL = dimL + 1;
        return true;
    }
    
    public double obtenerGananciaNeta(){
        return ((dimL * getCostoInscripcion()) - getSueldoInstructor());
    }

    public boolean esRentable () {
           if (this.obtenerGananciaNeta() > 5000)
               return true;
           else
               return false;
    }
    
    //getters y setters
    public String getNombreInstructor() {
        return nombreInstructor;
    }

    public void setNombreInstructor(String nombreInstructor) {
        this.nombreInstructor = nombreInstructor;
    }

    public double getSueldoInstructor() {
        return sueldoInstructor;
    }

    public void setSueldoInstructor(double sueldoInstructor) {
        this.sueldoInstructor = sueldoInstructor;
    }

    public double getCostoInscripcion() {
        return costoInscripcion;
    }

    public void setCostoInscripcion(double costoInscripcion) {
        this.costoInscripcion = costoInscripcion;
    }

    public int getMaxChicos() {
        return maxChicos;
    }

    public void setMaxChicos(int maxChicos) {
        this.maxChicos = maxChicos;
    }

    public int getDimL() {
        return dimL;
    }

    public void setDimL(int dimL) {
        this.dimL = dimL;
    }
    
    
    

    public String toString () {
    String aux = "Nombre del instr: " + getNombreInstructor() + ". Cantidad de chicos inscriptos: " + getDimL() + ". ";
    int i;
        for (i=0;i<getDimL();i++){
            aux += "El chico " + chicosInscriptos[i].getNombre() + " con tel: " + chicosInscriptos[i].getTelefono() + " sabe nadar? = " + chicosInscriptos[i].getSabeNadar();
        }
        aux += "Y LA GANANCIA NETA ES:  " + this.obtenerGananciaNeta();
        return aux;     
    }
   
}
