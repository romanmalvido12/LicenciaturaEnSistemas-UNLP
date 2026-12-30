/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Circulo {
    
   private double radio;              //v.i.
   private String colorRelleno;
   private String colorLinea;

   public Circulo(double radio, String colorRelleno, String colorLinea) {    // constructor
       this.radio = radio;
       this.colorRelleno = colorRelleno;
       this.colorLinea = colorLinea;
    }

    public double getRadio() {
        return radio;
    }

    public void setRadio(double unRadio) {
        this.radio = unRadio;
    }

    public String getColorRelleno() {
        return colorRelleno;
    }

    public void setColorRelleno(String unColorRelleno) {
        this.colorRelleno = unColorRelleno;
    }

    public String getColorLinea() {
        return colorLinea;
    }

    public void setColorLinea(String unColorLinea) {
        this.colorLinea = unColorLinea;
    }
   
   public double perimetro (){
       return (2 * radio * Math.PI);
   }
   
   public double area (){
       return (Math.PI * radio * radio);
   }
   
}
