/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class mainProgramT3B {
    
    public static void main(String[] args) {
    
    Estante e1 = new Estante();
    
    Autor a1 = new Autor ("Juan","Escritor","Groenlandia"); 
    Libro l1 = new  Libro( "Java: A Beginner's Guide",   
                                 "Mcgraw-Hill", 2014,   
                                 a1, "978-0071809252", 21.72);
    Autor a2 = new Autor("Pedro","Writer","Groe");
    Libro l2 = new Libro("Learning Java by Building Android Games",  
                              "CreateSpace Independent Publishing", 
                               a2, "978-1512108347");
        
    e1.agregarLibro(l1);
    e1.agregarLibro(l2); 
        
    }
}
