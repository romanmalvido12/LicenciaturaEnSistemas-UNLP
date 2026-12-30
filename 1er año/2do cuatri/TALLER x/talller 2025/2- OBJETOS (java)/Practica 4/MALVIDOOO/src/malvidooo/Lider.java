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
public class Lider extends Programador{
    private int antiguedad;
    private int cantProyectos;
    
    public Lider (String unNombreP, int unDni, double unSueldoBasico, int unaCantLineasCodigo, String unLenguaje, int unaAntiguedad, int unaCantProyectos){
        super(unNombreP,unDni,unSueldoBasico,unaCantLineasCodigo,unLenguaje);
        setAntiguedad(unaAntiguedad);
        setCantProyectos(unaCantProyectos);
    }

    public int getAntiguedad() {
        return antiguedad;
    }

    public void setAntiguedad(int antiguedad) {
        this.antiguedad = antiguedad;
    }

    public int getCantProyectos() {
        return cantProyectos;
    }

    public void setCantProyectos(int cantProyectos) {
        this.cantProyectos = cantProyectos;
    }
    
}
