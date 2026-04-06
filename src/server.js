import express from "express";
import cors from "cors";
import playersRoutes from "./routes/playersRoutes.js";

const app = express();
const PORT = process.env.PORT || 8080;

app.use(express.json());
app.use(cors());

app.use("/api/players", playersRoutes);

app.listen(PORT, () => {
  console.log(`백엔드 서버 실행 중: ${PORT}`);
});
