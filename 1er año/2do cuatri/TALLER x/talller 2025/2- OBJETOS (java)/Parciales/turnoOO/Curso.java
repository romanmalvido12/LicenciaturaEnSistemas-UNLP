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
public abstract class Curso {
    private String nombre;
    private double costo;
    private String fecha;
    private Alumno[] alumnos;
    private int dimF;
    private int dimL;
    
    public Curso(String nombre, double costo, String fecha, int M) {
        this.nombre = nombre;
        this.costo = costo;
        this.fecha = fecha;
        this.dimF = M;
        this.dimL = 0;
        this.alumnos = new Alumno[dimF];
    }
     
    public int getDimF() {
        return dimF;
    }
    
    public int getDimL() {
        return dimL;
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
    
    /*
    a) Inscribir un alumno al curso, agregándolo al mismo,
    y retornar el número que indica su orden de inscripción. Asuma que hay lugar.
    Ejemplo: el primer inscripto tendrá número de orden 1, el siguiente 2, y así siguiendo. (+1)
    
    */
    public int inscribirAlumno(Alumno a){
        alumnos[dimL++] = a;
        return dimL;
    }
    //b) Dado un valor A, obtener al A-ésimo alumno inscrito en el curso. 
    // Asuma que A está en un rango válido de posiciones.
    public Alumno retornarAlumno(int A){
        return alumnos[A-1];
    }
    /*
    c) Dado el nombre de un alumno y una nota X, 
    actualice el rendimiento del alumno con dicho nombre.
Actuactualizar el rendimiento del alumno implica: aumentar en 1 
    la cantidad de tareas completadas y sumar al total la nota X.
    */
    public void incrementarNotaAlumno(String nombre, double nota){
        int pos = 0;
        Alumno a = alumnos[pos];
        while(pos < this.dimL && !a.getNombre().equals(nombre)){
            pos++;
            a = alumnos[pos];  
        }
        if(a.getNombre().equals(nombre)){
            a.agregarNota(nota); 
        }
    }
    /*
    el nombre, costo de inscripción, 
    la fecha de comienzo y todos los datos del alumno con mejor desempeño del curso,
    según corresponda:
    */
    @Override
    public String toString(){
        Alumno a = this.mejorDesempeño();
        String aux = " Nombre: " + this.nombre +
                     " | Costo :" + this.costo +
                     " | Fecha :" + this.fecha +
                     " | Alumno: " + a.toString();
        return aux;
    }
    
    public abstract Alumno mejorDesempeño();
    
    
    public static void main(String[] args) {
        // TODO code application logic here
        /*
         Realice un programa que instancie un curso Básico y un curso Avanzado. 
        Inscriba algunos alumnos a cada uno.
        Actualice el rendimiento de algunos alumnos de cada curso. 
        Compruebe el correcto funcionamiento del método 2.d.
        */
        Alumno a1 = new Alumno("Juan");
        Alumno a2 = new Alumno("Pedro");
        Alumno a3 = new Alumno("Choto");
        
        CursoAvanzado CA = new CursoAvanzado("Java",500.0,"17/11/24",8,"POO");
        CursoBasico CB = new CursoBasico("Molestar a Fabro",1.0,"20/5/24",6);
        
        CA.inscribirAlumno(a1);
        CA.inscribirAlumno(a2);
        CA.inscribirAlumno(a3);
        
        CB.inscribirAlumno(a1);
        CB.inscribirAlumno(a2);
        CB.inscribirAlumno(a3);
        
        CA.incrementarNotaAlumno("Juan", 9);
        
        CA.incrementarNotaAlumno("Pedro", 8);
        CA.incrementarNotaAlumno("Pedro", 8);
        CA.incrementarNotaAlumno("Pedro", 8);
        
        CA.incrementarNotaAlumno("Choto", 4);
        
        System.out.println(CA.toString());
        System.out.println(CB.toString());
        
    }
    
    
  
}
