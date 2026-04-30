package com.car.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 车系实体类
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Data
@TableName("car_series")
public class CarSeries {

    /**
     * 车系ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 车系名称
     */
    private String seriesName;

    /**
     * 车系英文名称
     */
    private String seriesNameEn;

    /**
     * 车系描述
     */
    private String description;

    /**
     * 车系英文描述
     */
    private String descriptionEn;

    /**
     * 封面图片URL
     */
    private String coverImage;

    /**
     * 排序序号
     */
    private Integer sortOrder;

    /**
     * 状态（0:下架, 1:上架）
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
