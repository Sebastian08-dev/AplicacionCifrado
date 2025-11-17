<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="${pageContext.request.contextPath}/css/inicioSesion.css" rel="stylesheet" type="text/css"/>


    </head>
    <body>
        <div class="col-md-5">
            <%
                String credencialesError = (String) request.getAttribute("msjeCredenciales");
                if (credencialesError != null) {
            %>  
            <div class="alert alert-dismissible alert-danger">
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                <strong>¡Error!</strong> Correo electronico o contraseña incorrectas.
            </div>
            <%
                }
            %>
        </div>

        <div class="formulario">
            <h1>Inicio de sesion</h1>
            <form action="${pageContext.request.contextPath}/srvUsuario?accion=verificar" method="post"> 
                <div class="user">
                    <input type="text" name="correo" id="correo" required>
                    <label>Correo Electronico</label>
                </div>
                <div class="user">
                    <input type="password" name="clave" id="clave" required>
                    <label>Contraseña</label>
                </div>
                <div class="recordar">
                    ¿Olvidaste tu contraseña?
                </div>
                <input type="submit" name="verificar" id="Verificar" value="iniciar">
                <div class="registrarse">
                    Crear <a href="${pageContext.request.contextPath}/registrar.jsp">cuenta</a>
                </div>
                <div class="volver">
                    Volver al <a href="${pageContext.request.contextPath}/index.jsp">inicio</a>
                </div>
            </form>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

    </body>
</html>
