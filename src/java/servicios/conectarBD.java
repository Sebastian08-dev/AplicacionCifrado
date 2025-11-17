package servicios;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class conectarBD {
    
//    private static String URL = "jdbc:mysql://localhost:3307/bd_venta?useSSL=false&serverTimezone=UTC";
//    private static String USER = "root";
//    private static String PASSWORD = "";
    
    private static String URL = "jdbc:mysql://mysql-apptesting.alwaysdata.net:3306/apptesting_venta?useSSL=false&serverTimezone=UTC";
    private static String USER = "432080_venta";
    private static String PASSWORD = "venta2025";
    
    public static Connection getConnection(){
        Connection conn = null;
        
         try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Conexión exitosa a la BD.");
            
        } catch (ClassNotFoundException e) {
            System.out.println("Error: No se encontró el driver JDBC.");
            e.printStackTrace();
            
        } catch (SQLException e) {
            System.out.println("Error al conectar a la base de datos.");
            System.out.println("Mensaje: " + e.getMessage());
            System.out.println("Estado SQL: " + e.getSQLState());
            System.out.println("Código del proveedor: " + e.getErrorCode());
        }
        return conn;
    }
    
    public static void closeConnection(Connection conn){
        if(conn != null){
            try {
                conn.close();
                System.out.print("Conexion cerrada");
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public static void main(String[] args) throws SQLException {
        conectarBD bd = new conectarBD();
        Connection conn = bd.getConnection();
        System.out.println("Conexion exitosa a " + conn.getCatalog());
        
    }
    
}
