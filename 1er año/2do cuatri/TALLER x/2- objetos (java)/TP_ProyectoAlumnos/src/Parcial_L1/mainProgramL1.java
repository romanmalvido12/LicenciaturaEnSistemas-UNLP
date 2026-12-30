/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_L1;

/**
 *
 * @author romanmalvido
 */
public class mainProgramL1 {
    public static void main(String[] args) {
        
    
    Lider pL = new Lider(10,10,"Tomas",43828095,1500111,5,"Swift");
    Empresa e1 = new Empresa("Bestia SRL",pL,5);
    
    Programador p1 = new Programador("juan",43022999,1000111,5,"Java");
    Programador p2 = new Programador("pedro",22022999,1000111,5,"Java");
    Programador p3 = new Programador("santi",11022999,1000111,5,"C++");
    
    e1.agregarProgramador(p1, 1);
    e1.agregarProgramador(p2, 2);
    e1.agregarProgramador(p3, 3);
    
    System.out.println(e1.toString());
    
    e1.aumentarBasico(2000000);
    
    System.out.println(e1.toString());
}
}    
