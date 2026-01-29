// 订单状态枚举
enum OrderStatus {
  PENDING = 'pending',      // 待支付
  CONFIRMED = 'confirmed',  // 已支付
  SHIPPED = 'shipped',      // 已发货
  DELIVERED = 'delivered',  // 已签收
  CANCELLED = 'cancelled',  // 已取消
  REFUNDED = 'refunded'     // 已退款
}

export { OrderStatus };
