/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_FINALES7;
/**
 *
 * @author romanmalvido
 */
public class Examen {
    
    private int mes;
    private int año;
    private double nota;
    private String modalidad;
    private Alumno a;

    public Examen(int mes, int año, double nota, String modalidad, Alumno a) {
        this.mes = mes;
        this.año = año;
        this.nota = nota;
        this.modalidad = modalidad;
        this.a = a;
    }

    public int getMes() {
        return mes;
    }

    public void setMes(int mes) {
        this.mes = mes;
    }

    public int getAño() {
        return año;
    }

    public void setAño(int año) {
        this.año = año;
    }

    public double getNota() {
        return nota;
    }

    public void setNota(double nota) {
        this.nota = nota;
    }

    public String getModalidad() {
        return modalidad;
    }

    public void setModalidad(String modalidad) {
        this.modalidad = modalidad;
    }

    public Alumno getA() {
        return a;
    }

    public void setA(Alumno a) {
        this.a = a;
    }
       
}
