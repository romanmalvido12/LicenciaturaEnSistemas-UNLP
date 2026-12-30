package malvido;


public class Chico {
    private String nombre;
    private int telefono;
    private boolean sabeNadar;

    public Chico (String unNombre, int unTelefono, boolean unSabeNadar){
        setNombre(unNombre);
        setTelefono(unTelefono);
        setSabeNadar(unSabeNadar);
    }
    
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getTelefono() {
        return telefono;
    }

    public void setTelefono(int telefono) {
        this.telefono = telefono;
    }

    public boolean getSabeNadar() {
        return sabeNadar;
    }

    public void setSabeNadar(boolean sabeNadar) {
        this.sabeNadar = sabeNadar;
    }
    
   
    
}
