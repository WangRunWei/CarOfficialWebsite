package com.car.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.car.entity.CarModel;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * 车型Mapper接口
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@Mapper
public interface CarModelMapper extends BaseMapper<CarModel> {

    /**
     * 分页查询车型列表（支持筛选）
     */
    IPage<CarModel> selectCarModelPage(Page<?> page, @Param("seriesId") Long seriesId,
                                       @Param("bodyType") String bodyType,
                                       @Param("energyType") String energyType,
                                       @Param("isHot") Integer isHot,
                                       @Param("isNew") Integer isNew);
}
