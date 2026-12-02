import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/delete")
public class DeleteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String photoId = request.getParameter("id");

            if (photoId == null || photoId.isEmpty()) {
                response.sendRedirect("gallery.jsp");
                return;
            }

            Connection con = DBConnection.getConnection();

            // Get the image filename
            PreparedStatement ps1 = con.prepareStatement(
                    "SELECT image_name FROM photos WHERE id = ?");
            ps1.setInt(1, Integer.parseInt(photoId));
            ResultSet rs = ps1.executeQuery();

            String fileName = null;
            if (rs.next()) {
                fileName = rs.getString("image_name");
            }

            rs.close();
            ps1.close();

            // Delete the record from database
            PreparedStatement ps2 = con.prepareStatement(
                    "DELETE FROM photos WHERE id = ?");
            ps2.setInt(1, Integer.parseInt(photoId));
            ps2.executeUpdate();
            ps2.close();

            // Delete the file from uploads folder
            if (fileName != null) {
                String uploadPath = getServletContext().getRealPath("")
                        + "uploads" + File.separator + fileName;
                File file = new File(uploadPath);
                if (file.exists()) {
                    file.delete();
                }
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("gallery.jsp");
    }
}
