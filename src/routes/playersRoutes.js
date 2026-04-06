import express from "express";
import { getPlayers } from "../controllers/playersController.js";

const router = express.Router();

router.get("/", getPlayers);

export default router;
