package org.example;

import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class ServletConfig  {

    @Bean
    public ServletRegistrationBean<StudentServlet> studentServlet(
            StudentService studentService) {

        return new ServletRegistrationBean<>(
                new StudentServlet(studentService),
                "/students/*"
        );
    }
}