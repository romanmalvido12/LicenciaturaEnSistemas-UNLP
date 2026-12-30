/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Cliente {
    
    private String nombre;
    private int dni;
    private int edad;

    public Cliente(String nombre, int dni, int edad) {
        this.nombre = nombre;
        this.dni = dni;
        this.edad = edad;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String unnombre) {
        this.nombre = unnombre;
    }

    public int getDni() {
        return dni;
    }

    public void setDni(int undni) {
        this.dni = undni;
    }

    public int getEdad() {
        return edad;
    }

    public void setEdad(int unaedad) {
        this.edad = unaedad;
    }

    @Override
    public String toString() {
        return "Cliente{" + "nombre=" + nombre + ", dni=" + dni + ", edad=" + edad + '}';
    }
    
    
    
}
