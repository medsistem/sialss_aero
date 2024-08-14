<%-- 
    Document   : capturaISEM.jsp
    Created on : 14-jul-2014, 14:48:02
    Author     : Americo
--%>

<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.logging.Logger"%>
<%@page import="java.util.logging.Level"%>
<%@page import="java.sql.SQLException"%>
<!--%@page import="conn.ConectionDB_Linux"%-->
<%@page import="conn.ConectionDB"%>
<%@page import="ISEM.CapturaPedidos"%>
<%@page import="javax.servlet.http.HttpSession"%>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    DecimalFormat formatter = new DecimalFormat("#,###,###");
    DecimalFormat formNoCom = new DecimalFormat("000");
    DecimalFormatSymbols custom = new DecimalFormatSymbols();
    custom.setDecimalSeparator('.');
    custom.setGroupingSeparator(',');
    formatter.setDecimalFormatSymbols(custom);
    HttpSession sesion = request.getSession();
    String usua = "", tipo = "", IdUsu = "";
    if (sesion.getAttribute("nombre") != null) {
        usua = (String) sesion.getAttribute("nombre");
        IdUsu = (String) sesion.getAttribute("IdUsu");
        tipo = (String) sesion.getAttribute("Tipo");
    } else {
        response.sendRedirect("indexCompras.jsp");
    }
    ConectionDB con = new ConectionDB();
    CapturaPedidos indice = new CapturaPedidos();
    String proveedor = "", fecEnt = "", horEnt = "", claPro = "", desPro = "", NoCompra = "", origen = "", cedis = "", Proyecto = "", Desproyecto = "", Campo = "", TipoOC = "", zona = "";
    try {
        NoCompra = (String) sesion.getAttribute("NoCompra");
        proveedor = (String) sesion.getAttribute("Proveedor");
        fecEnt = (String) sesion.getAttribute("fec_entrega");
    } catch (Exception e) {

    }

    if (claPro == null) {
        claPro = "";
        desPro = "";
        origen = "";
    }

    if (NoCompra == null) {
        NoCompra = "";
    }

