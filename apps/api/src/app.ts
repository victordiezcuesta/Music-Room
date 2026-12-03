import express from 'express';
import helmet from 'helmet'; //añade cabeceras de seguridad

const app = express();

app.use(helmet());
app.use(express.json());
app.get('/api/health', (_req, res) => {
  res.status(200).json({
    status: 'ok',
    message: 'Music Room API is running',
  });
});
export default app;