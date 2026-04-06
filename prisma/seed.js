import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

const delay = (ms) => new Promise((res) => setTimeout(res, ms));

async function getFaceon(spid, pid) {
  const base = process.env.THUMB_URL;
  const candidates = [
    `${base}/playersAction/p${spid}.png`,
    `${base}/playersAction/p${pid}.png`,
    `${base}/players/p${spid}.png`,
    `${base}/players/p${pid}.png`,
  ];

  for (const url of candidates) {
    try {
      const res = await fetch(url, { method: "HEAD" });
      if (res.ok) return url;
    } catch {
      continue;
    }
  }

  return `${base}/players/p${pid}.png`;
}

async function main() {
  const startTime = Date.now();
  console.log(`시작: ${new Date().toLocaleString()}`);

  const [spidRes, seasonRes] = await Promise.all([
    fetch(`${process.env.META_URL}/spid.json`),
    fetch(`${process.env.META_URL}/seasonid.json`),
  ]);

  const spidList = await spidRes.json(); // [{ id: 1111, name: "asasf" }]
  const seasonList = await seasonRes.json(); // [{ seasonId: 111, className: "asfas", seasonImg: "https://..." }]

  await prisma.season.createMany({
    data: seasonList.map((s) => ({
      seasonId: s.seasonId,
      seasonName: s.className,
      seasonImg: s.seasonImg,
    })),
    skipDuplicates: true,
  });
  console.log(`시즌 ${seasonList.length}개 저장 완료`);

  const CHUNK_SIZE = 10;
  const DELAY_MS = 100;
  let saved = 0;

  for (let i = 0; i < spidList.length; i += CHUNK_SIZE) {
    const group = spidList.slice(i, i + CHUNK_SIZE);

    const data = await Promise.all(
      group.map(async (p) => {
        const spid = p.id;
        const pid = spid % 1000000;
        const faceon = await getFaceon(spid, pid);
        const seasonId = Math.floor(spid / 1000000);

        return { spid, pid, name: p.name, faceon, seasonId };
      }),
    );

    await prisma.player.createMany({ data, skipDuplicates: true });

    saved += data.length;
    console.log(`진행중... ${saved} / ${spidList.length}`);

    await delay(DELAY_MS);
  }

  console.log("시드 완료!");
  const elapsed = ((Date.now() - startTime) / 1000 / 60).toFixed(1);
  console.log(`완료: ${new Date().toLocaleString()} (총 ${elapsed}분 소요)`);
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(() => {
    prisma.$disconnect();
  });
