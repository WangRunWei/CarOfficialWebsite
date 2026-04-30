package com.car.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.car.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户Mapper接口
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Mapper
public interface SysUserMapper extends BaseMapper<SysUser> {
}
