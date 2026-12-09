package com.studyroom.controller;

import com.studyroom.common.ApiResponse;
import com.studyroom.common.AuditAction;
import com.studyroom.common.PageResult;
import com.studyroom.dto.AdminOperationView;
import com.studyroom.dto.AdminUserView;
import com.studyroom.service.AdminService;
import com.studyroom.service.AdminService.Overview;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Validated
@RestController
@RequestMapping("/api/admin")
public class AdminController {
    private final AdminService adminService;

    public AdminController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/overview")
    public ApiResponse<Overview> overview() {
        return ApiResponse.success(adminService.overview());
    }

    @GetMapping("/operation-logs")
    public ApiResponse<PageResult<AdminOperationView>> operationLogs(
            @RequestParam(required = false) @Size(max = 30) String module,
            @RequestParam(required = false) @Min(1) @Max(4) Integer action,
            @RequestParam(required = false) @Positive Long targetId,
            @RequestParam(defaultValue = "1") @Min(1) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(100) int size) {
        return ApiResponse.success(adminService.operations(module, action, targetId, page, size));
    }

    @GetMapping("/users")
    public ApiResponse<PageResult<AdminUserView>> users(
            @RequestParam(defaultValue = "") @Size(max = 32) String keyword,
            @RequestParam(required = false) @Min(0) @Max(1) Integer status,
            @RequestParam(defaultValue = "1") @Min(1) int page,
            @RequestParam(defaultValue = "20") @Min(1) @Max(100) int size) {
        return ApiResponse.success(adminService.users(keyword.trim(), status, page, size));
    }

    @PatchMapping("/users/{id}/status")
    @AuditAction(module = "user", action = 2)
    public ApiResponse<Void> updateUserStatus(@PathVariable @Positive long id,
            @RequestBody @Valid UserStatus request) {
        adminService.updateStatus(id, request.status());
        return ApiResponse.success(null);
    }

    public record UserStatus(@NotNull @Min(0) @Max(1) Integer status) {
    }
}
