package com.quizapp.quiz_service.exception;

public record FieldValidationError(String field, String message) {
}