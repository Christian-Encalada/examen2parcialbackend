import { Item } from '../items/item.entity';
export declare class Order {
    id: number;
    item: Item;
    itemId: number;
    quantity: number;
    customerName: string;
    customerAddress: string;
    customerPhone: string;
    createdAt: Date;
}
