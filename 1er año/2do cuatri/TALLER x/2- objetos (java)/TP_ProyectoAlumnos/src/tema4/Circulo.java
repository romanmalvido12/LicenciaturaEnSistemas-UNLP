/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema4;

/**
 *
 * @author romanmalvido
 */
public class Circulo extends Figura {
    
    private double radio;                                                       // vi

    public Circulo(double radio, String unCR, String unCL) {                    // constructor con super
        super(unCR, unCL);
        this.radio = radio;
    }

    public double getRadio() {                                                  // get y set
        return radio;
    }

    public void setRadio(double unRadio) {
        this.radio = unRadio;
    }

    @Override
    public double calcularArea(){                                               // metodos abstractos
        return (Math.PI * radio * radio);
    }
    
    @Override
    public double calcularPerimetro(){
        return (2 * radio * Math.PI);
    }
    
    @Override
    public String toString() {                                                  // toString con super
        return (super.toString() + "Circulo{" + "radio=" + radio + '}');
    }
    
}
