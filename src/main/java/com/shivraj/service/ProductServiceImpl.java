package com.shivraj.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shivraj.entity.Product;
import com.shivraj.repository.ProductRepository;
import com.shivraj.vo.ProductVo;

@Service
public class ProductServiceImpl implements ProductService {

	@Autowired
	private ProductRepository repository;
	
	@Override
	public List<ProductVo> getAllProducts() {
		
		List<Product> productEntityList = repository.findAll();
		List<ProductVo>productVoList = new ArrayList<ProductVo>();
		
		productEntityList.forEach(entity -> {
		    ProductVo vo = new ProductVo();
		    BeanUtils.copyProperties(entity, vo);
		    productVoList.add(vo);
		});
		
		return productVoList;
		
	}

	@Override
	public String addProduct(ProductVo productVo) {
	    Product productEntity = new Product();
	    BeanUtils.copyProperties(productVo, productEntity);
	    
	    double profit = (productVo.getSellingPrice() - productVo.getCostPrice()) / productVo.getCostPrice() * 100;
	    profit = Math.round(profit * 100.0) / 100.0;
	    productEntity.setProfit(profit);

	    Product saved = repository.save(productEntity);
	    return "Product Saved Successfully with ID: " + saved.getId();
	}
	
	@Override
	public Product getById(Long id) {
		return repository.findById(id).
				orElseThrow(()->new IllegalArgumentException("Product not found with id: " + id));
	}
	
	@Override
	public String updateProduct(Product product) {
		
		double profit = (product.getSellingPrice() - product.getCostPrice()) / product.getCostPrice() * 100;
	    profit = Math.round(profit * 100.0) / 100.0;
	    product.setProfit(profit);
	
		return "Product details updated with id : "+repository.save(product).getId();
	}
	
	@Override
	public String deleteProduct(Long id) {
		repository.findById(id).
		orElseThrow(()->new IllegalArgumentException("Product not found with id: " + id));
		
		repository.deleteById(id);
		return "Product deleted successfully with id : "+id;
	}


}
