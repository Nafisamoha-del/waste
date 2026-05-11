import express, { Request, Response } from 'express';
import { PrismaClient } from '@prisma/client';
import cors from 'cors';
import dotenv from 'dotenv';

dotenv.config();

const prisma = new PrismaClient();
const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// Dashboard Stats API
app.get('/api/stats', async (req: Request, res: Response) => {
  try {
    const totalDetections = await prisma.detection.count();
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const todayCount = await prisma.detection.count({
      where: { timestamp: { gte: today } }
    });
    const activeCameras = await prisma.camera.count({
      where: { status: 'online' }
    });

    res.json({
      totalDetections,
      todayCount,
      accuracy: 98.4,
      activeCameras
    });
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch stats' });
  }
});

// Detection List API
app.get('/api/detections', async (req: Request, res: Response) => {
  try {
    const detections = await prisma.detection.findMany({
      orderBy: { timestamp: 'desc' },
      take: 20
    });
    res.json(detections);
  } catch (error) {
    res.status(500).json({ error: 'Failed to fetch detections' });
  }
});

// Add Detection API
app.post('/api/detections', async (req: Request, res: Response) => {
  const { label, confidence, imageUrl, cameraId } = req.body;
  try {
    const detection = await prisma.detection.create({
      data: { label, confidence, imageUrl, cameraId }
    });
    res.status(201).json(detection);
  } catch (error) {
    res.status(500).json({ error: 'Failed to create detection' });
  }
});

// Seed Data API
app.get('/api/seed', async (req: Request, res: Response) => {
  try {
    const data = [
      { label: 'Plastic Bottle', confidence: 0.99, imageUrl: 'https://placeholder.com/100', cameraId: 'CAM-01' },
      { label: 'Aluminum Can', confidence: 0.94, imageUrl: 'https://placeholder.com/100', cameraId: 'CAM-02' },
      { label: 'Cardboard Box', confidence: 0.88, imageUrl: 'https://placeholder.com/100', cameraId: 'CAM-01' },
      { label: 'Glass Jar', confidence: 0.97, imageUrl: 'https://placeholder.com/100', cameraId: 'CAM-03' },
    ];

    for (const item of data) {
      await prisma.detection.create({ data: item });
    }

    res.json({ message: 'Seed data added successfully' });
  } catch (error) {
    console.error('Seed error:', error);
    res.status(500).json({ error: 'Failed to seed data. Make sure your database is running and Prisma is synced.' });
  }
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});
