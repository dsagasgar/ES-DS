import { Router } from 'express';
import { createProxyMiddleware } from 'http-proxy-middleware';
import * as services from '../config/services.js';

const proxyRouter = Router();

proxyRouter.use("/api/teams", createProxyMiddleware({
    target: services.equiposService,
    changeOrigin: true,
    pathRewrite: {
        "^/": "/api/teams/"
    }
}));

proxyRouter.use("/api/clasificacion", createProxyMiddleware({
    target: services.clasificacionService,
    changeOrigin: true,
    pathRewrite: {
        "^/": "/api/clasificacion/"
    }
}));

proxyRouter.use("/api/partidos", createProxyMiddleware({
    target: services.partidosService,
    changeOrigin: true,
    pathRewrite: {
        "^/": "/api/partidos/"
    }
}));

export default proxyRouter;