%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Captura</title>
        <link href="css/bootstrap.css" rel="stylesheet">
        <link rel="shortcut icon"
              href="imagenes/system-settings-icon_31831.png" />
        <link href="css/select2.css" rel="stylesheet">

    </head>
    <body onload="focusLocus();
            SelectProve(FormBusca);">
        <div class="container">
            <h1>SIAALS</h1>
            <h4>Módulo - Sistema de Administración de Almacenes (SAA)</h4>
            <%@include file="jspf/menuPrincipalCompra.jspf" %>
            <h4>Captura OC Enseres</h4>
            <hr/>
            <form name="FormCaptura" action="CapturaPedidos" method="post">
                <div class="panel panel-default">
                    <div class="panel-body">
                        <div class="row">
                            <label class="col-sm-3 col-sm-offset-7 text-right">
                                <h4>Número de Orden de Compra</h4>
                            </label>
                            <input class="hidden" value="<%=cedis%>" name="nomCedis" >
                            <div class="col-sm-2">
                                <input type="text" class="form-control" id="NoCompra" name="NoCompra" value="<%=NoCompra%>" />
                            </div>
                        </div>
                        <br/>
                        <div class="row">
                            <label class="col-sm-1">
                                <h4>Proveedor:</h4>
                            </label>
                            <div class="col-sm-6">
                                <select class="form-control" name="Proveedor" id="Proveedor" onchange="">
                                    <option value="">--Proveedor--</option>
                                    <%
                                        try {
                                            con.conectar();
                                            ResultSet rset = null;

                                            rset = con.consulta("SELECT F_Id, F_Proveedor FROM tb_enseresproveedor;");

                                            while (rset.next()) {
                                    %>
                                    <option value="<%=rset.getString(1)%>"
                                            <%
                                                if(proveedor!=null){
                                                    if (proveedor.equals(rset.getString(1))) {
                                                        out.println("selected");
                                                    }
                                                }
                                            %>
                                            ><%=rset.getString(2)%></option>
                                    <%
                                            }
                                        } catch (Exception e) {
                                            Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, e);
                                        } finally {
                                            try {
                                                con.cierraConexion();
                                            } catch (SQLException ex) {
                                                Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, ex);
                                            }
                                        }
                                    %>
                                </select>
                            </div>
                        </div>
                        <br/>
                        <div class="row">
                            <label class="col-sm-2">
                                <h4>Fecha de Entrega:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="date" class="form-control" id="Fecha" name="Fecha" value="<%=fecEnt%>"/>
                            </div>
                        </div>
                        <br/>
                        <div class="row">

                            <label class="col-sm-1 text-right">
                                <h4>Clave:</h4>
                            </label>
                            <div class="col-sm-8">
                                <select name="ClaPro" id="ClaPro" class="form-control">
                                    <option>-- Seleccione --</option>
                                    <%
                                        try {
                                            con.conectar();
                                            ResultSet rset = null;
                                            rset = con.consulta("SELECT F_Id, CONCAT(F_Insumos, ' - ', F_UM) FROM tb_enseres WHERE F_Sts = 'A';");
                                            while (rset.next()) {
                                    %>
                                    <option value="<%=rset.getString(1)%>"><%=rset.getString(2)%></option>
                                    <%
                                            }
                                        } catch (Exception e) {
                                            Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, e);
                                        } finally {
                                            try {
                                                con.cierraConexion();
                                            } catch (SQLException ex) {
                                                Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, ex);
                                            }
                                        }
                                    %>
                                </select>
                            </div>
                        </div>
                        <div class="row">                            
                            <label class="col-sm-2 text-right">
                                <h4>Piezas a Entregar:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" name="CanPro" id="CanPro" data-behavior="only-num" />
                            </div>
                        </div>
                        <div class="row">                            
                            <label class="col-sm-2 text-right">
                                <h4>Costo unitario:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" name="costoUnitario" id="costoUnitario" data-behavior="only-num" />
                            </div>
                            <label class="col-sm-2 text-right">
                                <h4>Descuento:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" onchange="calculaTotal()" name="descuento" id="descuento" data-behavior="only-num" placeholder="%"/>
                            </div>
                             <label class="col-sm-2 text-right">
                                <h4>IVA:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" onchange="calculaTotal()" name="iva" id="iva" data-behavior="only-num" placeholder="%"/>
                            </div>
                        </div>
                        <div class="row">    
                             <label class="col-sm-2 text-right">
                                <h4>Subtotal:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" id="subtotalDis" data-behavior="only-num" disabled/>
                                <input type="text" class="hidden" name="subtotal" id="subtotal" data-behavior="only-num"/>
                            </div>
                             <label class="col-sm-2 text-right">
                                <h4>Total:</h4>
                            </label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control" name="total" id="totalDis" data-behavior="only-num" disabled="">
                                <input type="text" class="hidden" name="total" id="total" data-behavior="only-num"/>
                            </div>
                        </div>
                        <br/>
                        <button class="btn btn-block btn-primary" name="accion" value="capturarEnseres" onclick="return validaCaptura();">Capturar</button>
                    </div>
                </div>
            </form>
            <br/>
            <table class="table table-bordered table-condensed table-striped">
                <tr>
                    <td><strong>Descripción</strong></td>
                    <td><strong>Cantidad</strong></td>
                    <td><strong>Costo Unitario</strong></td>
                    <td><strong>Descuento %</strong></td>
                    <td><strong>IVA %</strong></td>
                    <td><strong>Subtotal</strong></td>
                    <td><strong>Total</strong></td>
                    <td></td>
                </tr>
                <%
                    int banConfirma = 0;
                    try {
                        con.conectar();
                        ResultSet rset = con.consulta("SELECT E.F_Insumos, O.F_Cant, O.F_Id, O.F_CostoUnitario, O.F_Descuento, O.F_Iva, O.F_Subtotal, O.F_Total FROM tb_enseresoc O INNER JOIN tb_enseres E ON O.F_IdEnseres = E.F_Id WHERE O.F_Sts = 0 AND F_Usuario = '" + (String) sesion.getAttribute("IdUsu") + "' AND F_Oc = '" + NoCompra + "';");
                        while (rset.next()) {
                            banConfirma = 1;
                %>
                <tr>
                    <td><%=rset.getString(1)%></td>
                    <td><%=formatter.format(rset.getInt(2))%></td>
                    <td><%=formatter.format(rset.getFloat(4))%></td>
                    <td><%=formatter.format(rset.getFloat(5))%></td>
                    <td><%=formatter.format(rset.getFloat(6))%></td>
                    <td><%=formatter.format(rset.getFloat(7))%></td>
                    <td><%=formatter.format(rset.getFloat(8))%></td>
                    <td>
                        <form action="CapturaPedidos" method="post">
                            <input name="id" value="<%=rset.getString(3)%>" class="hidden" />
                            <button class="btn btn-primary" name="accion" value="eliminaEnseres"><span class="glyphicon glyphicon-remove"></span></button>
                        </form>
                    </td>
                </tr>
                <%
                        }
                    } catch (Exception e) {
                        Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, e);
                    } finally {
                        try {
                            con.cierraConexion();
                        } catch (SQLException ex) {
                            Logger.getLogger("capturaMedalfa.jsp").log(Level.SEVERE, null, ex);
                        }
                    }
                %>

            </table>
            <div class="row">
                <%
                    if (banConfirma == 1) {
                %>
                <form name="FormCaptura" action="CapturaPedidos" method="post">
                    <div class="col-sm-6">
                        <input class="hidden" name="NoCompra" value="<%=NoCompra%>"/>
                        <button class="btn btn-primary btn-block" name="accion" value="confirmarEnseres" onclick="return confirm('¿Seguro que desea CONFIRMAR el pedido?')">Confirmar Orden de Compra</button>
                    </div>
                    <div class="col-sm-6">
                        <button class="btn btn-primary btn-block" name="accion" value="cancelarEnseres" onclick="return confirm('¿Seguro que desea CANCELAR el pedido?')">Limpiar Pantalla</button>
                    </div>
                </form>
                <%
                    }
                %>
            </div>
        </div>
        <%@include file="jspf/piePagina.jspf" %>
        <script src="js/jquery-2.1.4.min.js" type="text/javascript"></script>
        <script type="text/javascript" src="js/bootstrap.js"></script>
        <script src="js/jquery.alphanum.js" type="text/javascript"></script>
        <script src="js/select2.js" type="text/javascript"></script>


        <script type="text/javascript">

                            $("#Proveedor").select2();
                            $("#ClaPro").select2();
                            var cedis = "<%=cedis%>";

                            $("#cedis option[value=" + cedis + "] ").prop('selected', 'selected');
                            $("#cedis").val(cedis);
                            $("[data-behavior~=only-alphanum-white]").alphanum({
                                allow: '.',
                                disallow: "'",
                                allowSpace: true
                            });
                            $("[data-behavior~=only-num]").numeric({
                                allowMinus: false,
                                allowThouSep: false
                            });




                            function focusLocus() {
                                document.getElementById('Proveedor').focus();
                                if (document.getElementById('Fecha').value !== "") {
                                    document.getElementById('ClaPro').focus();
                                }
                                if (document.getElementById('ClaPro').value !== "") {
                                    document.getElementById('Prioridad').focus();
                                }
                            }

                            function validaClaDes(boton) {
                                var btn = boton.value;
                                var prove = document.getElementById('Proveedor').value;
                                var fecha = document.getElementById('Fecha').value;
                                var hora = document.getElementById('Hora').value;
                                var cedis = document.getElementById('cedis').value;
                                var NoCompra = document.getElementById('NoCompra').value;
                                if (prove === "" || fecha === "" || hora === "0:00" || NoCompra === "" || cedis === "") {
                                    alert("Complete los datos");
                                    return false;
                                }
                                var valor = "";
                                var mensaje = "";
                                if (btn === "ClaPro") {
                                    valor = document.getElementById('ClaPro').value;
                                    mensaje = "Introduzca la clave";
                                }
                                if (btn === "Descripcion") {
                                    valor = document.getElementById('Descripcion').value;
                                    mensaje = "Introduzca la descripcion";
                                }
                                if (valor === "") {
                                    alert(mensaje);
                                    return false;
                                }
                                return true;
                            }

                            function validaCaptura() {
                                var ClaPro = document.getElementById('ClaPro').value;
                                var DesPro = document.getElementById('DesPro').value;
                                var CanPro = document.getElementById('CanPro').value;
                                var proveedor = document.getElementById('Proveedor').value;
                                if (ClaPro === "" |DesPro === "" || CanPro === "") {
                                    alert("Complete los datos");
                                    return false;
                                }
                                var CanRes = document.getElementById('CantRest').value;
                                CanRes = CanRes.replace(",", "");
                                CanRes = CanRes.replace(",", "");
                                CanRes = CanRes.replace(",", "");
                                CanRes = CanRes.replace(",", "");
                                CanRes = CanRes.replace(",", "");
                                if (parseInt(CanRes) < parseInt(CanPro) && proveedor !== '63' && proveedor !== '19') {
                                    alert("La Cantidad Solicitada no puede ser mayor a la Cantidad Restante");
                                    return false;
                                }
                                return true;
                            }
                            
                            function calculaTotal(){
                                var CanPro = document.getElementById('CanPro').value;
                                var costoUnitario = document.getElementById('costoUnitario').value;
                                var descuento = document.getElementById('descuento').value;
                                var iva = document.getElementById('iva').value;
                                var total=0;
                                var subtotal=0;
                                CanPro = parseFloat(CanPro);
                                if(costoUnitario !== ""){
                                    costoUnitario = parseFloat(costoUnitario);
                                    subtotal = costoUnitario * CanPro;
                                    total = subtotal;
                                    if(descuento !== ""){
                                        descuento = parseFloat(descuento);
                                        subtotal = costoUnitario * (1 - (descuento/100.00));
                                        subtotal = subtotal * CanPro;
                                        total= subtotal;
                                    }
                                    if(iva !== ""){
                                        total = subtotal*(1+ (parseFloat(iva)/100.00));
                                    }
                                    document.getElementById('subtotal').value= subtotal;
                                    document.getElementById('subtotalDis').value= subtotal;
                                    document.getElementById('total').value= total.toFixed(2);
                                    document.getElementById('totalDis').value= total.toFixed(2);
                                }
                            }
        </script>
    </body>

</html>
