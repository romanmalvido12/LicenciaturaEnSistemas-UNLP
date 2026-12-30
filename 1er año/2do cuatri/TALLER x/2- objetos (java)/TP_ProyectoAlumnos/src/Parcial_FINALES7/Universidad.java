/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_FINALES7;

/**
 *
 * @author romanmalvido
 */
public class Universidad {
    
    private Examen[][] matriz;
    private int DFF;                // filas = dff = 2 = i
    private int DFC;                // columnas = 26 años = j

    public Universidad(int cantexamenes) {
        this.DFF = cantexamenes;
        matriz = new Examen[cantexamenes][26];
        this.DFC = 26;
    }

    public Examen[][] getMatriz() {
        return matriz;
    }
    
    public boolean agregarExamen (Examen e, int año){
        for (int i=0;i<DFF;i++){
            if (matriz[i][año-2000] == null){
                matriz[i][año-2000] = e;
                return true;
            }
        }
        return false;
    }
    
    
     
}
