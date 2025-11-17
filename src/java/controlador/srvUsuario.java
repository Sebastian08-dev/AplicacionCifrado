package controlador;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.usuario;
import modelo.usuarioDAO;

/**
 *
 * @author misaj
 */
public class srvUsuario extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String accion = request.getParameter("accion"); //Se obtiene el valor del parametro accion
        try {
            if (accion != null) {
                switch (accion) { //Evalua el valor de la accion
                    case "verificar":
                        verificar(request, response); //Llama al metodo verificar
                        break;
                    case "cerrar":
                        cerrarSesion(request, response);
                    default:
                        response.sendRedirect("/vista/iniciarSesion"); //Por defecto, si no es ni verificar ni cerrar
                }
            } else {
                response.sendRedirect("/vista/iniciarSesion");
            }
        } catch (Exception e) { //Manejo de exepciones
            try {
                this.getServletConfig().getServletContext().getRequestDispatcher("#").forward(request, response);

            } catch (Exception ex) {
                System.out.println("Error" + ex.getMessage());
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
        processRequest(request, response);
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
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

    private void verificar(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        HttpSession sesion;
        usuarioDAO dao;
        usuario usuario;
        usuario = this.obtenerUsuario(request);  //llama al metodo obtener usuario
        dao = new usuarioDAO();
        
        
        usuario = dao.identificar(usuario); //Verificar las credenciales con el metodo identificar que esta en la clase usuarioDAO
        if (usuario != null) { //Si el cargo es cliente
            sesion = request.getSession();
            sesion.setAttribute("cliente", usuario);
            this.getServletConfig().getServletContext().getRequestDispatcher("/index.jsp").forward(request, response); //Redirecciona a la vista de cliente
        } else {
            request.setAttribute("msjeCredenciales", "Credenciales incorrectas");  //Si las credenciales son incorrectas
            request.getRequestDispatcher("./inicioSesion.jsp").forward(request, response); //Redirecciona a la pagina de inicio
        }
    }

    private usuario obtenerUsuario(HttpServletRequest request) {
        usuario u = new usuario(); 
        
        String claveIngresada = request.getParameter("clave");
        String claveCifrada = modelo.Vigenere.encrypt(claveIngresada, "CRIPTOGRAFIA");
        
        u.setCorreoElectronico(request.getParameter("correo"));  
        u.setClave(claveCifrada);
        return u;
    }

    private void cerrarSesion(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession sesion = request.getSession(false);

        if (sesion != null) {
            sesion.invalidate();
        }

        // Regresar al login (o al index si quieres)
        response.sendRedirect(request.getContextPath() + "/inicioSesion.jsp");
    }

}
