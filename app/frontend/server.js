const express = require("express");
const axios = require("axios");

const app = express();

const BACKEND_URL = process.env.BACKEND_URL;

app.get("/", async (req, res) => {
    try {
        const response = await axios.get(`${BACKEND_URL}/users`);
        res.send(`
            <h1>Frontend Working</h1>
            <h2>Backend Response:</h2>
            <pre>${JSON.stringify(response.data, null, 2)}</pre>
        `);
    } catch (error) {
        res.send("Cannot reach backend!");
    }
});

app.listen(3000, () => console.log("Frontend running on port 3000"));
