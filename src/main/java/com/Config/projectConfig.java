package com.Config;

import java.io.UnsupportedEncodingException;
import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Component;

import com.cloudinary.Cloudinary;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import jakarta.servlet.http.HttpServletRequest;

@Configuration
@Component
public class projectConfig {

	@Autowired
	private JavaMailSender mailSender;

	@Value("${spring.mail.username}")
	private String fromEmailId;
	
	public boolean sendMail(String url, String receptEmail) throws UnsupportedEncodingException, MessagingException {

		MimeMessage msg = mailSender.createMimeMessage();
		MimeMessageHelper helper = new MimeMessageHelper(msg);
		helper.setFrom(fromEmailId,"BOOKBOARD");
		helper.setTo(receptEmail);
		String Content = "<p>Hello,</p>" + "<p>You have requested to reset your password. </p>"
				+ "<p>Click the below link to change your password</p>" + "<p><a href=\"" + url
				+ "\">Change my password</a></p>";

		helper.setSubject("Password Reset");
		helper.setText(Content, true);
		mailSender.send(msg);

		return true;
	}
	

	public static String generateUrl(HttpServletRequest request) {
		// TODO Auto-generated method stub
		String siteuRL = request.getRequestURL().toString();
		return siteuRL.replace(request.getServletPath(), "");

	}

	@Bean
	public Cloudinary getCloudinary() {
		Map config = new HashMap();
		config.put("cloud_name", "dzmppnzni");
		config.put("api_key", "158574221876791");
		config.put("api_secret", "ewZDwpgwPaSuFLTXOX46p7Ct5Uc");
		config.put("secure", true);

		return new Cloudinary(config);
	}

}