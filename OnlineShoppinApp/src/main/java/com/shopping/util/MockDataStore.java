package com.shopping.util;

import com.shopping.model.Product;
import com.shopping.model.User;
import com.shopping.model.CartItem;
import com.shopping.model.Order;
import com.shopping.model.OrderItem;

import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;

public class MockDataStore {

    private static final Map<Integer, Product> products = new ConcurrentHashMap<>();
    private static final Map<Integer, User> users = new ConcurrentHashMap<>();
    private static final Map<Integer, List<CartItem>> userCarts = new ConcurrentHashMap<>();
    private static final Map<Integer, Order> orders = new ConcurrentHashMap<>();

    private static final AtomicInteger productIdSeq = new AtomicInteger(100);
    private static final AtomicInteger userIdSeq = new AtomicInteger(10);
    private static final AtomicInteger cartItemIdSeq = new AtomicInteger(1000);
    private static final AtomicInteger orderIdSeq = new AtomicInteger(500);

    static {
        initData();
    }

    private static void initData() {
        // Default users
        User admin = new User(1, "Admin Flipkart", "admin@flipkart.com", "admin123", "9876543210", "Flipkart HQ, Bellandur, Bangalore", "ADMIN");
        admin.setCity("Bangalore");
        admin.setPincode("560103");
        users.put(1, admin);

        User demo = new User(2, "Rahul Sharma", "rahul@gmail.com", "user123", "9898989898", "Flat 402, Green Glen Layout, Outer Ring Road", "USER");
        demo.setCity("Bangalore");
        demo.setPincode("560103");
        users.put(2, demo);

        // Flipkart Seed Products
        addProduct(new Product(1, "Apple iPhone 15 (Blue, 128 GB)",
                "128 GB ROM | 15.49 cm (6.1 inch) Super Retina XDR Display | 48MP + 12MP Dual Camera | Dynamic Island, A16 Bionic Chip | All-day battery life.",
                "Mobiles", "Apple", 69999.00, 79900.00, 12, 4.6, 28450, 45,
                "https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(2, "Samsung Galaxy S24 5G (Onyx Black, 256 GB)",
                "8 GB RAM | 256 GB ROM | Dynamic AMOLED 2X Display | 50MP AI Triple Camera | Snapdragon 8 Gen 3 Processor | 4000 mAh Battery.",
                "Mobiles", "Samsung", 74999.00, 89999.00, 16, 4.5, 14200, 30,
                "https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(3, "OnePlus 12R (Iron Gray, 256 GB)",
                "16 GB RAM | 256 GB ROM | 6.78 inch AMOLED 120Hz ProXDR | 50MP Sony IMX890 Camera | 100W SUPERVOOC Fast Charge.",
                "Mobiles", "OnePlus", 42999.00, 45999.00, 6, 4.5, 9820, 50,
                "https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(4, "Apple MacBook Air M2 - (8 GB/256 GB SSD/macOS)",
                "13.6 inch Liquid Retina Display | Apple M2 Chip with 8-Core CPU & 8-Core GPU | 18 Hours Battery Life | Space Grey, 1.24 kg.",
                "Electronics", "Apple", 89990.00, 114900.00, 21, 4.8, 18900, 25,
                "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(5, "Sony WH-1000XM5 Wireless Noise Cancelling Headphones",
                "Industry Leading Noise Cancellation | 30 Hrs Battery | Multipoint Connection | Touch Control | Integrated Processor V1.",
                "Electronics", "Sony", 26990.00, 34990.00, 22, 4.7, 8540, 40,
                "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(6, "boAt Airdopes 141 Bluetooth True Wireless Earbuds",
                "42H Playtime, Beast Mode for Gaming (80ms Latency), ENx Tech for Clear Calls, ASAP Fast Charge (5 Mins = 75 Mins), IPX4.",
                "Electronics", "boAt", 1299.00, 4490.00, 71, 4.1, 142500, 150,
                "https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(7, "HP Pavilion Gaming 15.6\" FHD 144Hz Laptop",
                "AMD Ryzen 5 5600H | 16GB DDR4 RAM | 512GB NVMe SSD | NVIDIA GeForce GTX 1650 4GB | Windows 11 Home.",
                "Electronics", "HP", 52990.00, 68900.00, 23, 4.4, 6210, 20,
                "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=600&auto=format&fit=crop&q=80", true, false));

        addProduct(new Product(8, "LG 55\" (139 cm) 4K Ultra HD Smart OLED TV",
                "4K Ultra HD 120Hz | Dolby Vision IQ & Dolby Atmos | Alpha 9 Gen6 AI 4K Processor | Magic Remote | WebOS 23.",
                "TVs & Appliances", "LG", 104990.00, 179990.00, 41, 4.8, 3420, 15,
                "https://images.unsplash.com/photo-1593359677879-a4bb92f829d1?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(9, "Samsung 253 L 3 Star Double Door Refrigerator",
                "Digital Inverter Compressor | MoistFresh Zone | Toughened Glass Shelves | Stabilizer Free Operation | Elegant Inox.",
                "TVs & Appliances", "Samsung", 24490.00, 31990.00, 23, 4.4, 11200, 18,
                "https://images.unsplash.com/photo-1571175443880-49e1d25b2bc5?w=600&auto=format&fit=crop&q=80", true, false));

        addProduct(new Product(10, "Levi's Men's 511 Slim Fit Stretch Jeans",
                "Classic Mid Rise Zip Fly Slim Fit Stretch Denim | 98% Cotton 2% Elastane | Premium Dark Indigo Fade | Machine Washable.",
                "Fashion", "Levi's", 1999.00, 3999.00, 50, 4.3, 21500, 80,
                "https://images.unsplash.com/photo-1542272604-780c96856592?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(11, "Allen Solly Men Regular Fit Spread Collar Formal Shirt",
                "100% Breathable Combed Cotton | Wrinkle Resistant Finish | Soft Pearlized Buttons | Crisp Professional Skyline Blue.",
                "Fashion", "Allen Solly", 1199.00, 2299.00, 47, 4.2, 14200, 100,
                "https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(12, "Puma Smash V2 Sneakers For Men (White & Navy)",
                "Durable Suede Leather Upper | Cushioned SoftFoam+ Sockliner | Rubber Outsole For High Traction | Classic Streetwear Icon.",
                "Fashion", "Puma", 2499.00, 4999.00, 50, 4.4, 38900, 65,
                "https://images.unsplash.com/photo-1549298916-b41d501d3772?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(13, "Fastrack Limitless FS1 Pro Smartwatch with 1.96\" AMOLED",
                "Always On Display | SingleSync BT Calling | NitroFast 10 Min Charge | 110+ Sports Modes | 200+ Watch Faces.",
                "Fashion", "Fastrack", 2799.00, 7995.00, 64, 4.2, 45100, 90,
                "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(14, "Philips Air Fryer HD9200/90 Rapid Air Technology",
                "Uses Up To 90% Less Fat | 4.1L Capacity | 1400W Fast Cooking | Dishwasher Safe QuickClean Basket.",
                "Home & Kitchen", "Philips", 5999.00, 9995.00, 40, 4.5, 16800, 35,
                "https://images.unsplash.com/photo-1585515320310-259814833e62?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(15, "Pigeon by Stovekraft 1.5 L Stainless Steel Electric Kettle",
                "1500 Watt Fast Boiling | Automatic Shut Off | Boil Dry Protection | 360-Degree Swivel Base | Cool Touch Handle.",
                "Home & Kitchen", "Pigeon", 699.00, 1295.00, 46, 4.2, 89500, 120,
                "https://images.unsplash.com/photo-1574269909862-7e1d70bb8078?w=600&auto=format&fit=crop&q=80", true, true));

        addProduct(new Product(16, "Philips All-in-One Trimmer Series 3000",
                "Self-Sharpening Stainless Steel Blades | 60 Mins Cordless Runtime | 9 Tools for Face & Hair | Rinseable Attachments.",
                "Beauty & Personal", "Philips", 1499.00, 2195.00, 31, 4.3, 42100, 75,
                "https://images.unsplash.com/photo-1621607512214-68297480165e?w=600&auto=format&fit=crop&q=80", true, true));
    }

