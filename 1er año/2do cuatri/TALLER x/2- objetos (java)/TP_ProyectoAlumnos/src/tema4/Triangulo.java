/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package tema4;

/**
 *
 * @author romanmalvido
 */
public class Triangulo extends Figura {
    
    private double lado1;
    private double lado2;
    private double lado3;

    public Triangulo(double lado1, double lado2, double lado3, String unCR, String unCL) {   // constructor debe reibir por parametro y enviar los super y ademas recibir y asignar los propios
        super(unCR, unCL);
        this.lado1 = lado1;
        this.lado2 = lado2;
        this.lado3 = lado3;
    }
    
    public double getLado1() {
        return lado1;
    }

    public void setLado1(double unLado1) {
        this.lado1 = unLado1;
    }

    public double getLado2() {
        return lado2;
    }

    public void setLado2(double unLado2) {
        this.lado2 = unLado2;
    }

    public double getLado3() {
        return lado3;
    }

    public void setLado3(double unLado3) {
        this.lado3 = unLado3;
    }
    
    @Override
    public double calcularPerimetro (){             // metodos que tiene que haber si o si porque se heredan de figura (en figura estan como abstractos, es decir que cada subclase los debe implementar)
        return (lado1+lado2+lado3);
    }

    @Override
    public double calcularArea () {
        double s = (lado1 + lado2 + lado3) / 2;                 // metodo 2 abstracto
        return Math.sqrt(s*(s-lado1)*(s-lado2)*(s-lado3));
    }
    
    @Override
    public String toString() {                                  // redefino el toString llamando al de super para saber sus colores mas sus lados
        return (super.toString() + "Triangulo{" + "lado1=" + lado1 + ", lado2=" + lado2 + ", lado3=" + lado3 + '}');
    }
    
}
