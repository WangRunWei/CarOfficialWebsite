package com.car.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.car.dto.LoginDto;
import com.car.dto.RegisterDto;
import com.car.entity.SysUser;

/**
 * 用户服务接口
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
public interface SysUserService extends IService<SysUser> {

    /**
     * 用户注册
     */
    void register(RegisterDto registerDto);

    /**
     * 用户登录
     */
    String login(LoginDto loginDto);

    /**
     * 根据用户名查找用户
     */
    SysUser findByUsername(String username);

    /**
     * 根据邮箱查找用户
     */
    SysUser findByEmail(String email);
}
