import { Test, TestingModule } from '@nestjs/testing';
import { AppController } from './app.controller';
import { AppService } from './app.service';

describe('AppController', () => {
  let appController: AppController;

  beforeEach(async () => {
    const app: TestingModule = await Test.createTestingModule({
      controllers: [AppController],
      providers: [
        {
          provide: AppService,
          useValue: {
            getHealth: jest.fn().mockResolvedValue({
              ok: true,
              service: 'api',
              db: 'up',
              timestamp: '2026-01-01T00:00:00.000Z',
            }),
          },
        },
      ],
    }).compile();

    appController = app.get<AppController>(AppController);
  });

  describe('health', () => {
    it('should return API health info', async () => {
      await expect(appController.getHealth()).resolves.toEqual({
        ok: true,
        service: 'api',
        db: 'up',
        timestamp: '2026-01-01T00:00:00.000Z',
      });
    });
  });
});
