/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_SUPERMERCADO4;

/**
 *
 * @author romanmalvido
 */
public class Producto {

    private int codigo;
    private String nombre;
    private String marca;
    private int unidades;
    private double precio;

    public Producto(int codigo, String nombre, String marca, int unidades, double precio) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.marca = marca;
        this.unidades = unidades;
        this.precio = precio;
    }

    public int getCodigo() {
        return codigo;
    }

    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getMarca() {
        return marca;
    }

    public void setMarca(String marca) {
        this.marca = marca;
    }

    public int getUnidades() {
        return unidades;
    }

    public void setUnidades(int unidades) {
        this.unidades = unidades;
    }

    public double getPrecio() {
        return precio;
    }

    public void setPrecio(double precio) {
        this.precio = precio;
    }

    @Override
    public String toString() {
        return "Producto{" + "codigo=" + codigo + ", nombre=" + nombre + ", marca=" + marca + ", unidades=" + unidades + ", precio=" + precio + '}';
    }

    
    
}
