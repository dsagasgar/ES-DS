import { Router } from "express";
import * as clasificacionController from "../controller/clasificacionController.js";

const clasificacionRouter = new Router();

clasificacionRouter.get("/clasificacion/grupos", clasificacionController.getGruposController);
clasificacionRouter.get("/clasificacion/grupos/:id", clasificacionController.getGrupoByIdController);
clasificacionRouter.get("/clasificacion/mejores-terceros", clasificacionController.getMejoresTercerosController);

export default clasificacionRouter;