//import { ZodError } from "zod"
import { AppError } from "./AppError.js"

export const errorMiddleware = (err, req, res, next) => {
    if (err instanceof AppError) {
        return res.status(err.statusCode).json({
            message: err.message,
        });
    }
    /*if (err instanceof ZodError) {
        return res.status(400).json({
            message: "Error de validacion",
            error: err.flatten().fieldErrors,
        });
    }*/

    console.error(err);

    return res.status(500).json({
        message: "Error inesperado",
    });
}