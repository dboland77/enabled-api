// src/backend/server.ts
import express, { Request, Response } from 'express';
import dotenv from 'dotenv';
import prisma from '@prisma/client';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 8080;

// Middleware
app.use(express.json());

// ===== User Profile Routes =====

// Get user profile by userId
app.get('/api/user-profile/:userId', async (req: Request, res: Response) => {
  const { userId } = req.params;

  if (!userId) {
    return res.status(400).json({ error: 'Missing userId' });
  }

  try {
    const profile = await prisma.user_profile.findUnique({
      where: { userId },
      select: {
        userId: true,
        firstname: true,
        lastname: true,
        avatarUrl: true,
        createdAt: true,
        updatedAt: true,
      },
    });

    if (!profile) {
      return res.status(404).json({ error: 'User profile not found' });
    }

    return res.status(200).json(profile);
  } catch (err) {
    console.error(err);
    return res.status(500).json({ error: 'Server error' });
  }
});

// Update user avatar
app.put(
  '/api/user-profile/:userId/avatar',
  async (req: Request, res: Response) => {
    const { userId } = req.params;
    const { avatarUrl } = req.body;

    if (!userId || !avatarUrl) {
      return res.status(400).json({ error: 'Missing userId or avatarUrl' });
    }

    try {
      const updatedProfile = await prisma.user_profile.update({
        where: { userId },
        data: { avatarUrl },
        select: {
          userId: true,
          avatarUrl: true,
          updatedAt: true,
        },
      });

      return res.status(200).json(updatedProfile);
    } catch (err) {
      console.error(err);
      return res.status(500).json({ error: 'Server error' });
    }
  }
);

// ===== Start Server =====
app.listen(PORT, () => {
  console.log(`Server listening on port ${PORT}`);
});
