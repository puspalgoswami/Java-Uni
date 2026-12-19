# College Library Portal — URL Rewriting Demo

A small Maven WAR project showing how a Servlet/JSP application can maintain a
student's `HttpSession` when browser cookies are disabled.

## Requirements
- JDK 11 or later
- Maven
- Apache Tomcat 10.1 (Jakarta Servlet 6.0)

## Demo login
- Username: `student`
- Password: `1234`

These credentials are hard-coded for classroom demonstration only.

## Run
1. Extract the ZIP.
2. Open a terminal in this project folder.
3. Build the WAR:

   ```bash
   mvn clean package
   ```

4. Copy `target/LibrarySessionTracking.war` into Tomcat's `webapps` folder.
5. Start Tomcat and open:

   `http://localhost:8080/LibrarySessionTracking/login.jsp`

6. Log in using the demo credentials.

## Test with cookies disabled
1. Disable cookies for localhost in your browser (or use a fresh test browser profile).
2. Log in and navigate between Dashboard, Search Books and Reserve a Book.
3. When cookies are disabled, the container can append `;jsessionid=...` to encoded URLs.
4. The same session should be available on each page, provided you follow the application's encoded links.

## Where session tracking happens
- `request.getSession(true)` creates the session after successful login.
- `session.setAttribute("student", username)` stores the logged-in student.
- `response.encodeURL(...)` encodes links and form actions.
- `response.encodeRedirectURL(...)` encodes redirect destinations.
- Each protected JSP checks `session.getAttribute("student")`.

## Important notes
- This demo uses Jakarta imports and therefore requires Tomcat 10.1+. For Tomcat 9,
  change `jakarta.servlet.*` imports to `javax.servlet.*` and use the matching Servlet API.
- URL rewriting exposes the session ID in URLs, browser history, logs and potentially
  referrer headers. Use HTTPS, avoid sharing URLs, set short session timeouts, and
  prefer cookie-based sessions where possible.
- Real applications must authenticate against a database and should use CSRF protection.
- Book search and reservation are illustrative UI flows; they are not connected to a database.
