import * as teamService from '../service/teamsService.js';
import { AppError } from '../error/AppError.js';

export const getTeamsController = async (req, res) => {
    const data = await teamService.getAll();
    return res.status(200).json(data);
}

export const getTeamByIdController = async (req, res) => {
    const id = Number(req.params.id);
    if (!Number.isInteger(id)) {
        throw new AppError("incluir identificador valido", 400);
    }

    const team = await teamService.getById(id);
    return res.status(200).json(team);
}

export const getPlayersByTeamController = async (req, res) => {
    const teamId = Number(req.params.id_team);
    if (!Number.isInteger(teamId)) {
        throw new AppError("incluir identificador valido", 400);
    }

    const players = await teamService.getPlayersByTeam(teamId);
    return res.status(200).json(players);
}