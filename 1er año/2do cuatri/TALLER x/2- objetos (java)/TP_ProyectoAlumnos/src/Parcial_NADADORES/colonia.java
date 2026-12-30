/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_NADADORES;

/**
 *
 * @author romanmalvido
 */
public abstract class colonia {
    
    private String nombre;
    private double sueldo;
    private double costoInscripcion;
    private chico[] vector;
    private int DF;
    private int DL;

    public colonia(String nombre, double sueldo, double costoInscripcion, int dimF) {
        this.nombre = nombre;
        this.sueldo = sueldo;
        this.costoInscripcion = costoInscripcion;
        this.DF = dimF;
        vector = new chico[dimF];
        this.DL = 0;
    }

    public boolean agregar (chico c){
        for (int i=0;i<DF;i++){
            if (vector[i] == null){
                vector[i] = c;
                DL = DL+1;
                return true;
            }
        }
             return false;    
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getSueldo() {
        return sueldo;
    }

    public void setSueldo(double sueldo) {
        this.sueldo = sueldo;
    }

    public double getCostoInscripcion() {
        return costoInscripcion;
    }

    public void setCostoInscripcion(double costoInscripcion) {
        this.costoInscripcion = costoInscripcion;
    }

    public chico[] getVector() {
        return vector;
    }

    public void setVector(chico[] vector) {
        this.vector = vector;
    }
    
    public double gananciaGeneral (){
        return ((DL * costoInscripcion) - sueldo);
    }

    @Override
    public String toString() {
        String str = "";
        str += "nombre dei inst=" + nombre + ", cantidad de chicos inscriptos: " + DL + ".\n";
        for (int i=0;i<DL;i++){
            str += "Datos del chico numero " + i + vector[i].toString();
        }
        str += "\n Ganancia neta del grupo: " + this.ganancia();
        return str;
    }
    
    
    
    public abstract boolean agregarChico(chico c);
    public abstract double ganancia ();
}
