package iuh.fit.tongquockhanh_tuan4.model;

import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {

    private Map<String, CartItem> items = new LinkedHashMap<>();

    public void add(Product p, int qty) {
        CartItem item = items.get(p.getId());
        if (item == null) {
            items.put(p.getId(), new CartItem(p, qty));
        } else {
            item.setQuantity(item.getQuantity() + qty);
        }
    }

    public void remove(String productId) {
        items.remove(productId);
    }

    public void update(String productId, int qty) {
        CartItem item = items.get(productId);
        if (item != null) {
            item.setQuantity(qty);
            if (qty <= 0) items.remove(productId);
        }
    }

    public int getTotalPrice() {
        int total = 0;
        for (CartItem ci : items.values()) total += ci.getProduct().getPrice() * ci.getQuantity();
        return total;
    }
    public Map<String, CartItem> getItems() {
        return items;
    }
}
