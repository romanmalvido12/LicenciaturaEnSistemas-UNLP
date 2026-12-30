package tema3;

import PaqueteLectura.Lector;

public class mainProgramT3 {
    
    public static void main(String[] args) {
    
        System.out.println("Ingrese el lado 1");
        double l1 = Lector.leerDouble();
        
        System.out.println("Ingrese el lado 2");
        double l2 = Lector.leerDouble();
        
        System.out.println("Ingrese el lado 3");
        double l3 = Lector.leerDouble();
        
        System.out.println("Ingrese el color de relleno");
        String relleno = Lector.leerString();
        
        System.out.println("Ingrese el color de linea");
        String linea = Lector.leerString();
        
        Triangulo t1 = new Triangulo(l1,l2,l3,relleno,linea);
        
        System.out.println("El perimetro del triangulo 1 es: " + t1.calcularPerimetro());
        System.out.println("El area del triangulo 1 es: " + t1.calcularArea());
        
    }
    
}

