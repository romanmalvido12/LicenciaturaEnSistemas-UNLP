/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_NADADORES;

/**
 *
 * @author romanmalvido
 */
public class chico {
    
    private String nombreDelChico;
    private int telefono;
    private boolean sabeNadar;

    public chico(String nombreDelChico, int telefono, boolean sabeNadar) {
        this.nombreDelChico = nombreDelChico;
        this.telefono = telefono;
        this.sabeNadar = sabeNadar;
    }

    public String getNombreDelChico() {
        return nombreDelChico;
    }

    public void setNombreDelChico(String nombreDelChico) {
        this.nombreDelChico = nombreDelChico;
    }

    public int getTelefono() {
        return telefono;
    }

    public void setTelefono(int telefono) {
        this.telefono = telefono;
    }

    public boolean isSabeNadar() {
        return sabeNadar;
    }

    public void setSabeNadar(boolean sabeNadar) {
        this.sabeNadar = sabeNadar;
    }

    @Override
    public String toString() {
        return "chico{" + "nombreDelChico=" + nombreDelChico + ", telefono=" + telefono + ", sabeNadar=" + sabeNadar + '}';
    }
    
    
    
}
