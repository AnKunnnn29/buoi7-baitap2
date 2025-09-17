package murach.download;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import murach.business.User;
import murach.data.UserIO;

@WebServlet("/download")
public class DownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException, ServletException {

        String action = request.getParameter("action");
        if (action == null) {
            action = "viewAlbums";
        }

        String url = "/index.jsp";
        switch (action) {
            case "viewAlbums":
                url = "/index.jsp";
                break;
            case "checkUser":
                url = checkUser(request);
                break;
            case "logout":
                url = logout(request);
                break;
        }

        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException, ServletException {

        String action = request.getParameter("action");
        String url = "/index.jsp";

        switch (action) {
            case "registerUser":
                url = registerUser(request);
                break;
            case "loginUser":
                url = loginUser(request);
                break;
        }

        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    private String checkUser(HttpServletRequest request) {
        String productCode = request.getParameter("productCode");
        HttpSession session = request.getSession();
        session.setAttribute("productCode", productCode);

        User user = (User) session.getAttribute("user");

        if (user == null) {
            request.setAttribute("user", new User());
            return "/register.jsp";
        } else {
            return "/" + productCode + "_download.jsp";
        }
    }

    private String registerUser(HttpServletRequest request) {
        String email = request.getParameter("email");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");

        ServletContext sc = getServletContext();
        String path = sc.getRealPath("/WEB-INF/EmailList.txt");

        // kiểm tra đã tồn tại chưa
        User existingUser = UserIO.getUser(email, path);
        User user;

        if (existingUser != null) {
            user = existingUser;
        } else {
            user = new User(firstName, lastName, email);
            UserIO.add(user, path);
        }

        HttpSession session = request.getSession();
        session.setAttribute("user", user);

        String productCode = (String) session.getAttribute("productCode");
        if (productCode != null) {
            return "/" + productCode + "_download.jsp";
        } else {
            return "/index.jsp"; // tránh null_download.jsp
        }
    }

    private String loginUser(HttpServletRequest request) {
        String email = request.getParameter("email");

        ServletContext sc = getServletContext();
        String path = sc.getRealPath("/WEB-INF/EmailList.txt");

        User existingUser = UserIO.getUser(email, path);

        if (existingUser != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", existingUser);

            String productCode = (String) session.getAttribute("productCode");
            if (productCode != null) {
                return "/" + productCode + "_download.jsp";
            } else {
                return "/index.jsp";
            }
        } else {
            request.setAttribute("message", "Email chưa được đăng ký. Vui lòng đăng ký mới.");
            return "/register.jsp";
        }
    }

    private String logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        return "/index.jsp";
    }
}
