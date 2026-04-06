-- CreateTable
CREATE TABLE "Player" (
    "id" SERIAL NOT NULL,
    "spid" INTEGER NOT NULL,
    "pid" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "faceon" TEXT NOT NULL,
    "seasonId" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Player_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Season" (
    "id" SERIAL NOT NULL,
    "seasonId" INTEGER NOT NULL,
    "seasonName" TEXT NOT NULL,
    "seasonImg" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Season_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Player_spid_key" ON "Player"("spid");

-- CreateIndex
CREATE UNIQUE INDEX "Season_seasonId_key" ON "Season"("seasonId");

-- AddForeignKey
ALTER TABLE "Player" ADD CONSTRAINT "Player_seasonId_fkey" FOREIGN KEY ("seasonId") REFERENCES "Season"("seasonId") ON DELETE RESTRICT ON UPDATE CASCADE;
