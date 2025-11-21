package com.uitm.servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ProcessProfile
 * Handles form submission (HTTP POST method)
 */

@WebServlet(name = "ProcessProfile", urlPatterns = {"/ProcessProfile"})
public class ProcessProfile extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. retrieve all parameters from the HTML form using names
        String fullName = request.getParameter("fullName");
        String studentId = request.getParameter("studentId");
        String programCourse = request.getParameter("programCourse");
        String faculty = request.getParameter("faculty");
        String studentEmail = request.getParameter("studentEmail");
        String hobbies = request.getParameter("hobbies");
        String selfIntro = request.getParameter("selfIntro");
        
        // 2. set the retrieved data as attributes in the request object
        request.setAttribute("fullName", fullName);
        request.setAttribute("studentId", studentId);
        request.setAttribute("programCourse", programCourse);
        request.setAttribute("faculty", faculty);
        request.setAttribute("studentEmail", studentEmail);
        request.setAttribute("hobbies", hobbies);
        request.setAttribute("selfIntro", selfIntro);
        
        // 3. define the target JSP page 
        String targetJSP = "/profile_display.jsp";
        
        // 4. forward the request and response objects to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher(targetJSP);
        dispatcher.forward(request, response);
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}