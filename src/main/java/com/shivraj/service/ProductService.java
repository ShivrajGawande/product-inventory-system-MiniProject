package com.shivraj.service;

import java.util.List;

import com.shivraj.entity.Product;
import com.shivraj.vo.ProductVo;

public interface ProductService {
	
	public List<ProductVo> getAllProducts();
	public String addProduct(ProductVo productVo);
	public Product getById(Long id);
	public String updateProduct(Product product);
	public String deleteProduct(Long id);

}
