import { Controller, Get, Param, ParseIntPipe } from '@nestjs/common';

@Controller('users')
export class UserController {
  @Get('hello/:id/:name')
  sayHello(@Param('id', ParseIntPipe) id: number, @Param('name') name: string) {
    return `Hello ${name}`;
  }
}
