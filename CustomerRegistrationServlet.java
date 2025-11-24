package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/reg")
public class CustomerRegistrationServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res)throws ServletException,IOException
	{
		CustomerBean cb=new CustomerBean();
		cb.setC_uname(req.getParameter("uname"));
		cb.setC_pwd(req.getParameter("pword"));
		cb.setC_fname(req.getParameter("fname"));
		cb.setC_lname(req.getParameter("lname"));
		cb.setC_add(req.getParameter("addr"));
		cb.setC_mail(req.getParameter("mid"));
		cb.setC_mobile(req.getParameter("phno"));
		int rowCount=new CustomerRegisterDAO().insertCustomerDeatils(cb);
		if(rowCount>0)
		{
			req.setAttribute("msg", "Customer details added!!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}
		else
			throw new RuntimeException("Customer Details  NOT Inserted!!!");	
	}
}