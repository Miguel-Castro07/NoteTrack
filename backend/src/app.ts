// Temp setup test
import express, { type Express } from "express";

const app: Express = express();

app.get("/", (req, res) => {
    res.send("Hello world!");
});

app.listen(3000, () => {
    console.log("Server running");
});