package com.example.experiment7.config;

import com.example.experiment7.entity.AppUser;
import com.example.experiment7.entity.Role;
import com.example.experiment7.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner seedUsers(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        return args -> {
            if (userRepository.count() > 0) {
                return;
            }

            userRepository.save(new AppUser("user1", passwordEncoder.encode("user123"), Role.ROLE_USER));
            userRepository.save(new AppUser("admin1", passwordEncoder.encode("admin123"), Role.ROLE_ADMIN));
        };
    }
}
