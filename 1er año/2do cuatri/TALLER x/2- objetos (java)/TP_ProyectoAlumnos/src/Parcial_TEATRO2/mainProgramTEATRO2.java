/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_TEATRO2;

/**
 *
 * @author romanmalvido
 */
public class mainProgramTEATRO2 {
   // 3- Realice un programa que instancie una función de teatro. Ocupe distintas butacas. Compruebe el
   // correcto funcionamiento de los métodos implementados
    public static void main(String[] args) {
    
    funcion f1 = new funcion("Stravaganza",31,"15:45",2,2);
    f1.ocuaparButaca(1,1);
    f1.ocuaparButaca(1,2);
    
    System.out.println(f1);
    
    f1.desocuparFila(1);
    System.out.println(f1);
    
    }
    
}
