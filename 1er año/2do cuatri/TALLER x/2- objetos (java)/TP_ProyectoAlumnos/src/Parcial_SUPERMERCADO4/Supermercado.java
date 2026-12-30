/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_SUPERMERCADO4;

/**
 *
 * @author romanmalvido
 */
public class Supermercado {
    
    private String nombre;
    private String direccion;
    private Producto[][] matriz;
    private int dimFG;              // Gondola = Fila = i
    private int dimFE;              // Estante = Columna = j
    private int total;
    

    public Supermercado(String nombre, String direccion, int dimFG, int dimFE) {
        this.nombre = nombre;
        this.direccion = direccion;
        this.dimFG = dimFG;
        this.dimFE = dimFE;
        this.matriz = new Producto[dimFG][dimFE];
        this.total = 0;
    }

   
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public int getDimFG() {
        return dimFG;
    }

    public void setDimFG(int dimFG) {
        this.dimFG = dimFG;
    }

    public int getDimFE() {
        return dimFE;
    }
    
    public void setDimFE(int dimFE) {
        this.dimFE = dimFE;
    }
    
    // Registrar un producto a exhibir,
    // teniendo en cuenta que primero se completa la primera góndola en estantes sucesivos, luego la segunda y así siguiendo.
    public void agregarProducto(Producto p){
        if (total < (dimFE * dimFG)){
            matriz[total/dimFE][total%dimFE] = p;
            total = total+1; 
        }
    }
    
    public String dosB (String m, int gondola){
        String str = "";
        for (int i=0;i<dimFE;i++){
            if ((matriz[gondola][i] != null) && (matriz[gondola][i].getMarca().equals(m))){
                str += "Producto{ " +  matriz[gondola][i].getNombre() + ", con codigo: " + matriz[gondola][i].getCodigo() + " de la marca: " + matriz[gondola][i].getMarca() + ", tiene esta cant de unidades exhibidas: " + 
                        matriz[gondola][i].getUnidades() + ", su precio por unidad es: " + matriz[gondola][i].getPrecio() + ". \n";
        }}
        return str;
    }

    @Override
    public String toString() {
        String str = "Supermercado{" + "nombre=" + nombre + ", direccion=" + direccion + ".\n";
        for (int i=0;i<dimFG;i++){
            str+= "Gondola " + (i+1) + "\n";
            for (int j=0;j<dimFE;j++){
                if (matriz[i][j] != null)
                    str += "Estante " + (j+1) + " :"+ matriz[i][j].toString() + "\n";
            }
        }
        return str;
    }
    
}
