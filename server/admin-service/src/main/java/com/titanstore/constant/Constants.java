package com.titanstore.constant;

import lombok.experimental.UtilityClass;
import org.springframework.http.HttpStatus;
import java.util.List;
import java.util.Arrays;

@UtilityClass
public final class Constants {
    public final List<String> ALLOWED_FILE_EXTENSIONS = Arrays.asList(".exe", ".tar.gz", ".deb", ".rpm", ".zip", ".dmg");
    public final long MAX_FILE_SIZE = 2L * 1024 * 1024 * 1024;
    public static final HttpStatus INTERNAL_SERVER_ERROR = HttpStatus.INTERNAL_SERVER_ERROR;
    public static final String PENDING_STATUS = "Pending";
    public static final String FILE_SIZE_EXCEEDS_LIMIT_MESSAGE = "The uploaded file exceeds the permitted size of 2GB";
    public static final String UNSUPPORTED_FILE_TYPE_MESSAGE = "The file type uploaded is not supported currently. Supported file types are: ";
    public static final String FILE_VALIDATION_SUCCESS_MESSAGE = "The file was validated successfully";
}
