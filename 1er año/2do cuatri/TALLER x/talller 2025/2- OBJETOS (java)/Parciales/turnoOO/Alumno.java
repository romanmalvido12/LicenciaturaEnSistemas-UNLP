/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package parciales;

/**
 *
 * @author estudiante
 */
public class Alumno{
    private String nombre;
    private int cantTareasCompletadas;
    private double sumaTotalNotas;

    public Alumno(String nombre){ 
        this.nombre = nombre;
        this.cantTareasCompletadas = 0;
        this.sumaTotalNotas = 0;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getCantTareasCompletadas() {
        return this.cantTareasCompletadas;
    }

    public double getSumaTotalNotas() {
        return this.sumaTotalNotas;
    }
    //c
    public void agregarNota(double nota){
        this.cantTareasCompletadas++;
        this.sumaTotalNotas += nota;
            
    }
    public String toString(){
        String aux;
        aux = " Nombre: " + this.nombre + 
              " | cantidad Tareas: " + this.cantTareasCompletadas +
              " | Suma total Notas: " + this.sumaTotalNotas;
        return aux;      
    }
    public double obtenerPromedio(){
        double promedio = 0;
        if(this.cantTareasCompletadas != 0 ){
            promedio = this.sumaTotalNotas / this.cantTareasCompletadas;
        }
        return promedio;
    }
 
}
