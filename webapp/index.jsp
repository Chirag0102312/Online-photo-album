<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Photo Album - Upload</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            color: #e0e0e0;
        }

        .container {
            width: 100%;
            max-width: 500px;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 20px;
            padding: 60px 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            animation: slideIn 0.6s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #00d4ff, #7c3aed);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-align: center;
            letter-spacing: -1px;
        }

        .subtitle {
            text-align: center;
            font-size: 0.95rem;
            color: #b0b0b0;
            margin-bottom: 40px;
            font-weight: 300;
        }

        .upload-form {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .file-input-wrapper {
            position: relative;
            overflow: hidden;
        }

        .file-input-label {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 20px;
            background: rgba(255, 255, 255, 0.05);
            border: 2px dashed rgba(0, 212, 255, 0.4);
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .file-input-label:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(0, 212, 255, 0.8);
            transform: translateY(-2px);
        }

        #photo {
            display: none;
        }

        .file-name {
            font-size: 0.9rem;
            color: #00d4ff;
            margin-top: 8px;
            font-weight: 500;
        }

        .button-group {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .btn {
            padding: 16px 32px;
            font-size: 1rem;
            font-weight: 600;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-family: 'Poppins', sans-serif;
        }

        .btn-upload {
            background: linear-gradient(135deg, #00d4ff, #7c3aed);
            color: white;
            box-shadow: 0 8px 20px rgba(0, 212, 255, 0.3);
        }

        .btn-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(0, 212, 255, 0.5);
        }

        .btn-upload:active {
            transform: translateY(0);
        }

        .btn-gallery {
            background: rgba(255, 255, 255, 0.1);
            color: #00d4ff;
            border: 1.5px solid rgba(0, 212, 255, 0.5);
        }

        .btn-gallery:hover {
            background: rgba(0, 212, 255, 0.1);
            border-color: rgba(0, 212, 255, 0.8);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 212, 255, 0.2);
        }

        .btn-gallery:active {
            transform: translateY(0);
        }

        a {
            text-decoration: none;
        }

        .gallery-link-btn {
            display: block;
        }

        @media (max-width: 600px) {
            .glass-card {
                padding: 40px 25px;
            }

            h1 {
                font-size: 2rem;
            }

            .file-input-label {
                padding: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="glass-card">
            <h1>Photo Album</h1>
            <p class="subtitle">Upload and share your favorite moments</p>
            
            <form class="upload-form" action="upload" method="post" enctype="multipart/form-data">
                <div class="file-input-wrapper">
                    <label for="photo" class="file-input-label">
                        <span>📁 Choose Photo</span>
                    </label>
                    <input type="file" id="photo" name="photo" accept="image/*" required>
                    <div class="file-name" id="fileName"></div>
                </div>
                
                <div class="button-group">
                    <button type="submit" class="btn btn-upload">Upload Photo</button>
                    <a href="gallery.jsp" class="gallery-link-btn">
                        <button type="button" class="btn btn-gallery">View Gallery</button>
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script>
        const fileInput = document.getElementById('photo');
        const fileName = document.getElementById('fileName');

        fileInput.addEventListener('change', function(e) {
            if (this.files && this.files[0]) {
                fileName.textContent = '✓ ' + this.files[0].name;
                fileName.style.color = '#00ff88';
            }
        });
    </script>
</body>
</html>