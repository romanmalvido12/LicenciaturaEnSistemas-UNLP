/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

import PaqueteLectura.GeneradorAleatorio;
/**
 *
 * @author romanmalvido
 */
public class Hotel {
    
    private Habitacion[] vector;    // v apunta a null
    private int cantHab;

    public Hotel(int cantHabitaciones) {
        this.vector = new Habitacion[cantHabitaciones];  // v ahora apunta a una direccion que tiene por ejemplo lugar para almacenar 4 habitaciones
        GeneradorAleatorio.iniciar();  //inicializo el random
        cantHab = cantHabitaciones;
        for (int i=0;i<cantHabitaciones;i++) {// creo con un for cada habitacion del vector porque es una clase distinta y por lo tanto uso setters tmb
            this.vector[i] = new Habitacion();
            this.vector[i].setOcupada(false);
            this.vector[i].setCosto(2001 + GeneradorAleatorio.generarDouble(6000));
        }
    }
    
    // Ingresar un cliente C en la habitación número X. Asuma que X es válido (es decir, está
    // en el rango 1..N) y que la habitación está libre.
    
    public void nuevoCliente (Cliente c, int x){   //aca x va a ser habitacion (entre la hab 1 y hab N asi que como mi vector arranca en 0 lo ubico en la posicion que me dicen -1)
        this.vector[x-1].setC(c);
        this.vector[x-1].setOcupada(true);
    }
    
    // Aumentar el precio de todas las habitaciones en un monto recibido.
    
    public void aumentoPrecioHabitacion (double precio) {
        for (int i=0;i<cantHab;i++){
            this.vector[i].setCosto(this.vector[i].getCosto() + precio);
        }
    }
    
    //Obtener la representación String del hotel, siguiendo el formato:
    //{Habitación 1: costo, libre u ocupada, información del cliente si está ocupada}
    //…
    //{Habitación N: costo, libre u ocupada, información del cliente si está ocupada}

    @Override
    public String toString() {
        String str = "";
        for (int i=0;i<cantHab;i++){
            str += "{Habitacion" + (i+1) + ": " + vector[i].toString();
        }
        return str;
    }
    
}
