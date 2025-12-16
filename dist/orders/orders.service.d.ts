import { Repository } from 'typeorm';
import { Order } from './order.entity';
import { CreateOrderDto } from './order.dto';
import { ItemsService } from '../items/items.service';
export declare class OrdersService {
    private ordersRepository;
    private itemsService;
    constructor(ordersRepository: Repository<Order>, itemsService: ItemsService);
    create(createOrderDto: CreateOrderDto): Promise<Order>;
    findAll(): Promise<Order[]>;
    findOne(id: number): Promise<Order>;
}
