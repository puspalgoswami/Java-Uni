package com.example.cart;

import java.util.ArrayList;
import java.util.List;

import jakarta.ejb.LocalBean;
import jakarta.ejb.Stateful;

@Stateful
@LocalBean
public class ShoppingCartBean {

    private final List<String> items = new ArrayList<>();

    public void addItem(String item) {
        if (item != null && !item.isBlank()) {
            items.add(item);
        }
    }

    public List<String> getItems() {
        return new ArrayList<>(items);
    }

    public void clearCart() {
        items.clear();
    }
}
