/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema4;

/**
 *
 * @author romanmalvido
 */
public class mainProgram1 {
    public static void main(String[] args) {
        Triangulo t1 = new Triangulo(3,3,3,"rojo","verde");
        Circulo c1 = new Circulo(5,"azul","rojo");
        
        System.out.println(t1);
        System.out.println(c1);
        
        t1.despintar();
        c1.despintar();
        
        System.out.println(t1);
        System.out.println(c1);
    }
}
