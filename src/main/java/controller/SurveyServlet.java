package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import model.User;

/**
 * Controller: nhận dữ liệu từ index.html, đóng gói vào model User,
 * rồi forward sang result.jsp để hiển thị.
 */
@WebServlet("/survey")
public class SurveyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Lấy dữ liệu từ các input trên form (name phải trùng với name trong index.html)
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String age = request.getParameter("age");
        String major = request.getParameter("major");
        String message = request.getParameter("message");

        // 2. Đóng gói vào model
        User user = new User(name, email, age, major, message);

        // 3. Đưa model vào request để JSP lấy ra hiển thị
        request.setAttribute("user", user);

        // 4. Forward sang result.jsp (không dùng redirect vì cần giữ lại request attribute)
        RequestDispatcher dispatcher = request.getRequestDispatcher("/result.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu ai đó gọi trực tiếp bằng GET thì trả về lại trang chủ
        response.sendRedirect("index.html");
    }
}
