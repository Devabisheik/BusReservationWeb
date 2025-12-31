package BUS_RESERVATION_SYSTEM;

import jakarta.mail.*;
import jakarta.mail.internet.*;

import java.io.File;
import java.util.Properties;

public class SendEmail {

    public static void sendTicketByEmail(String toEmail, String pdfPath) {

        // Sender credentials
        String fromEmail = "abisheikmister@gmail.com";
        String appPassword = "trzq surf nkix flxz"; // App password

        // SMTP properties
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        // Mail session
        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, appPassword);
            }
        });

        try {
            // Create email
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(toEmail)
            );
            message.setSubject("Your Bus Ticket - Booking Successful");

            // ---------- TEXT BODY ----------
            MimeBodyPart textPart = new MimeBodyPart();
            textPart.setText(
                    "Hello,\n\n" +
                    "Your bus booking was successful.\n" +
                    "Please find your ticket attached as a PDF.\n\n" +
                    "Have a safe journey!\n\n" +
                    "Regards,\n" +
                    "Abisheik.R Bus Service"
            );

            // ---------- PDF ATTACHMENT ----------
            MimeBodyPart attachmentPart = new MimeBodyPart();
            File pdfFile = new File(pdfPath);

            if (!pdfFile.exists()) {
                System.out.println("PDF not found: " + pdfPath);
                return;
            }

            attachmentPart.attachFile(pdfFile);

            // ---------- COMBINE ----------
            Multipart multipart = new MimeMultipart();
            multipart.addBodyPart(textPart);
            multipart.addBodyPart(attachmentPart);

            message.setContent(multipart);

            // Send email
            Transport.send(message);
            System.out.println("Ticket email sent successfully!");

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Failed to send ticket email.");
        }
    }
}
