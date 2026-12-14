package com.studyroom.mapper;

import com.studyroom.dto.AdminOperationView;
import com.studyroom.model.OperationLog;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface OperationLogMapper extends BaseMapper<OperationLog> {
    List<AdminOperationView> selectAdminPage(@Param("module") String module,
            @Param("action") Integer action, @Param("targetId") Long targetId,
            @Param("offset") long offset, @Param("size") int size);

    long countAdminPage(@Param("module") String module, @Param("action") Integer action,
            @Param("targetId") Long targetId);
}
