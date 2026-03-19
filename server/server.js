import fs from "fs";
import path from "path";
import chokidar from "chokidar";

import { createServer } from "http";
import { Server } from "socket.io";

import express from "express";
import cors from "cors";

const app = express();
app.use(express.json());

app.use(cors({
  origin: "*",
  methods: ["GET","POST","PUT","DELETE"]
}));


const httpServer = createServer(app);
const io = new Server(httpServer, {
  cors: { origin: "*" } // libera acesso do frontend
});



const scadPath = "/mnt/c/Users/Sellecta/Downloads/Henrique/openSCAD/";
if(!fs.existsSync(scadPath)) fs.mkdirSync(scadPath);


app.post("/get", (req, res) => {
	const filePath = req.body.path;
	
	if (!filePath) return res.status(400).json({ error: "Caminho não informado" });

	const fullPath = scadPath + "/" + filePath;

	if (fs.existsSync(fullPath)) {
		const fileData = fs.readFileSync(fullPath, "utf-8");
		res.json({
			data: fileData,
		})
	} else {
		res.status(404).json({ error: "Arquivo não encontrado", path: fullPath });
	}
});


const socketPort = 3001;
httpServer.listen(socketPort, () => {
  console.log("Socket server rodando na porta ", socketPort);
});


const watcher = chokidar.watch(scadPath, {
  persistent: true,
  ignoreInitial: false,
  depth: Infinity,
  usePolling: true,    // força polling
  interval: 100,       // verifica a cada 100ms
  binaryInterval: 300
});

watcher.on("all", (event, path) => {
	let data = {};

	try {
		const stats = fs.statSync(path); // verifica se é arquivo ou pasta
		if (stats.isDirectory()) {
			data = { type: "dir" }
		} else if (stats.isFile()) {
			data = {
				type: "file",
				content: fs.readFileSync(path, "utf-8")
			}
		}
	} catch (err) {
		console.error("Erro lendo caminho:", path, err);
	}
	
 	io.emit("file-change", { event, path, data });
});

/* fs.watch(filePath, (eventType) => {
  if (eventType === "change") {
    console.log("Arquivo atualizado");
  }
}); */
