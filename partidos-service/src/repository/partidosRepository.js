import prisma from './prisma.js';

export const findAllWithStadiums = () => {
    return prisma.matches.findMany({
        include: {
            stadiums: true,
        },
    });
};


export const findByPhase = (fase) => {
    return prisma.matches.findMany({
        where: {
            match_type: fase,
        },
        include: {
            match_types: true,
            stadiums: true,
        },
    });
};


export const findByTeam = (id_team) => {
    return prisma.matches.findMany({
        where: {
            OR: [
                {
                    home_team_id: id_team,
                },
                {
                    away_team_id: id_team,
                },
            ],
        },
        include: {
            stadiums: true,
            match_types: true,
        },
    });
};


export const findById = (id) => {
    return prisma.matches.findUnique({
        where: {
            id,
        },
        include: {
            stadiums: true,
            match_types: true,
        },
    });
};