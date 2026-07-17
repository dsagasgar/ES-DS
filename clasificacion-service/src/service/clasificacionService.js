import * as clasificacionRepository from '../repository/clasificacionRepository.js';
import { AppError } from '../error/AppError.js';

export const getAllGroups = async () => {
    const data = await clasificacionRepository.findAllGroups();
    return data;
}

export const getGroupById = async (id) => {
    const data = await clasificacionRepository.findGroupById(id);

    if (!data || data.length === 0) {
        throw new AppError("grupo no encontrado", 404);
    }

    return data;
}

export const getBestThirds = async () => {
    const data = await clasificacionRepository.findBestThirds();
    return data;
}