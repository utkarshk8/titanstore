package com.titanstore.exception;

import java.util.Map;
import org.springframework.http.HttpStatus;
import lombok.Getter;

@Getter
public class AdminServiceException extends RuntimeException {
    public final HttpStatus httpStatus;
    public final String exceptionMessage;
    public final Map<String, Object> additionalInfoMap;
    
    public AdminServiceException(HttpStatus httpStatus, String exceptionMessage, Map<String, Object> additionalInfoMap) {
        super(exceptionMessage);
        this.httpStatus = httpStatus;
        this.exceptionMessage = exceptionMessage;
        this.additionalInfoMap = additionalInfoMap;
    }
}