    public static List<Product> getAllProducts() {
        return new ArrayList<>(products.values());
    }

    public static Product getProductById(int id) {
        return products.get(id);
    }

    public static void addProduct(Product p) {
        if (p.getId() <= 0) {
            p.setId(productIdSeq.incrementAndGet());
        }
        products.put(p.getId(), p);
    }

    public static void updateProduct(Product p) {
        products.put(p.getId(), p);
    }

    public static void deleteProduct(int id) {
        products.remove(id);
    }

    public static List<Product> getProductsByCategory(String cat) {
        if (cat == null || cat.trim().isEmpty() || "All".equalsIgnoreCase(cat)) {
            return getAllProducts();
        }
        return products.values().stream()
                .filter(p -> p.getCategory().equalsIgnoreCase(cat.trim()))
                .collect(Collectors.toList());
    }

    public static List<Product> searchProducts(String keyword, String category) {
        return products.values().stream()
                .filter(p -> {
                    boolean matchCat = (category == null || category.isBlank() || "All".equalsIgnoreCase(category)
                            || p.getCategory().equalsIgnoreCase(category));
                    if (!matchCat) return false;
                    if (keyword == null || keyword.isBlank()) return true;
                    String k = keyword.toLowerCase();
                    return p.getName().toLowerCase().contains(k)
                            || p.getDescription().toLowerCase().contains(k)
                            || (p.getBrand() != null && p.getBrand().toLowerCase().contains(k));
                })
                .collect(Collectors.toList());
    }

