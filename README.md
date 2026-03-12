## Mini Social Network (Java Servlet & JSP)

This is a personal learning project: a **mini social network / discussion platform** built with Java Servlet, JSP, and plain JavaScript.

The goal of this project is to practice full‑stack web development with classic Java web technologies (Servlet/JSP, JDBC/DAO, HTML/CSS/JS).

### Tech Stack

- **Backend**: Java, Servlet, JSP
- **Database Access**: JDBC, DAO pattern
- **Frontend**: HTML, CSS, Bootstrap, vanilla JavaScript
- **View Layer**: JSP pages
- **Build/IDE**: NetBeans (Ant), JDK 8+ (or compatible)

### Main Features

- **Authentication**
  - User registration and login
  - Basic session-based authentication

- **User & Social**
  - User profile page
  - Follow / unfollow other users
  - View other users' home pages

- **Posts & Interactions**
  - Create and view posts
  - Like / unlike posts
  - Bookmark / unbookmark posts
  - Comments and basic interactions
  - Hashtags for organizing content

- **Admin Area**
  - Manage users
  - Manage posts
  - Manage hashtags

### Project Structure (high level)

- `src/java`
  - `controller`: Servlet controllers (login, home, explore, admin, likes, bookmarks, follows, etc.)
  - `dal`: DAO classes and database context
  - `model`: Entity/model classes such as `User`, `Post`, `Comment`, `Bookmark`, `Follow`, `Hashtag`, etc.
- `web`
  - JSP views (home, profile, explore, bookmark, admin, login, signup, search, etc.)
  - Static assets: CSS, JS, images/SVG
- `db/data.sql`
  - Sample data and schema used during development

### How to Run (Development)

1. **Requirements**
   - JDK 8+ (or compatible)
   - Apache Tomcat / GlassFish or another Servlet container
   - NetBeans (or any IDE that supports Java web projects)
   - A relational database (e.g. MySQL)

2. **Database Setup**
   - Create a database (for example `project2_social`).
   - Run the SQL script in `db/data.sql` to create tables and insert sample data.
   - Update the database configuration in the project's database context class (e.g. `DBContext`) to match your local database URL, username, and password.

3. **Import & Run**
   - Open the project in NetBeans (or your preferred IDE).
   - Configure the server (Tomcat/GlassFish).
   - Deploy and run the project on the application server.
   - Open the application in your browser (for example `http://localhost:8080/knmw`).

4. **Demo Accounts (example)**
   - Regular user: `user1 / 123456`
   - Admin user: `admin / 123456`
   - (Adjust according to the actual data in `db/data.sql`.)

### What I Practiced in This Project

- Implementing the MVC pattern with Servlet, JSP, and DAO
- Designing relational tables for users, posts, follows, likes, bookmarks, and hashtags
- Handling session-based authentication
- Building interactive UI using plain JavaScript and the Fetch API
- Basic admin panel for content and user management

### Notes

This is a learning project and not intended for production use. Security, validation, and error handling are simplified for study purposes.

