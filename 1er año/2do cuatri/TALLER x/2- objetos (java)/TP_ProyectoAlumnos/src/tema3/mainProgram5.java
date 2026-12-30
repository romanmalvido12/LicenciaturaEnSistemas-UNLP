/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

import PaqueteLectura.Lector;

/**
 *
 * @author romanmalvido
 */
public class mainProgram5 {
    
    
    public static void main(String[] args) { 
    
        
    System.out.println("Ingrese el radio: ");
    double rad = Lector.leerDouble();
    System.out.println("Ingrese el color de la linea: ");
    String lin = Lector.leerString();
    System.out.println("Ingrese el color de relleno: ");
    String rell = Lector.leerString();
    
    Circulo c1 = new Circulo(rad,rell,lin);
    
    System.out.println("El area del c1 es: " + c1.area());
    System.out.println("El perimetro del c1 es: " + c1.perimetro());
    
    }
    
}
