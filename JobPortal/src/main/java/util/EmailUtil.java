package util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailUtil {

    public static void sendEmail(String toEmail) {

        final String fromEmail = "tejasridulla89@gmail.com";
        final String password = "hhbs zemw emiy pqmj"; // 🔴 replace

        Properties props = new Properties();

        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

        try {
            Message message = new MimeMessage(session);

            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO,
                    InternetAddress.parse(toEmail));

            message.setSubject("Job Application Confirmation");
            message.setText(
            	    "Hello!\n\n" +
            	    "You have successfully applied for the job.\n\n" +
            	    "Our team will review your application and contact you if your profile matches the requirements.\n\n" +
            	    "Please keep checking your email for further updates.\n\n" +
            	    "Best Regards,\n" +
            	    "Job Portal Team"
            	);

            Transport.send(message);

            System.out.println("✅ Email Sent Successfully!");

        } catch (Exception e) {
            System.out.println("❌ Email Failed:");
            e.printStackTrace();
        }
    }
}