import "dotenv/config";
import app from "./src/app.js";

const port = process.env.PORT;

app.listen(port, () => {
    console.log(`clasificacion-service running on port ${port}`);
});