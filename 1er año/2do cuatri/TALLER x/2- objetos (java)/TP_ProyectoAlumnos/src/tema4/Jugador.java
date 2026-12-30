/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema4;

/**
 *
 * @author romanmalvido
 */
public class Jugador extends Empleado {
    
    private int partidos;
    private int goles;

    public Jugador(int partidos, int goles, String unNombre, double unSueldo, int unaAntiguedad) {
        super(unNombre, unSueldo, unaAntiguedad);
        this.partidos = partidos;
        this.goles = goles;
    }

    public int getPartidos() {
        return partidos;
    }

    public void setPartidos(int partidos) {
        this.partidos = partidos;
    }

    public int getGoles() {
        return goles;
    }

    public void setGoles(int goles) {
        this.goles = goles;
    }
    
    public double calcularEfectividad(){
        double prom = ((double) goles / partidos);
        return prom;
    }
    
    public double calcularSueldoACobrar (){
        if (calcularEfectividad() > 0.5)
            return super.calcularSueldoBase() + super.getSueldo();
        else
            return super.calcularSueldoBase();
    }
    
    
    
}
