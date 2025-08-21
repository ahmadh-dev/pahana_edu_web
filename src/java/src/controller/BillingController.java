package src.controller;

import src.model.Bill;
import src.model.BillItem;
import src.service.BillingService;
import src.service.CustomerService;
import src.service.ItemService;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/bills")
public class BillingController extends HttpServlet {

    private final BillingService billingService = new BillingService();
    private final CustomerService customerService = new CustomerService();
    private final ItemService itemService = new ItemService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            request.setAttribute("customers", customerService.getAllCustomers());
            request.setAttribute("items", itemService.getAllItems());
            request.getRequestDispatcher("views/billing/create.jsp").forward(request, response);
        }
        else if ("view".equals(action)) {
            int billId = Integer.parseInt(request.getParameter("id"));
            Bill bill = billingService.getBill(billId);
            List<BillItem> billItems = billingService.getBillItems(billId);

            if (bill != null) {
                request.setAttribute("bill", bill);
                request.setAttribute("billItems", billItems);
                request.getRequestDispatcher("views/billing/view.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Bill not found");
                response.sendRedirect(request.getContextPath() + "/bills");
            }
        }
        else {
            List<Bill> bills = billingService.getAllBills();
            request.setAttribute("bills", bills);
            request.getRequestDispatcher("views/billing/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String customerId = request.getParameter("customerId");
        double discount = Double.parseDouble(request.getParameter("discount"));
        double taxRate = Double.parseDouble(request.getParameter("taxRate"));

        List<BillItem> items = new ArrayList<>();
        String[] itemIds = request.getParameterValues("itemId");
        String[] quantities = request.getParameterValues("quantity");

        if (itemIds != null && quantities != null && itemIds.length == quantities.length) {
            for (int i = 0; i < itemIds.length; i++) {
                int itemId = Integer.parseInt(itemIds[i]);
                int quantity = Integer.parseInt(quantities[i]);
                if (quantity > 0) {
                    items.add(new BillItem(0, itemId, quantity, 0, 0));
                }
            }
        }

        if (items.isEmpty()) {
            request.setAttribute("error", "Please add at least one item to the bill");
            request.setAttribute("customers", customerService.getAllCustomers());
            request.setAttribute("items", itemService.getAllItems());
            request.getRequestDispatcher("views/billing/create.jsp").forward(request, response);
            return;
        }

        Bill bill = billingService.createBill(customerId, items, discount, taxRate);

        if (bill != null) {
            response.sendRedirect(request.getContextPath() + "/bills?action=view&id=" + bill.getId() + "&success=Bill created successfully");
        } else {
            request.setAttribute("error", "Failed to create bill. Please try again.");
            request.setAttribute("customers", customerService.getAllCustomers());
            request.setAttribute("items", itemService.getAllItems());
            request.getRequestDispatcher("views/billing/create.jsp").forward(request, response);
        }
    }
}