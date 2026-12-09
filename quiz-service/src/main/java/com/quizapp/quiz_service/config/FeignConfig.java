package com.quizapp.quiz_service.config;

import com.quizapp.quiz_service.exception.BadRequestException;
import com.quizapp.quiz_service.exception.ResourceNotFoundException;
import com.quizapp.quiz_service.exception.ServiceUnavailableException;
import feign.RequestInterceptor;
import feign.Response;
import feign.Util;
import feign.codec.ErrorDecoder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationToken;

import java.io.IOException;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Configuration
public class FeignConfig {

    private static final Pattern MESSAGE = Pattern.compile("\"message\"\\s*:\\s*\"((?:[^\"\\\\]|\\\\.)*)\"");

    @Bean
    public RequestInterceptor bearerTokenForwardingInterceptor() {
        return template -> {
            Authentication auth = SecurityContextHolder.getContext().getAuthentication();
            if (auth instanceof JwtAuthenticationToken jwtAuth) {
                template.header("Authorization", "Bearer " + jwtAuth.getToken().getTokenValue());
            }
        };
    }

    @Bean
    public ErrorDecoder questionServiceErrorDecoder() {
        return (methodKey, response) -> {
            String body = readBody(response);
            return switch (response.status()) {
                case 400 -> new BadRequestException(extractMessage(body, "Invalid request"));
                case 404 -> new ResourceNotFoundException(extractMessage(body, "Resource not found"));
                default -> new ServiceUnavailableException(
                        "Question Service returned an unexpected response (" + response.status() + ")");
            };
        };
    }

    private String readBody(Response response) {
        if (response.body() == null) {
            return "";
        }
        try (Reader reader = response.body().asReader(StandardCharsets.UTF_8)) {
            return Util.toString(reader);
        } catch (IOException e) {
            return "";
        }
    }

    private String extractMessage(String body, String fallback) {
        Matcher matcher = MESSAGE.matcher(body);
        return matcher.find() ? matcher.group(1).replace("\\\"", "\"") : fallback;
    }
}