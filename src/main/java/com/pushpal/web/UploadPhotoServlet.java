package com.pushpal.web;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import com.pushpal.db.DatabaseConnector;

@WebServlet("/UploadPhotoServlet")
@MultipartConfig // THIS ANNOTATION IS ESSENTIAL FOR FILE UPLOADS
public class UploadPhotoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // --- 1. GET FORM DATA ---
        String description = request.getParameter("description");
        Part filePart = request.getPart("photo"); // Gets the file
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString(); // Sanitizes file name
        String userEmail = (String) request.getSession().getAttribute("email");
        
        // --- 2. SAVE THE FILE TO THE "uploads" FOLDER ---
        
        // ** THIS IS THE FIX **
        // We get the root path of the application first, e.g., ".../wtpwebapps/PushPalApp/"
        String appPath = request.getServletContext().getRealPath("/");
        
        // Then we manually add our folder name
        String uploadPath = appPath + "uploads";
        
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir(); // Create the directory if it doesn't exist
        }
        // ** END OF FIX **

        // Create a unique file name to prevent overwrites
        String uniqueFileName = userEmail.split("@")[0] + "_" + System.currentTimeMillis() + "_" + fileName;
        String filePath = uploadPath + File.separator + uniqueFileName;
        
        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, Paths.get(filePath), StandardCopyOption.REPLACE_EXISTING);
        }

        // --- 3. SAVE FILE INFO TO DATABASE ---
        Connection conn = DatabaseConnector.getConnection();
        try {
            String sql = "INSERT INTO progress_photos (user_email, upload_date, description, file_name) VALUES (?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userEmail);
            pstmt.setDate(2, java.sql.Date.valueOf(LocalDate.now())); // Today's date
            pstmt.setString(3, description);
            pstmt.setString(4, uniqueFileName); // Save only the unique file name
            
            pstmt.executeUpdate();
            
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }

        // --- 4. REDIRECT BACK TO THE PROGRESS PAGE ---
        response.sendRedirect("progress.jsp");
    }
}