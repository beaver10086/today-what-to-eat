package com.studyroom.service;

import com.studyroom.common.BizException;
import com.studyroom.common.PageResult;
import com.studyroom.dto.AdminOperationView;
import com.studyroom.dto.AdminUserView;
import com.studyroom.mapper.AppUserMapper;
import com.studyroom.mapper.OperationLogMapper;
import com.studyroom.model.AppUser;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AdminService {
    private final AppUserMapper users;
    private final JdbcTemplate jdbc;
    private final OperationLogMapper operations;

    public AdminService(AppUserMapper users, JdbcTemplate jdbc, OperationLogMapper operations) {
        this.users = users;
        this.jdbc = jdbc;
        this.operations = operations;
    }

    @Transactional(readOnly = true)
    public PageResult<AdminUserView> users(String keyword, Integer status, int page, int size) {
        long offset = (page - 1L) * size;
        return new PageResult<>(users.selectAdminPage(keyword, status, offset, size),
                users.countAdminPage(keyword, status), page, size);
    }

    @Transactional
    public void updateStatus(long id, int status) {
        AppUser user = users.selectById(id);
        if (user == null) {
            throw new BizException(404, "用户不存在");
        }
        if (user.getRole() != 1 || users.updateMemberStatus(id, status) == 0) {
            throw new BizException(409, "仅可修改普通用户状态");
        }
    }

    @Transactional(readOnly = true)
    public PageResult<AdminOperationView> operations(String module, Integer action, Long targetId,
            int page, int size) {
        long offset = (page - 1L) * size;
        return new PageResult<>(operations.selectAdminPage(module, action, targetId, offset, size),
                operations.countAdminPage(module, action, targetId), page, size);
    }

    public Overview overview() {
        return jdbc.queryForObject("""
                SELECT
                    (SELECT COUNT(*) FROM app_user WHERE is_deleted = 0) AS users,
                    (SELECT COUNT(*) FROM canteen WHERE is_deleted = 0) AS canteens,
                    (SELECT COUNT(*) FROM shop WHERE is_deleted = 0) AS shops,
                    (SELECT COUNT(*) FROM dish WHERE is_deleted = 0) AS dishes,
                    (SELECT COUNT(*) FROM tag WHERE is_deleted = 0) AS tags,
                    (SELECT COUNT(*) FROM recommendation WHERE is_deleted = 0) AS recommendations
                """, (rs, row) -> new Overview(rs.getLong("users"), rs.getLong("canteens"),
                    rs.getLong("shops"), rs.getLong("dishes"), rs.getLong("tags"),
                    rs.getLong("recommendations")));
    }

    public record Overview(long users, long canteens, long shops, long dishes, long tags,
            long recommendations) {
    }
}
