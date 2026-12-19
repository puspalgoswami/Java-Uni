import javax.servlet.*;
import javax.servelt.http.*;
import java.io.*;

public class LoginServlet extends HttpServlet {
        
    public void doGet(HttpServletRequest req, HttpSelvletResponse res) throws IOException {
        
        HttpSession s = req.getSession();
        s.setAttribute("user", "Student");

        res.sendRedirect(
            res.encodeRedirectURL("dashboard.jsp")
        )
    }
}