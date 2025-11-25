const express = require("express");
const mysql = require("mysql2");

const app = express();
app.use(express.json());

const db = mysql.createConnection({
    host: process.env.DB_HOST,
    user: "admin",
    password: "admin123",
    database: "projectdb"
});

db.connect(err => {
    if (err) {
        console.log("DB Error:", err);
    } else {
        console.log("Connected to MySQL");
    }
});

app.get("/", (req, res) => {
    res.send("Backend Running Successfully!");
});

app.get("/users", (req, res) => {
    db.query("SELECT * FROM users", (err, results) => {
        if (err) res.send(err);
        else res.send(results);
    });
});

app.listen(5000, () => {
    console.log("Backend listening on port 5000...");
});
