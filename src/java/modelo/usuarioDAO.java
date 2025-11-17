
package modelo;

import servicios.conectarBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


public class usuarioDAO {
    
    private Connection con;
    
    public usuarioDAO(){
        con = new conectarBD().getConnection();
    }
    
    public usuario registrar(usuario user)throws SQLException{
        usuario u = null;
        PreparedStatement ps = null;

        
        String consulta = "INSERT INTO usuario (correoElectronico, nombre, apellido, nroCelular, direccion, clave) VALUES (?, ?, ?, ?, ?, ?)";
        
        try {
            ps = con.prepareStatement(consulta);
            ps.setString(1, user.getCorreoElectronico());
            ps.setString(2, user.getNombre());
            ps.setString(3, user.getApellido());
            ps.setInt(4, user.getNroCelular());
            ps.setString(5, user.getDireccion());
            ps.setString(6, user.getClave());
            ps.executeUpdate();
            
        } catch (SQLException e) {
            System.out.println("Error al registrar el usuario: " + e.getMessage());
        }
        
        return user;
    }
    
    public usuario identificar(usuario user) throws SQLException {
        usuario usu = null;     
        PreparedStatement ps = null;   
        ResultSet rs = null;
        String cadSQL = "SELECT u.idUsuario, u.nombre, u.apellido, u.nroCelular, u.direccion FROM usuario u\n"
                + "where u.correoElectronico = '" + user.getCorreoElectronico() + "' "
                + "AND u.clave = '" + user.getClave() + "'";
        try {
            ps = con.prepareStatement(cadSQL);
            rs = ps.executeQuery();
            if (rs.next() == true) {  //Si encuentra una consulta, realiza el bloque de codigo
                usu = new usuario();
                usu.setIdUsuario(rs.getInt("idUsuario"));
                usu.setNombre(rs.getString("nombre"));
                usu.setApellido(rs.getString("apellido"));
                usu.setNroCelular(rs.getInt("nroCelular"));
                usu.setDireccion(rs.getString("direccion"));
                usu.setCorreoElectronico(user.getCorreoElectronico());
                usu.setClave(user.getClave());

            }
        } catch (Exception e) {  //Manejo de execpciones
            System.out.println("Error " + e.getMessage());
        } finally { //Cierre del Resulset y preparedStatement
            if (rs != null && rs.isClosed() == false) {
                rs.close();
            }
            rs = null;
            if (ps != null && ps.isClosed() == false) {
                ps.close();
            }
            ps = null;

        }
        return usu;
    }
    
    
    
}
