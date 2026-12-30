/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_UNLP6;

/**
 *
 * @author romanmalvido
 */
public abstract class Sistema {
    
    private String nombreCarrera;
    private String facultad;
    private int añoCreacion;
    private int[][] matriz;
    private int trimestres;           // Trimestres = filas = i
    private int años;                 // Años = columnas = j

    public Sistema(String nombreCarrera, String facultad, int añoCreacion, int años) {
        this.nombreCarrera = nombreCarrera;
        this.facultad = facultad;
        this.añoCreacion = añoCreacion;
        this.años = años;
        this.trimestres = 4;
        this.matriz = new int[4][años];
        inicializarMatriz();
    }
    
    public void inicializarMatriz() {
        for (int i=0;i<trimestres;i++){
            for (int j=0;j<años;j++){
                matriz[i][j] = -1;
            }
        }
    }

    public String getNombre() {
        return nombreCarrera;
    }

    public void setNombre(String nombre) {
        this.nombreCarrera = nombre;
    }

    public String getFacultad() {
        return facultad;
    }

    public void setFacultad(String facultad) {
        this.facultad = facultad;
    }

    public int getAño() {
        return añoCreacion;
    }

    public void setAño(int año) {
        this.añoCreacion = año;
    }

    public int getTrimestres() {
        return trimestres;
    }

    public void setTrimestres(int trimestres) {
        this.trimestres = trimestres;
    }

    public int getAños() {
        return años;
    }

    public void setAños(int años) {
        this.años = años;
    }
 
    public void registrarUnTrimestre (int año, int tri, int egre){
        int pos = año - añoCreacion;
        matriz[tri - 1][pos] = egre;
    }
    
    public int obtenerCantidad (int año, int tri){
        int pos = año - añoCreacion;
        return matriz[tri - 1][pos];
    }
    
    public int cantTriconXegresados (int cant){
        int cont = 0;
        int tot = años * trimestres;
        for (int i=0;i<tot;i++){
            if (matriz[i/años][i%años] == cant)
                cont = cont + 1;
        }
        return cont;
    }

    @Override
    public String toString() {
        return "Carrera{" + "nombreCarrera=" + nombreCarrera + ", facultad=" + facultad + ", a\u00f1oCreacion=" + añoCreacion + '}';
    }

    public int[][] getMatriz() {
        return matriz;
    }
    
    
    
}
