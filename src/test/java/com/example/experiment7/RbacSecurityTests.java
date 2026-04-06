package com.example.experiment7;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class RbacSecurityTests {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void publicEndpoint_isAccessibleWithoutAuth() throws Exception {
        mockMvc.perform(get("/api/public/hello"))
                .andExpect(status().isOk());
    }

    @Test
    void userEndpoint_withoutAuth_returns401() throws Exception {
        mockMvc.perform(get("/api/user/profile"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void userEndpoint_withUserAuth_returns200() throws Exception {
        mockMvc.perform(get("/api/user/profile")
                        .with(SecurityMockMvcRequestPostProcessors.httpBasic("user1", "user123")))
                .andExpect(status().isOk());
    }

    @Test
    void adminEndpoint_withUserAuth_returns403() throws Exception {
        mockMvc.perform(get("/api/admin/dashboard")
                        .with(SecurityMockMvcRequestPostProcessors.httpBasic("user1", "user123")))
                .andExpect(status().isForbidden());
    }

    @Test
    void adminEndpoint_withAdminAuth_returns200() throws Exception {
        mockMvc.perform(get("/api/admin/dashboard")
                        .with(SecurityMockMvcRequestPostProcessors.httpBasic("admin1", "admin123")))
                .andExpect(status().isOk());
    }

    @Test
    void loginEndpoint_withValidBasicAuth_returns200() throws Exception {
        mockMvc.perform(post("/api/auth/login")
                        .with(SecurityMockMvcRequestPostProcessors.httpBasic("user1", "user123")))
                .andExpect(status().isOk());
    }

    @Test
    void loginEndpoint_withoutAuth_returns401() throws Exception {
        mockMvc.perform(post("/api/auth/login"))
                .andExpect(status().isUnauthorized());
    }
}
