const express = require("express");

const app = express();

const PORT = process.env.PORT || 3000;
const ENVIRONMENT = process.env.ENVIRONMENT || "dev";

app.get("/", (req, res) => {
  res.json({
    status: "running",
    environment: ENVIRONMENT,
    message: "Production EKS Deployment"
  });
});

app.get("/health", (req, res) => {
  res.status(200).send("healthy");
});

app.listen(PORT, () => {
  console.log(`App listening on port ${PORT}`);
});