# Send Email Using Spring Boot | Gmail SMTP | Java Mail Sender

## What is JavaMailSender?
JavaMailSender is a Spring abstraction over JavaMail API that makes sending emails simple

It supports:
Plain text emails
HTML emails
Attachments
Inline images

## When is Email Used in Backend?
User registration verification
Password reset links
Notifications & alerts
Reports & invoices
System failure alerts

## Dependency Required
Maven
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-mail</artifactId>
</dependency>

## Gmail SMTP Configuration
application.properties
spring.mail.host=smtp.gmail.com
spring.mail.port=587
spring.mail.username=your_email@gmail.com
spring.mail.password=your_app_password

spring.mail.properties.mail.smtp.auth=true
spring.mail.properties.mail.smtp.starttls.enable=true

Important:
Do NOT use your normal Gmail password
Enable 2-Step Verification
Generate App Password from Google Account → Security

## Basic Email (Plain Text)
Email Service
@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    public void sendSimpleEmail(String to, String subject, String body) {

        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(to);
        message.setSubject(subject);
        message.setText(body);

        mailSender.send(message);
    }
}