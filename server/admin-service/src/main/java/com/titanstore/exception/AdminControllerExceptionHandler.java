package com.titanstore.exception;

import org.springframework.http.ProblemDetail;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice
public class AdminControllerExceptionHandler {
    public ResponseEntity<ProblemDetail> handleAdminServiceException(AdminServiceException ex) {
        ProblemDetail problemDetails = ProblemDetail.forStatusAndDetail(ex.getHttpStatus(), ex.getExceptionMessage());
        problemDetails.setTitle("Admin Service Exception");
        ex.getAdditionalInfoMap().forEach(problemDetails::setProperty);
        return new ResponseEntity<>(problemDetails, ex.getHttpStatus());
    }
}
