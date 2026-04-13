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
import org.hibernate.query.Query;

import com.gqt.entity.Student;
@WebServlet("/ModifyRecord")
public class ModifyRecord extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// taking all the data from the user(front-end)
				int sid = Integer.parseInt(request.getParameter("sid"));
				String name = request.getParameter("name");

				// creating session factory object
				SessionFactory sf = new Configuration().configure().buildSessionFactory();
				Session session = sf.openSession();
                //beginning transaction
				session.beginTransaction();
				// get existing record
				Student s = session.get(Student.class, sid);
				// update only name
				Query<?> q = session.createQuery(
						"update Student set name = :name where sid = :sid");

					q.setParameter("name", name);
					q.setParameter("sid", sid);

					int result = q.executeUpdate();

				session.getTransaction().commit();
				session.close();

				// redirect to success page
				response.sendRedirect("/GQT-Students-Management-System/modify.jsp?status=success");
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}
}
