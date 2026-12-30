/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_ALUMNOS5;

/**
 *
 * @author romanmalvido
 */
public class Avanzado extends Curso{
    
    private String conocimientosPrevios;

    public Avanzado(String conocimientosPrevios, String nombre, double costo, String fecha, int cantalu) {
        super(nombre, costo, fecha, cantalu);
        this.conocimientosPrevios = conocimientosPrevios;
    }

    public String getConocimientosPrevios() {
        return conocimientosPrevios;
    }

    public void setConocimientosPrevios(String conocimientosPrevios) {
        this.conocimientosPrevios = conocimientosPrevios;
    }

    public Alumno mejorDesempeño(){
        Alumno[] v = super.getVector();
        Alumno mejor = v[0];
        double promtemporal;
        double mejorprom = v[0].getSumaTotalDeNotasDeTareasCompletadas() / v[0].getTareasCompletadas();
        for (int i=1;i<super.getDL();i++){
            promtemporal = v[i].getSumaTotalDeNotasDeTareasCompletadas() / v[i].getTareasCompletadas();
            if (promtemporal > mejorprom){
                mejor = v[i];
                mejorprom = promtemporal;
            }
        }
        return mejor;   
    }
    
    
    
}
