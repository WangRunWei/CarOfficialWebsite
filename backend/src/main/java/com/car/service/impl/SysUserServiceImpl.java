package com.car.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.car.config.BusinessException;
import com.car.dto.LoginDto;
import com.car.dto.RegisterDto;
import com.car.entity.SysUser;
import com.car.mapper.SysUserMapper;
import com.car.service.SysUserService;
import com.car.utils.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

/**
 * 用户服务实现类
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Service
@RequiredArgsConstructor
public class SysUserServiceImpl extends ServiceImpl<SysUserMapper, SysUser> implements SysUserService {

    private final JwtUtil jwtUtil;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    @Override
    public void register(RegisterDto registerDto) {
        // 验证两次密码是否一致
        if (!registerDto.getPassword().equals(registerDto.getConfirmPassword())) {
            throw new BusinessException("两次密码输入不一致");
        }

        // 检查用户名是否已存在
        if (findByUsername(registerDto.getUsername()) != null) {
            throw new BusinessException("用户名已存在");
        }

        // 检查邮箱是否已存在
        if (findByEmail(registerDto.getEmail()) != null) {
            throw new BusinessException("邮箱已被注册");
        }

        // 创建新用户
        SysUser user = new SysUser();
        user.setUsername(registerDto.getUsername());
        user.setPassword(passwordEncoder.encode(registerDto.getPassword()));
        user.setEmail(registerDto.getEmail());
        user.setPhone(registerDto.getPhone());
        user.setRole("USER");
        user.setStatus(1);

        save(user);
    }

    @Override
    public String login(LoginDto loginDto) {
        // 查找用户（支持用户名或邮箱登录）
        SysUser user = findByUsername(loginDto.getUsername());
        if (user == null) {
            user = findByEmail(loginDto.getUsername());
        }

        // 验证用户是否存在
        if (user == null) {
            throw new BusinessException("用户不存在");
        }

        // 验证密码
        if (!passwordEncoder.matches(loginDto.getPassword(), user.getPassword())) {
            throw new BusinessException("密码错误");
        }

        // 验证用户状态
        if (user.getStatus() == 0) {
            throw new BusinessException("账号已被禁用");
        }

        // 生成Token
        return jwtUtil.generateToken(user.getId(), user.getUsername(), user.getRole());
    }

    @Override
    public SysUser findByUsername(String username) {
        return getOne(new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getUsername, username));
    }

    @Override
    public SysUser findByEmail(String email) {
        return getOne(new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getEmail, email));
    }
}
