package com.quizapp.question_service.exception;

public record FieldValidationError(String field, String message) {
}