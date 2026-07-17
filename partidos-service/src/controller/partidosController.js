import * as partidoService from '../service/partidosService.js';
import { AppError } from '../error/AppError.js';


export const getPartidosConEstadiosController = async (req, res) => {
    const data = await partidoService.getPartidosConEstadios();
    return res.status(200).json(data);
};


export const getPartidosByFaseController = async (req, res) => {
    const { fase } = req.params;

    if (!fase || fase.trim() === "") {
        throw new AppError("incluir fase valida", 400);
    }

    const partidos = await partidoService.getPartidosByFase(fase);

    return res.status(200).json(partidos);
};


export const getPartidosByEquipoController = async (req, res) => {
    const id_team = Number(req.params.id_team);

    if (!Number.isInteger(id_team)) {
        throw new AppError("incluir identificador de equipo valido", 400);
    }

    const partidos = await partidoService.getPartidosByEquipo(id_team);

    return res.status(200).json(partidos);
};


export const getByIdController = async (req, res) => {
    const id = Number(req.params.id);

    if (!Number.isInteger(id)) {
        throw new AppError("incluir identificador valido", 400);
    }

    const partido = await partidoService.getById(id);

    return res.status(200).json(partido);
};