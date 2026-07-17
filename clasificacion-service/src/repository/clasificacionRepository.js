import prisma from './prisma.js';

export const findAllGroups = () => {
    return prisma.group_standings.findMany({
        orderBy: [
            {
                match_group: 'asc',
            },
            {
                position: 'asc',
            },
        ],
    });
}

export const findGroupById = (id) => {
    return prisma.group_standings.findMany({
        where: {
            match_group: id,
        },
        orderBy: {
            position: 'asc',
        },
    });
}

export const findBestThirds = () => {
    return prisma.best_third_ranking.findMany({
        orderBy: {
            ranking: 'asc',
        },
    });
}