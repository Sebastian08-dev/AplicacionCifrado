<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="${pageContext.request.contextPath}/css/registroUsuario.css" rel="stylesheet" type="text/css"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

    </head>
    <body>
        <div class="formularioRegistro">
            <h1>Registrarse</h1>
            <p>Es rápido y fácil</p>
            <form action="${pageContext.request.contextPath}/srvRegistroUsuario" method="post">
                <div class="registro">
                    <input type="text" name="correoElectronico" id="correoElectronico" required>
                    <label>Correo Electronico</label>
                </div>
                <div class="registro">
                    <input type="text" name="nombre" id="nombre" required>
                    <label>Nombre</label>
                </div>
                <div class="registro">
                    <input type="text" name="apellido" id="apellido" required>
                    <label>Apellido</label>
                </div>
                <div class="registro">
                    <input type="text" maxlength="9" name="nroCelular" id="celular" required>
                    <label>Celular</label>
                </div>
                <div class="registro">
                    <input type="text" name="address" id="address" required>
                    <label>Direccion</label>
                </div>
                <div class="registro">
                    <input type="password" name="clave" id="password" required>
                    <label>Contraseña</label>
                </div>
                <input type="submit" name="registrar" id="Registrar" value="Registrarte">
            </form>

        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>

    </body>
</html>
