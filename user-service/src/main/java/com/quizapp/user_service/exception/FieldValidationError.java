package com.quizapp.user_service.exception;

public record FieldValidationError(String field, String message) {
}