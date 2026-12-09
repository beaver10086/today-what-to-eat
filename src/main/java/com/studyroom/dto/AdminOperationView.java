package com.studyroom.dto;

import java.time.LocalDateTime;

public record AdminOperationView(long id, long operatorId, String operatorName, String module,
        int action, long targetId, LocalDateTime createTime) {
}
