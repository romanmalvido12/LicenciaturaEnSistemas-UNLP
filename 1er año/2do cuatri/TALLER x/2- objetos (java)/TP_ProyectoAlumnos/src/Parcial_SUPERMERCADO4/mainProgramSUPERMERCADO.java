/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_SUPERMERCADO4;

/**
 *
 * @author romanmalvido
 */
public class mainProgramSUPERMERCADO {
    public static void main(String[] args) {
    
        Supermercado s1 = new Supermercado("CHinCHu","3 y 67",2,2);
        
        Producto p1 = new Producto(1111,"agua","villavicencio",5,51.5);
        Producto p2 = new Producto(2222,"pan","noly",5,100.5);
        Producto p3 = new Producto(3333,"queso","casancrem",5,20.5);
        Producto p4 = new Producto(4444,"jugo","villavicencio",5,200.5);
        
        s1.agregarProducto(p1);
        s1.agregarProducto(p2);
        s1.agregarProducto(p3);
        s1.agregarProducto(p4);
        
        System.out.println(s1);
        
    }
}
