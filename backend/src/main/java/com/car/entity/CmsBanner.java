package com.car.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 轮播图实体类
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Data
@TableName("cms_banner")
public class CmsBanner {

    /**
     * 轮播图ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 标题
     */
    private String title;

    /**
     * 英文标题
     */
    private String titleEn;

    /**
     * 图片URL
     */
    private String imageUrl;

    /**
     * 链接地址
     */
    private String linkUrl;

    /**
     * 描述
     */
    private String description;

    /**
     * 英文描述
     */
    private String descriptionEn;

    /**
     * 展示位置（HOME, CAR, FACTORY, SERVICE）
     */
    private String position;

    /**
     * 排序序号
     */
    private Integer sortOrder;

    /**
     * 状态（0:禁用, 1:启用）
     */
    private Integer status;

    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
