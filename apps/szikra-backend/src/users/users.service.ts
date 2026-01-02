import { Injectable } from '@nestjs/common';
import { UserRole } from 'generated/prisma/enums';
import { UserModel } from 'generated/prisma/models';
import { PrismaService } from 'src/prisma.service';
import { UpdateUserDto } from './dto/update-user.dto';

@Injectable()
export class UsersService {
  constructor(private prisma: PrismaService) {}

  async findAll(): Promise<UserModel[]> {
    return this.prisma.user.findMany();
  }

  async findOne(id: string) {
    return this.prisma.user.findUnique({ where: { id: id } });
  }

  async findByAuthSchId(authSchId: string) {
    return this.prisma.user.findUnique({ where: { authSchId: authSchId } });
  }

  async update(id: string, data: UpdateUserDto) {
    return this.prisma.user.update({ data, where: { id: id } });
  }

  async promoteUser(id: string, role: UserRole) {
    return this.prisma.user.update({
      data: { role },
      where: { id: id },
    });
  }

  async remove(id: string) {
    return this.prisma.user.delete({ where: { id: id } });
  }
}
