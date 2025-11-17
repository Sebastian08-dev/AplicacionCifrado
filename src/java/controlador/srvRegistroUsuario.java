package controlador;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import modelo.usuario;
import modelo.usuarioDAO;
import modelo.Vigenere;

@WebServlet(name = "srvRegistroUsuario", urlPatterns = {"/srvRegistroUsuario"})
public class srvRegistroUsuario extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        String accion = request.getParameter("registrar");

        if (accion != null) { 
            if (accion.equals("Registrarte")) { 
                
                String correoElectronico = request.getParameter("correoElectronico");
                String nombre = request.getParameter("nombre");
                String apellido = request.getParameter("apellido");
                String nroCelularStr = request.getParameter("nroCelular");
                String direccion = request.getParameter("address");
                String clave = request.getParameter("clave");
                
                //Cifrado Vigenere
                String encrypt = Vigenere.encrypt(clave, "CRIPTOGRAFIA");

               
                int nroCelular = 0;
                if (nroCelularStr != null && !nroCelularStr.isEmpty()) {
                    nroCelular = Integer.parseInt(nroCelularStr);
                }

                usuario usua = new usuario();  
                usua.setCorreoElectronico(correoElectronico);
                usua.setNombre(nombre);
                usua.setApellido(apellido);
                usua.setNroCelular(nroCelular);
                usua.setDireccion(direccion);
                usua.setClave(encrypt);

           
                usuarioDAO dao = new usuarioDAO();
                dao.registrar(usua);
                response.sendRedirect("./inicioSesion.jsp");

            }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(srvRegistroUsuario.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(srvRegistroUsuario.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
