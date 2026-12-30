/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema3;

/**
 *
 * @author romanmalvido
 */
public class Triangulo {
    
    private double lado1;
    private double lado2;
    private double lado3;
    private String colorRelleno;
    private String colorLinea;

    public Triangulo(double unlado1, double unlado2, double unlado3, String uncolorRelleno, String uncolorLinea) {
        this.lado1 = unlado1;
        this.lado2 = unlado2;
        this.lado3 = unlado3;
        this.colorRelleno = uncolorRelleno;
        this.colorLinea = uncolorLinea;
    }

    public double getLado1() {
        return lado1;
    }

    public void setLado1(double unlado1) {
        this.lado1 = unlado1;
    }

    public double getLado2() {
        return lado2;
    }

    public void setLado2(double unlado2) {
        this.lado2 = unlado2;
    }

    public double getLado3() {
        return lado3;
    }

    public void setLado3(double unlado3) {
        this.lado3 = unlado3;
    }

    public String getColorRelleno() {
        return colorRelleno;
    }

    public void setColorRelleno(String uncolorRelleno) {
        this.colorRelleno = uncolorRelleno;
    }

    public String getColorLinea() {
        return colorLinea;
    }

    public void setColorLinea(String uncolorLinea) {
        this.colorLinea = uncolorLinea;
    }

    public double calcularPerimetro (){
        return (lado1 + lado2 + lado3); 
    }
    
    public double calcularArea () {
        double s = (lado1 + lado2 + lado3) / 2;
        return Math.sqrt(s*(s-lado1)*(s-lado2)*(s-lado3));
    }
    
}
