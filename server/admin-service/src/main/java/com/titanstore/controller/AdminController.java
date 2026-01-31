package com.titanstore.controller;

import org.springframework.web.bind.annotation.RestController;
import com.titanstore.constant.Constants;
import com.titanstore.dto.FileUploadRequestDTO;
import com.titanstore.dto.FileUploadResponseDTO;
import com.titanstore.util.CommonUtils;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.UUID;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("api/v1/admin/files")
public class AdminController {
    @GetMapping("/status")
    public String status() {
        return "Admin Service is running.";
    }

    @PostMapping("/upload")
    public ResponseEntity<FileUploadResponseDTO> uploadAndPreProcessFile(@RequestBody FileUploadRequestDTO fileData) {
        //TO DO: Implement Authentication and Logging mechanisms
        CommonUtils.isValidFile(fileData.softwareFile());
        //TO DO: Implement the kafka flow to process the file asynchronously
        UUID uploadId = UUID.nameUUIDFromBytes((
                fileData.softwareName()
            + fileData.softwareVersion()
            + fileData.releaseNotes()
            + fileData.productName()
        ).getBytes(StandardCharsets.UTF_8));

        FileUploadResponseDTO response = new FileUploadResponseDTO(
                uploadId,
                Constants.PENDING_STATUS,
                Instant.now()
        );

        return new ResponseEntity<>(response, HttpStatus.ACCEPTED);
    }
}