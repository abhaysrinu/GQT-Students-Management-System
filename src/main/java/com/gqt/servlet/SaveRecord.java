package com.gqt.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import com.gqt.entity.Student;
@WebServlet("/SaveRecord")
public class SaveRecord extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//taking all the data from the user(front-end)
		int sid = Integer.parseInt(request.getParameter("sid"));
		String name = request.getParameter("fn");
		String gender = request.getParameter("gender");
		String city = request.getParameter("city");
		String course = request.getParameter("course");
		float amount = Float.parseFloat(request.getParameter("amount"));
		//sending data to the Entity class(Student)
		Student s = new Student();
		s.setSid(sid);
		s.setName(name);
		s.setGender(gender);
		s.setCity(city);
		s.setCourse(course);
		s.setAmount(amount);
		//Saving student object into table using Hibernate
		//creating session factory
		SessionFactory sf = new Configuration().configure().buildSessionFactory();
		//opening a session
		Session session = sf.openSession();
		//begin Transaction
		session.beginTransaction();
		session.save(s);
		session.getTransaction().commit();
		session.close();
		//loading save.jsp
		response.sendRedirect("/GQT-Students-Management-System/save.jsp");
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}
