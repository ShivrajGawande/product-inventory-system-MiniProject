package com.shivraj.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.shivraj.entity.Product;
import com.shivraj.service.ProductService;
import com.shivraj.vo.ProductVo;

@Controller
public class ProductController {
    
    @Autowired
    private ProductService service;
    
    @GetMapping("/")
    public String showHome(Map<String,Object> map) {
        return "home";
    }
    
    @GetMapping("/view")
    public String showAllProduct(Map<String,Object> map) {
        List<ProductVo> prodList = service.getAllProducts();
        map.put("prodList", prodList);
        return "view_products";
    }
    
    @GetMapping("/add")
    public String showAddProductForm(@ModelAttribute("productVo") ProductVo productVo) {
        return "add_products";
    }
    
    @PostMapping("/add")
    public String addProduct(@ModelAttribute("productVo") ProductVo productVo,
                             RedirectAttributes redirectAttributes) {
        String resultMsg = service.addProduct(productVo);
        redirectAttributes.addFlashAttribute("resultMsg", resultMsg);
        return "redirect:/view";
    }
    
    @GetMapping("/edit")
    public String showEditProductForm(@RequestParam("id") Long id,
                                      @ModelAttribute("productVo") ProductVo productVo) {
        Product prod = service.getById(id);
        BeanUtils.copyProperties(prod, productVo);
        return "edit_products";
    }
    
    @PostMapping("/edit")
    public String editProduct(@ModelAttribute("productVo") ProductVo productVo,
                              RedirectAttributes redirectAttributes) {
        // Fetch the managed entity from DB
        Product product = service.getById(productVo.getId());

        // Copy all properties from VO to entity except 'id' (profit is handled in service)
        BeanUtils.copyProperties(productVo, product, "id");

        // Update product via service (profit calculation inside service)
        String resultMsg = service.updateProduct(product);
        redirectAttributes.addFlashAttribute("resultMsg", resultMsg);
        return "redirect:/view";
    }
    
    @GetMapping("/delete")
    public String deleteProduct(RedirectAttributes redirectAttributes,
                                @RequestParam("id") Long id) {
        String resultMsg = service.deleteProduct(id);
        redirectAttributes.addFlashAttribute("resultMsg", resultMsg);
        return "redirect:/view";
    }
}