    // Users
    public static User getUserByEmail(String email) {
        if (email == null) return null;
        for (User u : users.values()) {
            if (u.getEmail().equalsIgnoreCase(email.trim())) return u;
        }
        return null;
    }

    public static User getUserById(int id) {
        return users.get(id);
    }

    public static boolean registerUser(User u) {
        if (getUserByEmail(u.getEmail()) != null) return false;
        int newId = userIdSeq.incrementAndGet();
        u.setId(newId);
        users.put(newId, u);
        return true;
    }

    public static void updateUser(User u) {
        users.put(u.getId(), u);
    }

    // Cart
    public static List<CartItem> getCart(int userId) {
        return userCarts.computeIfAbsent(userId, k -> new ArrayList<>());
    }

    public static void addToCart(int userId, int productId, int qty) {
        List<CartItem> cart = getCart(userId);
        for (CartItem item : cart) {
            if (item.getProductId() == productId) {
                item.setQuantity(item.getQuantity() + qty);
                return;
            }
        }
        Product p = getProductById(productId);
        if (p != null) {
            CartItem item = new CartItem(cartItemIdSeq.incrementAndGet(), userId, productId, p, qty);
            cart.add(item);
        }
    }

    public static void updateCartQuantity(int userId, int productId, int qty) {
        List<CartItem> cart = getCart(userId);
        if (qty <= 0) {
            cart.removeIf(i -> i.getProductId() == productId);
        } else {
            for (CartItem item : cart) {
                if (item.getProductId() == productId) {
                    item.setQuantity(qty);
                    break;
                }
            }
        }
    }

    public static void removeFromCart(int userId, int productId) {
        List<CartItem> cart = getCart(userId);
        cart.removeIf(i -> i.getProductId() == productId);
    }

    public static void clearCart(int userId) {
        userCarts.remove(userId);
    }

    // Orders
    public static Order createOrder(int userId, String address, String paymentMethod) {
        List<CartItem> cart = getCart(userId);
        if (cart.isEmpty()) return null;

        Order order = new Order();
        int oId = orderIdSeq.incrementAndGet();
        order.setId(oId);
        order.setOrderNumber("OD" + System.currentTimeMillis() + "" + (oId % 100));
        order.setUserId(userId);
        order.setShippingAddress(address);
        order.setPaymentMethod(paymentMethod);
        order.setStatus("PLACED");

        double total = 0;
        double discount = 0;
        List<OrderItem> items = new ArrayList<>();
        for (CartItem ci : cart) {
            Product p = ci.getProduct();
            if (p != null) {
                OrderItem oi = new OrderItem();
                oi.setOrderId(oId);
                oi.setProductId(p.getId());
                oi.setProductName(p.getName());
                oi.setProductImage(p.getImageUrl());
                oi.setUnitPrice(p.getPrice());
                oi.setQuantity(ci.getQuantity());
                items.add(oi);

                total += ci.getSubtotal();
                discount += ci.getSavings();
            }
        }
        order.setTotalAmount(total);
        order.setDiscountAmount(discount);
        order.setDeliveryCharge(0.0);
        order.setItems(items);

        orders.put(oId, order);
        clearCart(userId);
        return order;
    }

    public static List<Order> getOrdersByUserId(int userId) {
        return orders.values().stream()
                .filter(o -> o.getUserId() == userId)
                .sorted((a, b) -> Integer.compare(b.getId(), a.getId()))
                .collect(Collectors.toList());
    }

    public static Order getOrderById(int id) {
        return orders.get(id);
    }

    public static List<Order> getAllOrders() {
        return orders.values().stream()
                .sorted((a, b) -> Integer.compare(b.getId(), a.getId()))
                .collect(Collectors.toList());
    }

    public static void updateOrderStatus(int id, String status) {
        Order o = orders.get(id);
        if (o != null) {
            o.setStatus(status);
        }
    }
}
