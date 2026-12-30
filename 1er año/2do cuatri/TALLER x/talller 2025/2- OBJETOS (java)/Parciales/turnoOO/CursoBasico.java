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
public class CursoBasico extends Curso{
     public CursoBasico(String nombre, double costo, String fecha, int max) {
        super(nombre, costo, fecha, max);
    }
     @Override
    public Alumno mejorDesempeño(){
        int cantidad = this.getDimL();
        int max = -1;  
        Alumno alumnoMax = null;
        Alumno alumnoActual = null;
        for(int i=0; i<cantidad;i++){
            alumnoActual = this.retornarAlumno(i+1);
            if(alumnoActual.getCantTareasCompletadas()> max){
                max = alumnoActual.getCantTareasCompletadas();
                alumnoMax = alumnoActual;
                
            }
        }
        return alumnoMax;
    }
    
}
