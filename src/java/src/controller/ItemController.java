package src.controller;

import src.model.Item;
import src.service.ItemService;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/items")
public class ItemController extends HttpServlet {

    private final ItemService itemService = new ItemService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            request.getRequestDispatcher("views/item/add.jsp").forward(request, response);
        }
        else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Item item = itemService.getItem(id);
            if (item != null) {
                request.setAttribute("item", item);
                request.getRequestDispatcher("views/item/edit.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Item not found");
                response.sendRedirect(request.getContextPath() + "/items");
            }
        }
        else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (itemService.deleteItem(id)) {
                response.sendRedirect(request.getContextPath() + "/items?success=Item deleted successfully");
            } else {
                request.setAttribute("error", "Failed to delete item");
                response.sendRedirect(request.getContextPath() + "/items");
            }
        }
        else {
            List<Item> items = itemService.getAllItems();
            request.setAttribute("items", items);
            request.getRequestDispatcher("views/item/list.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        Item item = new Item();
        item.setName(request.getParameter("name"));
        item.setSku(request.getParameter("sku"));
        item.setDescription(request.getParameter("description"));
        item.setPrice(Double.parseDouble(request.getParameter("price")));
        item.setStock(Integer.parseInt(request.getParameter("stock")));
        item.setMinStock(Integer.parseInt(request.getParameter("minStock")));
        item.setCategory(request.getParameter("category"));

        if ("add".equals(action)) {
            if (itemService.addItem(item)) {
                response.sendRedirect("items?success=Item added successfully");
            } else {
                request.setAttribute("error", "Failed to add item");
                request.getRequestDispatcher("views/item/add.jsp").forward(request, response);
            }
        }
        else if ("update".equals(action)) {
            item.setId(Integer.parseInt(request.getParameter("id")));
            if (itemService.updateItem(item)) {
                response.sendRedirect("items?success=Item updated successfully");
            } else {
                request.setAttribute("error", "Failed to update item");
                request.getRequestDispatcher("views/item/edit.jsp").forward(request, response);
            }
        }
        else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            if (itemService.deleteItem(id)) {
                response.sendRedirect("items?success=Item deleted successfully");
            } else {
                request.setAttribute("error", "Failed to delete item");
                request.getRequestDispatcher("views/item/list.jsp").forward(request, response);
            }
        }
    }
}