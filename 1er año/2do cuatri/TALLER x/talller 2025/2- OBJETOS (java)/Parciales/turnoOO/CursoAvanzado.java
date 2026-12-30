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
public class CursoAvanzado extends Curso {
    private String descripcion;
    
    public String getDescripcion() {
        return descripcion;
    }

    public CursoAvanzado(String nombre, double costo, String fecha, int dimF, String descripcion) {
        super(nombre, costo, fecha, dimF); 
        this.descripcion = descripcion;
    }
    
    @Override
    public Alumno mejorDesempeño(){
        int cantidad = this.getDimL();
        double max = -1;  
        Alumno alumnoMax = null;
        Alumno alumnoActual = null;
        for(int i=0; i<cantidad;i++){
            alumnoActual = this.retornarAlumno(i+1);
            if(alumnoActual.obtenerPromedio()> max){
                max = alumnoActual.obtenerPromedio();
                alumnoMax = alumnoActual;
            }
            
        }
        return alumnoMax;
    }


}
