/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Parcial_TEATRO2;

/**
 *
 * @author romanmalvido
 */
public class funcion {
    
    private String titulo;
    private int fecha;
    private String hora;
    private butaca[][] matriz;
    private int n;                  //dimF, las tengo que guardar
    private int m;                  //dimF, las tengo que guardar
    
    public funcion(String titulo, int fecha, String hora, int n, int m) {
        this.titulo = titulo;
        this.fecha = fecha;
        this.hora = hora;
        this.matriz = new butaca[n][m];
        this.n = n;
        this.m = m;
        inicializarMatriz();
    }
 
    public void inicializarMatriz(){
        int i,j;   // i = fila   N = fila ... j = columna   M = columna
        for (i=0;i<n;i++){
            for (j=0;j<m;j++){
                boolean d = false;
                double pr = (800 + (100 * (i+1)));
                String st = "Butaca: " + i + "," + j + "."; 
                matriz[i][j] = new butaca(st,pr,d);
            }
        }
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public int getFecha() {
        return fecha;
    }

    public void setFecha(int fecha) {
        this.fecha = fecha;
    }

    public String getHora() {
        return hora;
    }

    public void setHora(String hora) {
        this.hora = hora;
    }
    
    public double ocuaparButaca (int f, int b) {    // f = fila, b = columna
        if (matriz[f-1][b-1].isOcupada())
            return -999.99;
        else{
            matriz[f-1][b-1].setOcupada(true);
            return matriz[f-1][b-1].getPrecio();
        }
    }
    
    //b) Desocupar todas las butacas de la fila número F de la función. Asuma que F está en rango 1.N.
    public void desocuparFila (int f){
        int fila = f-1;
        for (int i=0;i<m;i++){
            matriz[fila][i].setOcupada(false);
        }    
    }
    
    // c) Obtener un String con todas las representaciones de las butacas número B de la función. 
    // La representación de cada butaca es del estilo (descriptor, precio, estado").
    public String imprimirColumna (int b){
        int columna = b-1;
        String str = " ";
        for (int i=0;i<n;i++){
            str += matriz[i][columna].toString();
        }    
        return str;
    }
    
    // d) Obtener un String que represente la función, que contenga: titulo, fecha, hora, 
    // y la representación de cada butaca ("descriptor, precio, estado")
    public String toString () {
        int i,j;
        String str = "Funcion " + titulo + ", dia " + fecha + " al horario = " + hora + ". \n" ;
        for(i=0;i<n;i++){
            for (j=0;j<m;j++){
                str += matriz[i][j].toString() + "\n";
            }
        }
        return str;
    } 
    
}
