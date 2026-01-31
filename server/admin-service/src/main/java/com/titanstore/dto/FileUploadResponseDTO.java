package com.titanstore.dto;

import java.time.Instant;
import java.util.UUID;

public record FileUploadResponseDTO(UUID uploadId, String currentStatus, Instant createdAt) {
}
