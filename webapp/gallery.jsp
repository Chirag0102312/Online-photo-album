<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Photo Gallery</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f0f1e 0%, #1a1a2e 50%, #16213e 100%);
            min-height: 100vh;
            padding: 40px 20px;
            color: #e0e0e0;
        }

        .header {
            text-align: center;
            margin-bottom: 50px;
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        h1 {
            font-size: 3rem;
            font-weight: 700;
            background: linear-gradient(135deg, #00d4ff, #7c3aed);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
            letter-spacing: -1px;
        }

        .subtitle {
            font-size: 1rem;
            color: #b0b0b0;
            font-weight: 300;
            margin-bottom: 30px;
        }

        .back-btn {
            display: inline-block;
            padding: 12px 24px;
            background: rgba(255, 255, 255, 0.1);
            border: 1.5px solid rgba(0, 212, 255, 0.5);
            color: #00d4ff;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .back-btn:hover {
            background: rgba(0, 212, 255, 0.1);
            border-color: rgba(0, 212, 255, 0.8);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 212, 255, 0.2);
        }

        .gallery-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            animation: gridAppear 0.8s ease-out;
        }

        @keyframes gridAppear {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        .photo-card {
            position: relative;
            overflow: hidden;
            border-radius: 15px;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            aspect-ratio: 1;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }

        .photo-card:hover {
            transform: translateY(-8px) scale(1.02);
            background: rgba(255, 255, 255, 0.08);
            border-color: rgba(0, 212, 255, 0.4);
            box-shadow: 0 12px 40px rgba(0, 212, 255, 0.2);
        }

        .photo-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .photo-card:hover img {
            transform: scale(1.05);
        }

        .photo-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            opacity: 0;
            transition: opacity 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 15px;
            backdrop-filter: blur(5px);
        }

        .photo-card:hover .photo-overlay {
            opacity: 1;
        }

        .photo-name {
            color: #00d4ff;
            font-weight: 600;
            text-align: center;
            padding: 0 15px;
            word-break: break-all;
            font-size: 0.9rem;
        }

        .photo-actions {
            display: flex;
            gap: 10px;
            align-items: center;
            justify-content: center;
        }

        .delete-btn {
            background: rgba(255, 59, 48, 0.8);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.85rem;
        }

        .delete-btn:hover {
            background: rgba(255, 59, 48, 1);
            transform: scale(1.05);
            box-shadow: 0 4px 12px rgba(255, 59, 48, 0.4);
        }

        .delete-btn:active {
            transform: scale(0.98);
        }

        .error-message {
            background: rgba(255, 59, 48, 0.1);
            border: 1px solid rgba(255, 59, 48, 0.5);
            color: #ff6b6b;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            font-size: 1.1rem;
            max-width: 500px;
            margin: 40px auto;
            backdrop-filter: blur(10px);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-icon {
            font-size: 4rem;
            margin-bottom: 20px;
        }

        .empty-title {
            font-size: 1.5rem;
            color: #b0b0b0;
            margin-bottom: 10px;
        }

        .empty-text {
            color: #808080;
            font-size: 1rem;
        }

        .upload-link {
            display: inline-block;
            margin-top: 30px;
            padding: 14px 32px;
            background: linear-gradient(135deg, #00d4ff, #7c3aed);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .upload-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 212, 255, 0.3);
        }

        @media (max-width: 768px) {
            h1 {
                font-size: 2rem;
            }

            .gallery-grid {
                grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
                gap: 15px;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 20px 10px;
            }

            h1 {
                font-size: 1.8rem;
            }

            .gallery-grid {
                grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
                gap: 12px;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Photo Gallery</h1>
        <p class="subtitle">Your moments, beautifully displayed</p>
        <a href="index.jsp" class="back-btn">← Upload More</a>
    </div>

    <div class="gallery-container">
        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    System.getenv().getOrDefault("PHOTOALBUM_DB_URL", "jdbc:mysql://localhost:3306/photoalbum"),
                    System.getenv().getOrDefault("PHOTOALBUM_DB_USER", "photoalbum_user"),
                    System.getenv("PHOTOALBUM_DB_PASSWORD"));

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM photos ORDER BY created_at DESC");

            boolean hasPhotos = false;
            StringBuilder galleryHTML = new StringBuilder();

            while(rs.next()) {
                hasPhotos = true;
                int id = rs.getInt("id");
                String image = rs.getString("image_name");
                galleryHTML.append("<div class='photo-card'>");
                galleryHTML.append("<img src='uploads/").append(image).append("' alt='").append(image).append("'>");
                galleryHTML.append("<div class='photo-overlay'>");
                galleryHTML.append("<div class='photo-name'>").append(image).append("</div>");
                galleryHTML.append("<div class='photo-actions'>");
                galleryHTML.append("<button class='delete-btn' onclick=\"if(confirm('Delete this photo?')) window.location='delete?id=").append(id).append("';\">🗑️ Delete</button>");
                galleryHTML.append("</div>");
                galleryHTML.append("</div>");
                galleryHTML.append("</div>");
            }

            if (hasPhotos) {
                out.println("<div class='gallery-grid'>");
                out.println(galleryHTML.toString());
                out.println("</div>");
            } else {
                out.println("<div class='empty-state'>");
                out.println("<div class='empty-icon'>📸</div>");
                out.println("<div class='empty-title'>No Photos Yet</div>");
                out.println("<div class='empty-text'>Start uploading your favorite moments to build your gallery</div>");
                out.println("<a href='index.jsp' class='upload-link'>Upload Your First Photo</a>");
                out.println("</div>");
            }

            rs.close();
            st.close();
            con.close();

        } catch(Exception e) {
            out.println("<div class='error-message'>⚠️ Unable to load gallery. Please try again later.</div>");
        }
        %>
    </div>
</body>
</html>