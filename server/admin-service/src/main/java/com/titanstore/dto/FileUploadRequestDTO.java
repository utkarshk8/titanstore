package com.titanstore.dto;

import jakarta.validation.constraints.NotEmpty;
import org.springframework.web.multipart.MultipartFile;

public record FileUploadRequestDTO(@NotEmpty(message = "A Software File is Required") MultipartFile softwareFile,
                                   @NotEmpty(message = "A Software Name is Required") String softwareName,
                                   @NotEmpty(message="A Software version is Required") String softwareVersion,
                                   String releaseNotes,
                                   @NotEmpty(message = "Platform type is required") Platform forPlatform,
                                   @NotEmpty(message = "Product Name is required") ProductName productName) {
}