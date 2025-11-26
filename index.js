const express = require("express");
const cors = require("cors");
var mysql = require("mysql");

const app = express();
const port = process.env.PORT || 3000;

// middleWare
app.use(cors());
app.use(express.json());



var connection = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "",
  database: "Inventro",
});




app.post("/products", (req, res) => {
  const { name, description, price, quantity, category } = req.body;

  const sql =
    "INSERT INTO products (name, description, price, quantity, category) VALUES (?, ?, ?, ?, ?)";
  const values = [name, description, price, quantity, category];

  connection.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: "Database error" });
    res.json({ id: result.insertId, message: "Product added successfully" });
  });
});



app.get("/products", (req, res) => {
  const sql = "SELECT * FROM products";

  connection.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: "Database error" });
    res.json(results);
  });
});



app.get("/products/:id", (req, res) => {
  const sql = "SELECT * FROM products WHERE id = ?";
  const id = req.params.id;

  connection.query(sql, [id], (err, result) => {
    if (err) return res.status(500).json({ error: "Database error" });

    if (result.length === 0) {
      return res.status(404).json({ error: "Product not found" });
    }

    res.json(result[0]);
  });
});



app.put("/products/:id", (req, res) => {
  const id = req.params.id;
  const { name, description, price, quantity, category } = req.body;

  const sql = `
    UPDATE products
    SET name = ?, description = ?, price = ?, quantity = ?, category = ?
    WHERE id = ?
  `;

  const values = [name, description, price, quantity, category, id];

  connection.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: "Database error" });
    res.json({ message: "Product updated successfully" });
  });
});



app.delete("/products/:id", (req, res) => {
  const id = req.params.id;

  const sql = "DELETE FROM products WHERE id = ?";

  connection.query(sql, [id], (err, result) => {
    if (err) return res.status(500).json({ error: "Database error" });
    res.json({ message: "Product deleted successfully" });
  });
});




connection.connect((err) => {
  if (err) {
    console.log("Something went wrong while connecting to the database", err);

    throw err;
  } else {
    console.log("My sql server connected");
  }
});




app.get("/", (req, res) => {
  res.send("Hello World! Inventro Here");
});

app.listen(port, () => {
  console.log(`Example app listening on port ${port}`);
});
