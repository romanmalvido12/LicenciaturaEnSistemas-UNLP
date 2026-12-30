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
public class Empresa {
    private String nombreE;
    private Lider L;
    private Programador [] vProgra;
    private int dimL;
    private int dimF;

    public Empresa (String unNombreE, int unaDimF){
        setNombreE(unNombreE);
        L = null;
        vProgra = new Programador [unaDimF];
        setDimF(unaDimF);
        setDimL(0);
    }
    
    public void asignarLider (Lider unL){
        setL(unL);
    }
    
    public String getNombreE() {
        return nombreE;
    }

    public void setNombreE(String nombreE) {
        this.nombreE = nombreE;
    }

    public Lider getL() {
        return L;
    }

    public void setL(Lider L) {
        this.L = L;
    }

    public Programador[] getvProgra() {
        return vProgra;
    }

    public void setvProgra(Programador[] vProgra) {
        this.vProgra = vProgra;
    }

    public int getDimL() {
        return dimL;
    }

    public void setDimL(int dimL) {
        this.dimL = dimL;
    }

    public int getDimF() {
        return dimF;
    }

    public void setDimF(int dimF) {
        this.dimF = dimF;
    }
    
    
    
}
