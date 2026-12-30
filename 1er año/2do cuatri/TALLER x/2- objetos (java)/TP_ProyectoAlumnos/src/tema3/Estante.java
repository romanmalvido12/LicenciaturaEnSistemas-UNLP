/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Estante {
    
    private Libro[] vector; // esto solamente declara el vector como var de instancia de la clase, se inicializa en el constructor
    private int cantLibros; // basicamente la DL del vector

    // constructor vacio solo asigna memoria para el maximo del vector e inicializa la dl en 0;
    public Estante () {
        this.vector = new Libro[20];
        this.cantLibros = 0;
    }

    //(i) devolver la cantidad de libros que hay almacenados
    public int getCantLibros() {
        return cantLibros;
    }
    
    //(ii) devolver si el estante está lleno
    public boolean getLleno (){
        return (cantLibros == 20);
    }
    
    //(iii) agregar un libro al estante
    public void agregarLibro (Libro unLibro){
        if (cantLibros < 20){
        vector[cantLibros] = unLibro;
        cantLibros++;}
    }
    
    //(iv) devolver el libro con un título particular que se recibe.
    public Libro buscarLibro (String unTitulo){
        for (int i=0;i<cantLibros;i++){
            if (unTitulo.equals(vector[i].getTitulo()))
                return vector[i];
        }
        return null;
    }
    
    
}
