/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema4;

/**
 *
 * @author romanmalvido
 */
public class Entrenador extends Empleado {
    
    private int campeonatos;

    public Entrenador(int campeonatos, String unNombre, double unSueldo, int unaAntiguedad) {
        super(unNombre,unSueldo,unaAntiguedad);
        this.campeonatos = campeonatos;
    }

    public int getCampeonatos() {
        return campeonatos;
    }

    public void setCampeonatos(int campeonatos) {
        this.campeonatos = campeonatos;
    }
    
    public double calcularEfectividad(){
        double prom = ((double) campeonatos / getAntiguedad());
        return prom;
    }
    
    public double calcularSueldoACobrar (){
        if (campeonatos == 0)
            return super.calcularSueldoBase();
        else if ((campeonatos >= 1) && (campeonatos <= 4))
                return super.calcularSueldoBase() + 5000.0;
            else if ((campeonatos > 4) && (campeonatos <= 10))
                     return super.calcularSueldoBase() + 30000.0;
                     else 
                        return super.calcularSueldoBase() + 50000.0;
    }
}
