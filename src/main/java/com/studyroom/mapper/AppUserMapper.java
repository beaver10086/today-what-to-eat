package com.studyroom.mapper;

import com.studyroom.dto.AdminUserView;
import com.studyroom.model.AppUser;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface AppUserMapper extends BaseMapper<AppUser> {
    AppUser selectByUsername(@Param("username") String username);

    List<AdminUserView> selectAdminPage(@Param("keyword") String keyword,
            @Param("status") Integer status, @Param("offset") long offset, @Param("size") int size);

    long countAdminPage(@Param("keyword") String keyword, @Param("status") Integer status);

    int updateMemberStatus(@Param("id") long id, @Param("status") int status);

    int touchLastLogin(@Param("id") Long id);
}
