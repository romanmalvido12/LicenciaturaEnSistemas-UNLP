/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_ALUMNOS5;

/**
 *
 * @author romanmalvido
 */
public abstract class Curso {
    
    private String nombre;
    private double costo;
    private String fecha;
    private Alumno[] vector;
    private int DF;
    private int DL;

    public Curso(String nombre, double costo, String fecha, int cantalu) {
        this.nombre = nombre;
        this.costo = costo;
        this.fecha = fecha;
        this.DF = cantalu;
        this.DL = 0;
        vector = new Alumno[cantalu];
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public double getCosto() {
        return costo;
    }

    public void setCosto(double costo) {
        this.costo = costo;
    }

    public String getFecha() {
        return fecha;
    }

    public void setFecha(String fecha) {
        this.fecha = fecha;
    }
    
    public int agregarAlumno (Alumno a) {
        vector[DL] = a;
        DL = DL+1;
        return (DL);
    }
    
    public Alumno obtenerAesimo (int a){
        return vector[a-1];
    }
    
    //c) Dado el nombre de un alumno y una nota X, actualice el rendimiento del alumno con dicho nombre.
    //Actualizar el rendimiento del alumno implica: aumentar en 1 la cantidad de tareas completadas y sumar al total la
    // nota X.
    public boolean actualizarNota (String nombre, double nota){
        for (int i=0;i<DL;i++){
            if (vector[i].getNombre().equals(nombre)){
                vector[i].setTareasCompletadas(vector[i].getTareasCompletadas() + 1);
                vector[i].setSumaTotalDeNotasDeTareasCompletadas(vector[i].getSumaTotalDeNotasDeTareasCompletadas() + nota);
                return true;
            }}
        return false;
    }

    public int getDL() {
        return DL;
    }

    public Alumno[] getVector() {
        return vector;
    }

    @Override
    public String toString() {
        return "Curso{" + "nombre=" + nombre + ", costo=" + costo + ", fecha=" + fecha + '}' + this.mejorDesempeño();
    }
    
    
    
    public abstract Alumno mejorDesempeño();
}
