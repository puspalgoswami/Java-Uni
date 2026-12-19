import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class Email {

    public static void main(String[] args) throws Exception {

        Properties p = new Properties();
        p.put("mail.smtp.host", "smtp.gmail.com");
        p.put("mail.smtp.port", "587");
        p.put("mail.smtp.auth", "true");
        p.put("mail.smtp.starttls.enable", "true");

        Session s = Session.getInstance(p,
                new Authenticator() {
            protected PasswordAuthentication
                    getPasswordAuthentication() {
                return new PasswordAuthentication(
                        "goswamipuspal2005@gmail.com",
                        "181222");
            }
        });

        Message m = new MimeMessage(s);

        m.setFrom(new InternetAddress("sender@gmail.com"));
        m.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse("receiver@gmail.com"));

        m.setSubject("Enquiry");
        m.setText("Hello! I want to enquire about your services.");

        Transport.send(m);

        System.out.println("Email sent successfully!");
    }
}