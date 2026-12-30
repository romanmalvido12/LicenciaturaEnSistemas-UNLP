/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class mainProgram4B {
    
    public static void main(String[] args) { 
    
        Hotel hotel1 = new Hotel(2);
        Cliente c1 = new Cliente("juan",43828095,24);
        Cliente c2 = new Cliente("pedro",40565898,30);
        
        hotel1.nuevoCliente(c1, 1);
        hotel1.nuevoCliente(c2, 2);
        
        System.out.println(hotel1.toString());
        
        hotel1.aumentoPrecioHabitacion(10000);
        
        System.out.println(hotel1.toString());
    }
    
}