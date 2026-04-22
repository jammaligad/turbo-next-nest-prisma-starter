import { Injectable } from '@nestjs/common';
import { db } from '@repo/db';

@Injectable()
export class AppService {
  async getHealth() {
    let dbStatus = 'up';
    try {
      await db.$queryRaw`SELECT 1`;
    } catch {
      dbStatus = 'down';
    }

    return {
      ok: true,
      service: 'api',
      db: dbStatus,
      timestamp: new Date().toISOString(),
    };
  }
}
