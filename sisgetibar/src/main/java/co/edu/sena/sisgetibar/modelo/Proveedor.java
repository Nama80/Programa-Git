package co.edu.sena.sisgetibar.modelo;

/** Proveedor que abastece el inventario de la tienda. */
public class Proveedor {

    private int idProveedor;
    private String nombreEmpresa;

    public Proveedor() {
    }

    public Proveedor(int idProveedor, String nombreEmpresa) {
        this.idProveedor = idProveedor;
        this.nombreEmpresa = nombreEmpresa;
    }

    public int getIdProveedor() {
        return idProveedor;
    }

    public void setIdProveedor(int idProveedor) {
        this.idProveedor = idProveedor;
    }

    public String getNombreEmpresa() {
        return nombreEmpresa;
    }

    public void setNombreEmpresa(String nombreEmpresa) {
        this.nombreEmpresa = nombreEmpresa;
    }
}
