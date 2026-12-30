/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_ALUMNOS5;

/**
 *
 * @author romanmalvido
 */
public class Alumno {
 
    private String nombre;
    private int tareasCompletadas;
    private double sumaTotalDeNotasDeTareasCompletadas;

    public Alumno(String nombre) {
        this.nombre = nombre;
        this.tareasCompletadas = 0;
        this.sumaTotalDeNotasDeTareasCompletadas = 0.0;
    }

    

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getTareasCompletadas() {
        return tareasCompletadas;
    }

    public void setTareasCompletadas(int tareasCompletadas) {
        this.tareasCompletadas = tareasCompletadas;
    }

    public double getSumaTotalDeNotasDeTareasCompletadas() {
        return sumaTotalDeNotasDeTareasCompletadas;
    }

    public void setSumaTotalDeNotasDeTareasCompletadas(double sumaTotalDeNotasDeTareasCompletadas) {
        this.sumaTotalDeNotasDeTareasCompletadas = sumaTotalDeNotasDeTareasCompletadas;
    }

    @Override
    public String toString() {
        return "Alumno{" + "nombre=" + nombre + ", tareasCompletadas=" + tareasCompletadas + ", sumaTotalDeNotasDeTareasCompletadas=" + sumaTotalDeNotasDeTareasCompletadas + '}';
    }
    
}
