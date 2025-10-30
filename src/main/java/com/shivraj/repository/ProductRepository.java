package com.shivraj.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.shivraj.entity.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {

}
