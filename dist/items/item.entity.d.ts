import { Order } from '../orders/order.entity';
export declare class Item {
    id: number;
    name: string;
    description: string;
    price: number;
    stock: number;
    orders: Order[];
    createdAt: Date;
}
