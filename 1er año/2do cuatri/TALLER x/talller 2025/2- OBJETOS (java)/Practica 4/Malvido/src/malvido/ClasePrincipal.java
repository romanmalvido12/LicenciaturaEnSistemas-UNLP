/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package malvido;

/**
 *
 * @author Roman Malvido
 */
public class ClasePrincipal {
public static void main(String[] args) {
//creo los 2 grupos
Nadadores n1 = new Nadadores ("Juan INS Nadador",100, 6000, 2 , "Pedro Bañer", 20);
Exploradores e1 = new Exploradores( "Pepe INS Exp",100,6000,3,50);


//agrego chicos al vector de cada grupo
Chico c = new Chico ("Chiquilin", 123344, true);
n1.agregarChico(c);
c = new Chico ("Chiquilin 2", 123344, false);
n1.agregarChico(c);
c = new Chico ("Chiquiss", 123344, true);
e1.agregarChico(c);
c = new Chico ("Chi", 123344, false);
e1.agregarChico(c);
c = new Chico ("aa", 123344, true);
e1.agregarChico(c);

//
 System.out.println(n1.toString());
 System.out.println(e1.toString());


    System.out.println("Nadadores es rentable): " + n1.esRentable());
    System.out.println("Exploradores es rentable): " + e1.esRentable());

}    
}
