/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package malvidooo;

/**
 *
 * @author Roman Malvido
 */
public class Programador {
    private String nombreP;
    private int dni;
    private double sueldoBasico;
    private int cantLineasCodigo;
    private String lenguaje;
    
    public Programador (String unNombreP, int unDni, double unSueldoBasico, int unaCantLineasCodigo, String unLenguaje){
        setNombreP(unNombreP);
        setDni(unDni);
        setSueldoBasico(unSueldoBasico);
        setCantLineasCodigo(unaCantLineasCodigo);
        setLenguaje(unLenguaje);
    }

    public String getNombreP() {
        return nombreP;
    }

    public void setNombreP(String nombreP) {
        this.nombreP = nombreP;
    }

    public int getDni() {
        return dni;
    }

    public void setDni(int dni) {
        this.dni = dni;
    }

    public double getSueldoBasico() {
        return sueldoBasico;
    }

    public void setSueldoBasico(double sueldoBasico) {
        this.sueldoBasico = sueldoBasico;
    }

    public int getCantLineasCodigo() {
        return cantLineasCodigo;
    }

    public void setCantLineasCodigo(int cantLineasCodigo) {
        this.cantLineasCodigo = cantLineasCodigo;
    }

    public String getLenguaje() {
        return lenguaje;
    }

    public void setLenguaje(String lenguaje) {
        this.lenguaje = lenguaje;
    }
    
    
}
