import * as partidoRepository from '../repository/partidosRepository.js';
import { AppError } from '../error/AppError.js';


export const getPartidosConEstadios = async () => {
    const data = await partidoRepository.findAllWithStadiums();
    return data;
};


export const getPartidosByFase = async (fase) => {
    const partidos = await partidoRepository.findByPhase(fase);

    if (!partidos || partidos.length === 0) {
        throw new AppError("No se encontraron partidos para la fase indicada", 404);
    }

    return partidos;
};


export const getPartidosByEquipo = async (id_team) => {
    const partidos = await partidoRepository.findByTeam(id_team);

    if (!partidos || partidos.length === 0) {
        throw new AppError("No se encontraron partidos para el equipo indicado", 404);
    }

    return partidos;
};


export const getById = async (id) => {
    const partido = await partidoRepository.findById(id);

    if (!partido) {
        throw new AppError("Partido no encontrado", 404);
    }

    return partido;
};