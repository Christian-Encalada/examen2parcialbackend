import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ItemsModule } from './items/items.module';
import { OrdersModule } from './orders/orders.module';
import { Item } from './items/item.entity';
import { Order } from './orders/order.entity';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    TypeOrmModule.forRoot({
      type: 'postgres',
      host: process.env.DB_HOST || 'localhost',
      port: parseInt(process.env.DB_PORT) || 5432,
      username: process.env.DB_USERNAME || 'postgres',
      password: process.env.DB_PASSWORD || '12345',
      database: process.env.DB_DATABASE || 'postgres',
      entities: [Item, Order],
      synchronize: true, // Solo para desarrollo
      logging: false,
      ssl: false, // Sin SSL para localhost
    }),
    ItemsModule,
    OrdersModule,
  ],
})
export class AppModule {}
