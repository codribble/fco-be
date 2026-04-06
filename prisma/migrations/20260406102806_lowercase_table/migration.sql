/*
  Warnings:

  - You are about to drop the `Player` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Season` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "Player" DROP CONSTRAINT "Player_seasonId_fkey";

-- DropTable
DROP TABLE "Player";

-- DropTable
DROP TABLE "Season";

-- CreateTable
CREATE TABLE "player" (
    "id" SERIAL NOT NULL,
    "spid" INTEGER NOT NULL,
    "pid" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "faceon" TEXT NOT NULL,
    "seasonId" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "player_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "season" (
    "id" SERIAL NOT NULL,
    "seasonId" INTEGER NOT NULL,
    "seasonName" TEXT NOT NULL,
    "seasonImg" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "season_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "player_spid_key" ON "player"("spid");

-- CreateIndex
CREATE UNIQUE INDEX "season_seasonId_key" ON "season"("seasonId");

-- AddForeignKey
ALTER TABLE "player" ADD CONSTRAINT "player_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "season"("seasonId") ON DELETE RESTRICT ON UPDATE CASCADE;
