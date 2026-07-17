import { Router } from "express";
import * as teamController from '../controller/teamsController.js';

const teamsRouter = new Router();

teamsRouter.get("/teams", teamController.getTeamsController);
teamsRouter.get("/teams/:id", teamController.getTeamByIdController);
teamsRouter.get("/teams/players/:id_team", teamController.getPlayersByTeamController);

export default teamsRouter;