import { Injectable, NotFoundException, BadRequestException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Order } from './order.entity';
import { CreateOrderDto } from './order.dto';
import { ItemsService } from '../items/items.service';

@Injectable()
export class OrdersService {
  constructor(
    @InjectRepository(Order)
    private ordersRepository: Repository<Order>,
    private itemsService: ItemsService,
  ) {}

  async create(createOrderDto: CreateOrderDto): Promise<Order> {
    const item = await this.itemsService.findOne(createOrderDto.itemId);
    
    if (item.stock < createOrderDto.quantity) {
      throw new BadRequestException(`Not enough stock. Available: ${item.stock}`);
    }

    // Reducir el stock
    await this.itemsService.update(item.id, {
      stock: item.stock - createOrderDto.quantity
    });

    const order = this.ordersRepository.create(createOrderDto);
    return this.ordersRepository.save(order);
  }

  async findAll(): Promise<Order[]> {
    return this.ordersRepository.find({
      relations: ['item'],
      order: { createdAt: 'DESC' }
    });
  }

  async findOne(id: number): Promise<Order> {
    const order = await this.ordersRepository.findOne({ 
      where: { id },
      relations: ['item']
    });
    if (!order) {
      throw new NotFoundException(`Order with ID ${id} not found`);
    }
    return order;
  }
}
