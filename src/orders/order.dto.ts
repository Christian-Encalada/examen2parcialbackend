import { IsString, IsNumber, Min } from 'class-validator';

export class CreateOrderDto {
  @IsNumber()
  itemId: number;

  @IsNumber()
  @Min(1)
  quantity: number;

  @IsString()
  customerName: string;

  @IsString()
  customerAddress: string;

  @IsString()
  customerPhone: string;
}
