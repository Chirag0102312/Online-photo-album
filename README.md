[Online_Photo_Album_README.md](https://github.com/user-attachments/files/35734724/Online_Photo_Album_README.md)
# Online Photo Album

![Java](https://img.shields.io/badge/Java-17+-ED8B00) ![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1) ![Jakarta](https://img.shields.io/badge/Jakarta-Servlets-167D7F) ![Tomcat](https://img.shields.io/badge/Apache%20Tomcat-Web%20Server-F8DC75)

A Java-based academic web application for uploading, displaying and deleting photos. It combines JSP pages and Jakarta Servlets with a MySQL database using JDBC. Photos are stored in a local uploads folder while the database stores filenames and timestamps.

## Features

- Photo upload through a multipart form with a selected-file preview label.
- Responsive gallery displaying photos in reverse chronological order.
- Delete photos from the gallery, database and local storage.
- Dark-themed responsive interface with CSS animations and a deletion confirmation prompt.
- MySQL persistence using JDBC and prepared statements for inserts and deletes.

## Technology stack

| Layer | Technology |
| --- | --- |
| Frontend | JSP, HTML, CSS, JavaScript |
| Backend | Java, Jakarta Servlets |
| Database | MySQL, JDBC |
| Server | Apache Tomcat 10.1 or 11 |
| Build | Maven (added for repository setup) |

## Application workflow

```mermaid
flowchart LR
    A[Browser / JSP upload form] --> B[UploadServlet]
    B --> C[Local uploads folder]
    B --> D[MySQL photos table]
    D --> E[Gallery JSP]
    C --> E
    E --> F[DeleteServlet]
    F --> C
    F --> D
```

## Setup and installation

### Prerequisites

- JDK 17 or later
- Apache Maven
- MySQL Server
- Apache Tomcat 10.1 or 11 (Jakarta-compatible)

### 1. Set up the database

Run `setup.sql` in MySQL Workbench or the MySQL command-line client. It creates the `photoalbum` database and `photos` table. In an administrator SQL session, create a dedicated local database user (replace the placeholder with a new password):

```sql
CREATE USER 'photoalbum_user'@'localhost' IDENTIFIED BY 'REPLACE_WITH_A_NEW_PASSWORD';
GRANT SELECT, INSERT, DELETE ON photoalbum.* TO 'photoalbum_user'@'localhost';
```

### 2. Configure database access

The source reads database connection details from environment variables. Set them in the terminal that will launch Tomcat. On Windows PowerShell:

```powershell
$env:PHOTOALBUM_DB_URL = 'jdbc:mysql://localhost:3306/photoalbum'
$env:PHOTOALBUM_DB_USER = 'photoalbum_user'
$env:PHOTOALBUM_DB_PASSWORD = Read-Host 'Enter database password'
```

Never put real passwords in source code or commit them to GitHub. The variables must be available to the Tomcat process; a separately started Windows service will not inherit this shell's environment.

### 3. Build and deploy

From the repository root, run:

```bash
mvn clean package
```

Copy `target/photoalbum.war` into your Tomcat installation's `webapps` folder. Start Tomcat from the same terminal where the database variables are set. For example, in PowerShell (change the path to your installation):

```powershell
$tomcat = 'C:\apache-tomcat-11'
Copy-Item target/photoalbum.war "$tomcat\webapps\photoalbum.war"
& "$tomcat\bin\catalina.bat" run
```

Open [http://localhost:8080/photoalbum/](http://localhost:8080/photoalbum/) in your browser. Select a sample image, upload it, view the gallery and test deletion. The server creates the uploads folder when needed.

## Project structure

```text
online-photo-album/
├── src/
│   ├── DBConnection.java
│   ├── UploadServlet.java
│   └── DeleteServlet.java
├── webapp/
│   ├── index.jsp
│   ├── gallery.jsp
│   └── WEB-INF/
│       └── web.xml
├── setup.sql
├── pom.xml
├── README.md
└── .gitignore
```

## Database schema

The `photos` table contains `id` (auto-increment primary key), `image_name` and `created_at` (timestamp). Image bytes are stored on disk, not in MySQL.

## Limitations and future scope

This is a local educational prototype, not a production-ready or multi-user service. It has no authentication or access control. Uploads are not robustly validated on the server, filenames can collide, gallery output needs HTML escaping, deletion uses GET and needs CSRF protection, and JDBC resource/error handling needs improvement. Use only in a trusted local environment with non-sensitive sample images; do not expose the running app to the internet until these issues are addressed. Future improvements could add authentication, album grouping, safe file storage outside the web root, upload validation, unique filenames and robust resource management.

The repository excludes the local Tomcat installation, third-party binaries, compiled classes and user uploads. A Maven build descriptor and environment-based database settings were added for portability. The application logic is otherwise retained.
