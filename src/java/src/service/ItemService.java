package src.service;

import src.dao.ItemDAO;
import src.model.Item;
import src.util.ValidationService;
import java.util.List;

public class ItemService {
    private final ItemDAO itemDAO = new ItemDAO();
    private final ValidationService validationService = new ValidationService();

    public boolean addItem(Item item) {
        if (validationService.isValidItem(item)) {
            return itemDAO.insertItem(item);
        }
        return false;
    }

    public boolean updateItem(Item item) {
        if (validationService.isValidItem(item)) {
            return itemDAO.updateItem(item);
        }
        return false;
    }

    public boolean deleteItem(int id) {
        return itemDAO.deleteItem(id);
    }

    public Item getItem(int id) {
        return itemDAO.getItemById(id);
    }

    public List<Item> getAllItems() {
        return itemDAO.getAllItems();
    }

    public List<Item> searchItems(String query) {
        return itemDAO.searchItems(query);
    }
}