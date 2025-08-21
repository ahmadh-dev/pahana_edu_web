/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.util;

/**
 *
 * @author hamoo
 */
import src.model.Customer;
import src.model.Item;

public class ValidationService {
    public boolean isValidCustomer(Customer customer) {
        System.out.println("validate customerrrr");
        return customer != null &&
               customer.getAccountNumber() != null && !customer.getAccountNumber().isEmpty() &&
               customer.getName() != null && customer.getName().matches("[A-Za-z .]{3,50}") &&
               customer.getTelephone() != null && customer.getTelephone().matches("\\d{10}");
    }
    
    public boolean isValidItem(Item item) {
        return item != null &&
               item.getSku() != null && !item.getSku().isEmpty() &&
               item.getName() != null && !item.getName().isEmpty() &&
               item.getPrice() > 0;
    }
    
    public boolean isValidUserCredentials(String username, String password) {
        return username != null && username.length() >= 5 &&
               password != null && password.length() >= 8;
    }
}
