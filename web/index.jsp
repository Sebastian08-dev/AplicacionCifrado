<%@page import="modelo.usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>WOW</title>

        <!-- Bootstrap -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- Bootstrap Icons -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

        <style>
            .navbar-custom {
                background-color: #0B3D2E !important;   /* Verde oscuro */
                border-bottom: 3px solid #0f5d45;       /* Contorno/borde */
            }

            .navbar-custom .nav-link,
            .navbar-custom .navbar-brand {
                color: white !important;
                font-weight: 500;
            }

            .navbar-custom .nav-link:hover {
                color: #AEE8D8 !important; /* Verde claro en hover */
            }

            .productos-grid {
                display: grid;
                grid-template-columns: repeat(4, 1fr); /* 4 columnas */
                gap: 25px;
            }

            .producto-card {
                background: #ffffff;
                border-radius: 10px;
                padding: 15px;
                box-shadow: 0px 4px 10px rgba(0,0,0,0.08);
                transition: transform 0.2s ease-in-out;
            }

            .producto-card:hover {
                transform: translateY(-5px);
            }

            .producto-card img {
                height: 250px; 
                width: 250px;
                border-radius: 10px;
                object-fit: cover;
            }

            .precio {
                font-size: 1.1rem;
                color: #0B3D2E;
                font-weight: bold;
            }

        </style>
    </head>

    <body>

        <nav class="navbar navbar-expand-lg navbar-custom px-3">

            <!-- IZQUIERDA -->
            <a class="navbar-brand d-flex align-items-center" href="#">
                <i class="bi bi-box-seam me-2"></i> Productos WOW
            </a>

            <!-- Botón móvil -->
            <button class="navbar-toggler text-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>

            <!-- DERECHA -->
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav align-items-center">

                    <%
                        usuario cliente = (usuario) session.getAttribute("cliente");
                        if (cliente == null) {
                    %>

                    <!-- CUANDO NO HAY SESIÓN -->
                    <li class="nav-item me-3">
                        <a class="nav-link" href="inicioSesion.jsp">
                            Hola, <span class="fw-bold">Inicia sesión</span>
                        </a>
                    </li>

                    <%
                    } else {
                    %>

                    <!-- CUANDO SÍ HAY SESIÓN (MOSTRAR DROPDOWN) -->
                    <li class="nav-item dropdown me-3">
                        <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" role="button"
                           data-bs-toggle="dropdown">

                            <i class="bi bi-person-circle me-1 fs-5"></i>
                            Hola, <%= cliente.getNombre()%>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="#">Mi Perfil</a></li>
                            <li><a class="dropdown-item text-danger" href="srvUsuario?accion=cerrar">
                                    <i class="bi bi-box-arrow-right"></i> Cerrar sesión
                                </a></li>
                        </ul>
                    </li>

                    <%
                        }
                    %>

                    <!-- Enlaces independientes -->
                    <li class="nav-item me-3">
                        <a class="nav-link" href="#">Mis Compras</a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link d-flex align-items-center" href="#">
                            <i class="bi bi-cart3 fs-5"></i>
                        </a>
                    </li>

                </ul>

            </div>
        </nav>

        <!-- CONTENEDOR DE PRODUCTOS -->
        <div class="container my-5">

            <h2 class="mb-4 text-center fw-bold">Productos Destacados</h2>

            <div class="productos-grid">

                <!-- Producto 1 -->
                <div class="producto-card">
                    <img src="img/productos/Mouse-Logitech-G203-negro.jpg" alt="">
                    <h6 class="text-muted">Logitech</h6>
                    <h5 class="fw-bold">Mouse Gamer G203</h5>
                    <p class="precio">$25.90</p>
                </div>

                <!-- Producto 2 -->
                <div class="producto-card">
                    <img src="img/productos/teclado_razer_blackwidow.jpg" alt="">
                    <h6 class="text-muted">Razer</h6>
                    <h5 class="fw-bold">Teclado Mecánico BlackWidow</h5>
                    <p class="precio">$119.00</p>
                </div>

                <!-- Producto 3 -->
                <div class="producto-card">
                    <img src="img/productos/auriculares-steelseries-gaming-arctis-5-negro-st6789_01.jpg" alt="">
                    <h6 class="text-muted">SteelSeries</h6>
                    <h5 class="fw-bold">Auriculares Arctis 5</h5>
                    <p class="precio">$79.90</p>
                </div>

                <!-- Producto 4 -->
                <div class="producto-card">
                    <img src="img/productos/Monitor_24_FHD.jpg" alt="">
                    <h6 class="text-muted">Samsung</h6>
                    <h5 class="fw-bold">Monitor 24" FHD</h5>
                    <p class="precio">$149.00</p>
                </div>

                <!-- Producto 5 -->
                <div class="producto-card">
                    <img src="img/productos/auricular-inalmbrico-hyperx-cloud-ii-wireless-rojo.jpg" alt="">
                    <h6 class="text-muted">HyperX</h6>
                    <h5 class="fw-bold">Audífonos Cloud II</h5>
                    <p class="precio">$89.90</p>
                </div>

                <!-- Producto 6 -->
                <div class="producto-card">
                    <img src="img/productos/ch-9301111-na3804.jpg" alt="">
                    <h6 class="text-muted">Corsair</h6>
                    <h5 class="fw-bold">Mouse Harpoon RGB</h5>
                    <p class="precio">$29.90</p>
                </div>

                <!-- Producto 7 -->
                <div class="producto-card">
                    <img src="img/productos/350650-MK037495A4.jpg" alt="">
                    <h6 class="text-muted">Acer</h6>
                    <h5 class="fw-bold">Monitor 27" IPS</h5>
                    <p class="precio">$199.00</p>
                </div>

                <!-- Producto 8 -->
                <div class="producto-card">
                    <img src="img/productos/Sony_Audifono_WH-CH510.jpg" alt="">
                    <h6 class="text-muted">Sony</h6>
                    <h5 class="fw-bold">Audífonos WH-CH510</h5>
                    <p class="precio">$49.90</p>
                </div>

                <!-- Producto 9 -->
                <div class="producto-card">
                    <img src="img/productos/tecl2025332_1.jpg" alt="">
                    <h6 class="text-muted">Redragon</h6>
                    <h5 class="fw-bold">Teclado Kumara K552</h5>
                    <p class="precio">$55.00</p>
                </div>

                <!-- Producto 10 -->
                <div class="producto-card">
                    <img src="img/productos/imageUrl_1.jpg" alt="">
                    <h6 class="text-muted">JBL</h6>
                    <h5 class="fw-bold">Auriculares Tune 500</h5>
                    <p class="precio">$39.00</p>
                </div>

                <!-- Producto 11 -->
                <div class="producto-card">
                    <img src="img/productos/71BycGop3wL._AC_SL1500_.jpg" alt="">
                    <h6 class="text-muted">HP</h6>
                    <h5 class="fw-bold">Mouse Inalámbrico Z3700</h5>
                    <p class="precio">$19.90</p>
                </div>

                <!-- Producto 12 -->
                <div class="producto-card">
                    <img src="img/productos/123946.jpg" alt="">
                    <h6 class="text-muted">LG</h6>
                    <h5 class="fw-bold">Monitor Ultrawide 29"</h5>
                    <p class="precio">$249.00</p>
                </div>

            </div>
        </div>



        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
