/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_L1;

/**
 *
 * @author romanmalvido
 */
public class Programador {
    
    private String nombre;
    private int dni;
    private double sueldoBasico;
    private int lineasPorHora;
    private String lenguaje;

    public Programador(String nombre, int dni, double sueldoBasico, int lineasPorHora, String lenguaje) {
        this.nombre = nombre;
        this.dni = dni;
        this.sueldoBasico = sueldoBasico;
        this.lineasPorHora = lineasPorHora;
        this.lenguaje = lenguaje;
    }
    
    public double sueldoFinal (){
        if (lineasPorHora > 200)
            return sueldoBasico + 50000;
        else
            return sueldoBasico;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getDni() {
        return dni;
    }

    public void setDni(int dni) {
        this.dni = dni;
    }

    public double getSueldoBasico() {
        return sueldoBasico;
    }

    public void setSueldoBasico(double sueldoBasico) {
        this.sueldoBasico = sueldoBasico;
    }

    public int getLineasPorHora() {
        return lineasPorHora;
    }

    public void setLineasPorHora(int lineasPorHora) {
        this.lineasPorHora = lineasPorHora;
    }

    public String getLenguaje() {
        return lenguaje;
    }

    public void setLenguaje(String lenguaje) {
        this.lenguaje = lenguaje;
    }

    @Override
    public String toString() {
        return "Programador{" + "nombre=" + nombre + ", dni=" + dni + ", sueldoBasico=" + sueldoBasico + ", lineasPorHora=" + lineasPorHora + ", lenguaje=" + lenguaje + '}';
    }
       
    
    
}
