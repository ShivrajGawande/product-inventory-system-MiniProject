package com.shivraj.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ProductVo {

    private Long id;
    private String name;
    private String supplier;
    private double costPrice;    
    private double sellingPrice;
    private double profit;
    private int quantity;

}
