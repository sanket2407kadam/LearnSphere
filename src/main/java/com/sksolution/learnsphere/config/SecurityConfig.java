package com.sksolution.learnsphere.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
                //  Disable default login form
                .formLogin(form -> form.disable())

                //  Disable HTTP Basic popup
                .httpBasic(basic -> basic.disable())

                //  Allow all requests
                .authorizeHttpRequests(auth -> auth
                        .anyRequest().permitAll()
                )

                // Disable CSRF (important for JSP + demo)
                .csrf(csrf -> csrf.disable());

        return http.build();
    }
}
