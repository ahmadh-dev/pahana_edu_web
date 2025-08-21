/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package src.service;

/**
 *
 * @author hamoo
 */
import src.dao.CustomerDAO;
import src.model.Customer;
import src.util.ValidationService;
import java.util.List;

public class CustomerService {
    private CustomerDAO customerDAO = new CustomerDAO();
    private ValidationService validationService = new ValidationService();
    
    public boolean addCustomer(Customer customer) {
        if(!validationService.isValidCustomer(customer)) {
            System.out.println("Customer is not valid");
            return false;
        }
        return customerDAO.insertCustomer(customer);
    }
    
    public boolean updateCustomer(Customer customer) {
        if(!validationService.isValidCustomer(customer)) {
            return false;
        }
        return customerDAO.updateCustomer(customer);
    }
    
    public Customer getCustomer(String accountNumber) {
        return customerDAO.getCustomerByAccount(accountNumber);
    }
    
    public List<Customer> getAllCustomers() {
        return customerDAO.getAllCustomers();
    }
}
