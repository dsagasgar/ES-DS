import * as clasificacionService from '../service/clasificacionService.js';
import { AppError } from '../error/AppError.js';

export const getGruposController = async (req, res) => {
    const data = await clasificacionService.getAllGroups();
    return res.status(200).json(data);
}

export const getGrupoByIdController = async (req, res) => {
    const id = req.params.id;

    if (!id) {
        throw new AppError("incluir identificador valido", 400);
    }

    const data = await clasificacionService.getGroupById(id);
    return res.status(200).json(data);
}

export const getMejoresTercerosController = async (req, res) => {
    const data = await clasificacionService.getBestThirds();
    return res.status(200).json(data);
}