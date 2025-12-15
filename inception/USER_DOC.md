# User Documentation

## Services
This project launches a secure WordPress stack:
1. **NGINX:** Secure web server (entry point).
2. **WordPress:** The website and content management system.
3. **MariaDB:** The database backend.

## How to Run
1. Open a terminal in the project folder.
2. Type `make` and wait for the build to finish.
3. To stop the website, type `make down`.

## Accessing the Website
1. Open your web browser.
2. Go to: `https://rallali.42.fr`
3. **Security Warning:** You will see a warning because we use a self-signed certificate. Click **"Advanced"** -> **"Proceed to site"**.

## Administration
- **Admin Panel:** `https://rallali.42.fr/wp-admin`
- **Login:** Use the credentials provided in the `.env` file (User/Password).
- **Database:** The database is not accessible from the internet, only internally by WordPress.