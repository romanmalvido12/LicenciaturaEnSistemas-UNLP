/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_L1;

/**
 *
 * @author romanmalvido
 */
public class Lider extends Programador{
    
    private int antiguedad;
    private int cantProyectos;

    public Lider(int antiguedad, int cantProyectos, String nombre, int dni, double sueldoBasico, int lineasPorHora, String lenguaje) {
        super(nombre, dni, sueldoBasico, lineasPorHora, lenguaje);
        this.antiguedad = antiguedad;
        this.cantProyectos = cantProyectos;
    }

    public int getAntiguedad() {
        return antiguedad;
    }

    public void setAntiguedad(int antiguedad) {
        this.antiguedad = antiguedad;
    }

    public int getCantProyectos() {
        return cantProyectos;
    }

    public void setCantProyectos(int cantProyectos) {
        this.cantProyectos = cantProyectos;
    }
    
    public double sueldoFinal(){
        return (super.sueldoFinal() + (10000 * getAntiguedad()) + (20000 * getCantProyectos()));
    }

    @Override
    public String toString() {
        return super.toString() + "Lider{" + "antiguedad=" + antiguedad + ", cantProyectos=" + cantProyectos + '}';
    }
    
    
    
}
