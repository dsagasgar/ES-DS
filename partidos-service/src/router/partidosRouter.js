import { Router } from "express";
import * as partidoController from "../controller/partidosController.js";

const partidoRouter = new Router();

partidoRouter.get("/partidos/estadios", partidoController.getPartidosConEstadiosController);

partidoRouter.get("/partidos/equipo/:id_team", partidoController.getPartidosByEquipoController);

partidoRouter.get("/partidos/fase/:fase", partidoController.getPartidosByFaseController);

partidoRouter.get("/partidos/:id", partidoController.getByIdController);

export default partidoRouter;