import prisma from './prisma.js';

export const findAllTeams = () => {
    return prisma.team.findMany();
}

export const findTeamById = (id) => {
    return prisma.team.findUnique({
        where: { id },
    });
}

export const findPlayersByTeamId = (teamId) => {
    return prisma.player.findMany({
        where: {
            teamId,
        },
    });
}