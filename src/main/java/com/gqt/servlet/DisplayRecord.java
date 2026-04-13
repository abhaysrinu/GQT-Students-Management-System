package com.gqt.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.query.Query;

@WebServlet("/DisplayRecord")
public class DisplayRecord extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Retrieving all the Records from Student table using hibernate
		//Creating SessionFactory
		SessionFactory sf = new Configuration().configure().buildSessionFactory();
		//opening a session
		Session session = sf.openSession();
		Query<?> q = session.createQuery("from Student");
		List<?> resultList = q.getResultList();
		//Storing students information inside a session
		HttpSession hs = request.getSession(true);
		hs.setAttribute("Student", resultList);
		//Loading disp.jsp
		response.sendRedirect("/GQT-Students-Management-System/disp.jsp");
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}
