import * as teamRepository from '../repository/teamsRepository.js';
import { AppError } from '../error/AppError.js';

export const getAll = async () => {
    const data = await teamRepository.findAllTeams();
    return data;
}

export const getById = async (id) => {
    const team = await teamRepository.findTeamById(id);
    if (!team) {
        throw new AppError("equipo no encontrado", 404);
    }
    return team;
}

export const getPlayersByTeam = async (teamId) => {
    const team = await teamRepository.findTeamById(teamId);
    if (!team) {
        throw new AppError("equipo no encontrado", 404);
    }

    const players = await teamRepository.findPlayersByTeamId(teamId);
    return players;
}