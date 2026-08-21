package controlador;

import conexion.conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "EliminarTablaServlet", urlPatterns = {"/eliminar-tabla"})
public class EliminarTablaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String tablaSolicitada = request.getParameter("tabla");
        String mensaje;
        boolean exito = false;
        List<String> tablas = new ArrayList<>();

        try (Connection con = conexion.obtenerConexion()) {

          
            try (Statement stmtLista = con.createStatement();
                 ResultSet rs = stmtLista.executeQuery("SHOW TABLES")) {
                while (rs.next()) {
                    tablas.add(rs.getString(1));
                }
            }

            
            if (tablaSolicitada == null || !tablas.contains(tablaSolicitada)) {
                mensaje = "La tabla indicada no existe o el nombre no es válido.";
            } else {
                
                try (Statement stmtDrop = con.createStatement()) {
                    stmtDrop.executeUpdate("DROP TABLE `" + tablaSolicitada + "`");
                    exito = true;
                    mensaje = "La tabla '" + tablaSolicitada + "' fue eliminada correctamente.";
                    tablas.remove(tablaSolicitada);
                } catch (SQLException e) {
                    mensaje = "Error al eliminar la tabla: " + e.getMessage();
                }
            }

        } catch (SQLException e) {
            mensaje = "Error de conexión con la base de datos: " + e.getMessage();
        }

        request.setAttribute("tablas", tablas);
        request.setAttribute("mensaje", mensaje);
        request.setAttribute("exito", exito);
        request.getRequestDispatcher("/listarTablas.jsp").forward(request, response);
    }
}
