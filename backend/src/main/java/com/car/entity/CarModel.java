package com.car.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 车型实体类
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Data
@TableName("car_model")
public class CarModel {

    /**
     * 车型ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 车型名称
     */
    private String modelName;

    /**
     * 车型英文名称
     */
    private String modelNameEn;

    /**
     * 车系ID
     */
    private Long seriesId;

    /**
     * 基础价格
     */
    private BigDecimal basePrice;

    /**
     * 年份
     */
    private Integer year;

    /**
     * 车身类型（SEDAN, SUV, MPV, COUPE, HATCHBACK, SPORTS）
     */
    private String bodyType;

    /**
     * 座位数
     */
    private Integer seatCount;

    /**
     * 能源类型（GASOLINE, ELECTRIC, HYBRID, PLUGIN_HYBRID, DIESEL）
     */
    private String energyType;

    /**
     * 是否热销（0:否, 1:是）
     */
    private Integer isHot;

    /**
     * 是否新车（0:否, 1:是）
     */
    private Integer isNew;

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
