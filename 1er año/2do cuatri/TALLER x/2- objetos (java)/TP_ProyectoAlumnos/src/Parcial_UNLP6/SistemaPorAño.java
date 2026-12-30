/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_UNLP6;

/**
 *
 * @author romanmalvido
 */
public class SistemaPorAño extends Sistema{

    public SistemaPorAño(String nombreCarrera, String facultad, int añoCreacion, int años) {
        super(nombreCarrera, facultad, añoCreacion, años);
    }

    @Override
    public String toString() {
        String str = super.toString(); 
        int cont = 0;
        int F = 4;
        int C = super.getAños();
        int [][] m = super.getMatriz();
        for (int i=0;i<C;i++){
            cont = 0;
            for (int j=0;j<F;j++){
                if (m[j][i] > -1)
                    cont += m[j][i];
            }
        str += "El año: " + (i+super.getAño()) + " tuvo esta cant de inscriptos: " + cont + ".\n";
        }
        return str;
    }

    
    
}