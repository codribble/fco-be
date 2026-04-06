import prisma from "../../prisma/client.js";

export const getPlayers = async (req, res) => {
  try {
    const players = await prisma.player.findMany();

    res.status(200).json(players);
  } catch (error) {
    res.status(500).json({ message: "서버 에러" });
  }
};
