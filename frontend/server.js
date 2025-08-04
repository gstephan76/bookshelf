const express = require("express");
const fetch = require("node-fetch"); // Use require for CommonJS
const app = express();
const port = 3000;

// Set the view engine to EJS
app.set("view engine", "ejs");

// Serve static files from the 'public' directory
app.use(express.static("public"));

// The backend API URL is read from an environment variable
const backendApiUrl =
  process.env.BACKEND_API_URL || "http://localhost:5000/api/books";

app.get("/", async (req, res) => {
  // Get paging parameters from the query string
  const page = req.query.page || 1;
  const perPage = req.query.per_page || 3; // Default 3 items per page

  try {
    const apiUrl = `${backendApiUrl}?page=${page}&per_page=${perPage}`;
    console.log(`Fetching data from: ${apiUrl}`);

    const response = await fetch(apiUrl);
    if (!response.ok) {
      throw new Error(`Backend API responded with status: ${response.status}`);
    }
    const data = await response.json();

    res.render("books", {
      books: data.books,
      currentPage: data.current_page,
      totalPages: data.total_pages,
      perPage: data.per_page,
    });
  } catch (error) {
    console.error("Error fetching books:", error);
    res.status(500).render("books", {
      error: "Could not fetch book data. Please try again later.",
      books: [],
      currentPage: 1,
      totalPages: 1,
      perPage: perPage,
    });
  }
});

app.listen(port, () => {
  console.log(`Frontend server listening on port ${port}`);
});
