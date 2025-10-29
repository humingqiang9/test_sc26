// Order Processing Service Definition
namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
  PENDING = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  SHIPPED = 4,
  DELIVERED = 5,
  CANCELLED = 6
}

// Structure for an order item
struct OrderItem {
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Structure for an order
struct Order {
  1: i64 order_id,
  2: string customer_id,
  3: list<OrderItem> items,
  4: double total_amount,
  5: OrderStatus status,
  6: i64 created_timestamp,
  7: string shipping_address
}

// Exception for order-related errors
exception OrderException {
  1: string message,
  2: i32 error_code
}

// Main service definition
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Get order by ID
  Order getOrder(1: i64 order_id) throws (1: OrderException ex),
  
  // Update order status
  void updateOrderStatus(1: i64 order_id, 2: OrderStatus status) throws (1: OrderException ex),
  
  // Cancel an order
  void cancelOrder(1: i64 order_id) throws (1: OrderException ex),
  
  // Get all orders for a customer
  list<Order> getCustomerOrders(1: string customer_id) throws (1: OrderException ex),
  
  // Process payment for an order
  bool processPayment(1: i64 order_id) throws (1: OrderException ex)
}