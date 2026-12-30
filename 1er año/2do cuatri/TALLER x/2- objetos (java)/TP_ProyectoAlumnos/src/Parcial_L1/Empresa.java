/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_L1;

/**
 *
 * @author romanmalvido
 */
public class Empresa {
    
    private String nombre;
    private Programador lider;
    private Programador[] vector;
    private int dimF;

    public Empresa(String nombre, Programador lider, int n) {
        this.nombre = nombre;
        this.lider = lider;
        this.vector = new Programador[n];
        this.dimF = n;
    }
    
    // a) Dado un programador y un número de puesto de trabajo X, asignar al programador a dicho puesto de trabajo de la empresa. 
    // Asuma que X es un número entre 1..N.
    
    
    public void agregarProgramador (Programador p, int x){
        vector[x-1] = p;
    }
    
    public double montoTotal (){
        double tot = 0.0;
        for (int i=0;i<dimF;i++){
            if (vector[i] != null)
                tot += vector[i].sueldoFinal() ;
        }
        tot += lider.sueldoFinal();
        return tot;
    }
    
    // c) Dado un monto M, aumentar el sueldo básico de todos los programadores en I. (incluido el lider).
    public void aumentarBasico (double m){
        lider.setSueldoBasico(lider.getSueldoBasico() + m);
        for (int i=0;i<dimF;i++){
            if (vector[i] != null)
                vector[i].setSueldoBasico(vector[i].getSueldoBasico() + m);
        }
    }

    @Override
    public String toString() {
        String tostr = "";
        tostr += "Empresa{" + nombre + ".}\n"       
        + "Programador Lider: " + lider.toString() + ". \n";
        for (int i=0;i<dimF;i++){
            if (vector[i] != null)
                tostr += "Programador " + (i+1) + ": " + vector[i].toString() + ".\n";
        }
        return tostr;
    }
    
    
    
}
