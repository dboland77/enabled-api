import dotenv from 'dotenv';
import prisma from '@prisma/client';

dotenv.config();

// In Prisma 7, you just use the default export
export default prisma;
