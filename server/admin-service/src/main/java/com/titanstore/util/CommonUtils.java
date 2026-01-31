package com.titanstore.util;

import com.titanstore.constant.Constants;
import com.titanstore.exception.AdminServiceException;

import lombok.experimental.UtilityClass;

import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.web.multipart.MultipartFile;

@UtilityClass
public final class CommonUtils {

    public static final void isValidFile(MultipartFile softwareFile){
        CommonUtils.checkFIleExtension(softwareFile.getOriginalFilename());
        CommonUtils.checkFileSize(softwareFile.getSize());
    }

    public static final void checkFileSize(long fileSize){
        if(fileSize > Constants.MAX_FILE_SIZE){
            throw new AdminServiceException(HttpStatus.CONTENT_TOO_LARGE,
                                            Constants.FILE_SIZE_EXCEEDS_LIMIT_MESSAGE,
                                            Map.<String,Object>of("maxFileSize", Constants.MAX_FILE_SIZE,"currentFileSize", fileSize));
        }
    }

    public static final void checkFIleExtension(String fileName){
        boolean isValidExtension = Constants.ALLOWED_FILE_EXTENSIONS.stream().anyMatch(extension -> fileName.endsWith(extension));
        if(!isValidExtension){
            throw new AdminServiceException(HttpStatus.UNSUPPORTED_MEDIA_TYPE,
                                            Constants.UNSUPPORTED_FILE_TYPE_MESSAGE + String.join(", ", Constants.ALLOWED_FILE_EXTENSIONS),
                                            Map.<String,Object>of("allowedFileExtensions", Constants.ALLOWED_FILE_EXTENSIONS, "fileName", fileName));
        }
    }
}
