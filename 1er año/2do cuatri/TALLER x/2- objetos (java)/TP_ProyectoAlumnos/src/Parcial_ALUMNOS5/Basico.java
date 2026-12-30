/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_ALUMNOS5;

/**
 *
 * @author romanmalvido
 */
public class Basico extends Curso{

    public Basico(String nombre, double costo, String fecha, int cantalu) {
        super(nombre, costo, fecha, cantalu);
    }
    
    public Alumno mejorDesempeño(){
    Alumno[] v = super.getVector();
    Alumno mejor = v[0];
        for (int i=1;i<super.getDL();i++){
            if (v[i].getTareasCompletadas() > mejor.getTareasCompletadas())
                mejor = v[i];
        }
        return mejor;
    }
    
    
    
}
