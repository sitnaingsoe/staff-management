package controller;

import java.io.IOException;
import java.util.Properties;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.management.monitor.MonitorSettingException;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


/**
 * Servlet implementation class SentMailServlet
 */
public class SendEmailController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SendEmailController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		String studentEmails = request.getParameter("studentEmails");
        String subject = request.getParameter("subject");
        String messageContent = request.getParameter("messageContent");
        System.out.println("Email"+studentEmails);
        // Sender's email and password (you need to replace these with your actual email)
        final String senderEmail = "projecttwo481@gmail.com";
        final String senderPassword = "ihggaxdpfccsjrmx";

        // Setup mail server properties
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com"); // Replace with your email server's SMTP host
        props.put("mail.smtp.port", "587"); // SMTP port (usually 587)

        // Get the Session object
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderEmail, senderPassword);
            }
        });

        try {
            // Create a default MimeMessage object
            Message message = new MimeMessage(session);

            // Set From: header field of the header
            message.setFrom(new InternetAddress(senderEmail));

            // Set Subject: header field
            message.setSubject(subject);

            // Set the actual message
            message.setContent(messageContent, "text/html");
            //send email to one student
            message.addRecipient(Message.RecipientType.TO, new InternetAddress(studentEmails));
            Transport.send(message);
			/*
			 * // Send email to all student emails for (String studentEmail : studentEmails)
			 * { message.addRecipient(Message.RecipientType.TO, new
			 * InternetAddress(studentEmail)); Transport.send(message); }
			 */
            response.getWriter().println("\nEmails sent successfully!");
        } catch (MessagingException e) {
            response.getWriter().println("\nError sending emails: " + e.getMessage());
        }
	}

}
