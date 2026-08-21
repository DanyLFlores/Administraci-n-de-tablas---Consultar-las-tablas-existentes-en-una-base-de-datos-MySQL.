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

@WebServlet(name = "ListarTablasServlet", urlPatterns = {"/listar-tablas"})
public class ListarTablasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String> tablas = new ArrayList<>();
        String error = null;

        try (Connection con = conexion.obtenerConexion();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery("SHOW TABLES")) {

            while (rs.next()) {
                tablas.add(rs.getString(1));
            }

        } catch (SQLException e) {
            error = "No se pudo obtener el listado de tablas: " + e.getMessage();
        }

        request.setAttribute("tablas", tablas);
        request.setAttribute("error", error);
        request.getRequestDispatcher("/listarTablas.jsp").forward(request, response);
    }
}
