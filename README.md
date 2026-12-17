# Ebook-App 📚

A full-stack E-Book Management web application built with **Java (JSP/Servlets)**, **JDBC**, **MySQL**, and **Bootstrap**, containerized with **Docker** and deployed on **Render** with an **Aiven Cloud MySQL** backend.

**Live Demo:** https://ebook-app-hgfn.onrender.com  
*(Note: Hosted on Render's free tier, so the first load may take a few seconds after inactivity.)*

---

## Features

### User Features
- **Browse & View Books:** Explore books across categories (`New`, `Recent`, `Other`/`Old`) and view individual book details.
- **Authentication:** User registration and login system.
- **Shopping Cart & Orders:** Add books to the cart and place orders stored in MySQL.

### Admin Features
- **Admin Dashboard:** Dedicated admin interface (`admin/`) to manage the catalog.
- **Book Management:** Add, update, and manage listed books and pricing.
- **Order Overview:** View customer orders placed on the platform.

---

## Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend** | Java 11, JSP, Servlets, JDBC, JSTL |
| **Frontend** | HTML, CSS, Bootstrap, Font Awesome |
| **Database** | MySQL (Local) / Aiven Cloud MySQL (Production) |
| **Build & Server** | Apache Maven, Apache Tomcat 9 (`ROOT.war`) |
| **Deployment** | Docker, Render |

---

## Database Schema

The application uses the following MySQL tables (Linux/Aiven table names are **case-sensitive**):

- `user` — User accounts, credentials, and address details
- `book_dtls` — Book metadata, category, price, and `photo` filename
- `cart` — Shopping cart items linked to users and books
- `book_order` — Placed order records

---

## Project Structure

```text
Ebook-App/
├── src/
│   └── main/
│       ├── java/com/
│       │   ├── DB/DBConnect.java     # Reads DB credentials from env variables
│       │   ├── DAO/                  # Database access layer (User, Book, Cart, Order)
│       │   ├── entity/               # Java model classes
│       │   └── servlet/              # Request handling servlets
│       └── webapp/
│           ├── img/                  # Book cover images & static assets
│           ├── admin/                # Admin JSP pages
│           ├── index.jsp             # Homepage
│           └── *.jsp                 # Auth, catalog, cart, and order views
├── Dockerfile                        # Docker build & Tomcat deployment setup
├── pom.xml                           # Maven configuration
└── README.md
```

---

## Environment Variables

Configure the following variables in your deployment environment (e.g., Render → **Environment** tab):

| Variable | Description | Example |
| :--- | :--- | :--- |
| `DB_URL` | JDBC connection URL for MySQL | `jdbc:mysql://<HOST>:<PORT>/defaultdb?sslMode=REQUIRED` |
| `DB_USER` | Database username | `<DB_USER>` |
| `DB_PASS` | Database password | `<DB_PASS>` |

> **Note:** Make sure the JDBC URL uses `jdbc:mysql://` at the start and camelCase `sslMode=REQUIRED` at the end (not Aiven's `mysql://` URI format).

---

## Running Locally

### Option 1: Using Maven & Tomcat 9
1. Clone the repository:
   ```bash
   git clone [https://github.com/Mayank9812/Ebook-App.git](https://github.com/Mayank9812/Ebook-App.git)
   cd Ebook-App
   ```
2. Create a MySQL database and import the tables (`user`, `book_dtls`, `cart`, `book_order`).
3. Set the `DB_URL`, `DB_USER`, and `DB_PASS` environment variables to point to your local MySQL instance.
4. Build the WAR file:
   ```bash
   mvn clean package
   ```
5. Deploy the generated WAR file to **Apache Tomcat 9** and open `http://localhost:8080`.

### Option 2: Using Docker
```bash
docker build -t ebook-app .
docker run -p 8080:8080 \
  -e DB_URL="jdbc:mysql://<HOST>:<PORT>/defaultdb?sslMode=REQUIRED" \
  -e DB_USER="<DB_USER>" \
  -e DB_PASS="<DB_PASS>" \
  ebook-app
```

---

## Deployment Notes (Render Free Tier)

- **Ephemeral Filesystem:** Render's free tier uses an ephemeral disk. All book images committed under `src/main/webapp/img/` persist permanently across deployments, while newly uploaded images added through the live Admin panel reset on container restart/redeploy. In a production environment, user-uploaded assets would be stored in cloud object storage (such as **Cloudinary** or **AWS S3**).
- **Case Sensitivity:** Because Render and Aiven run on Linux, database table names (`user`, `book_dtls`) and image filenames/folders (`img/tbate.jpg`) are case-sensitive.
- **Root Context Path:** The application is deployed as `ROOT.war` on Tomcat, so relative paths (like `img/<filename>` and `view_books.jsp`) are used instead of `/Ebook-App/`.