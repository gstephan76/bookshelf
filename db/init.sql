-- Create a database if it doesn't exist
CREATE DATABASE IF NOT EXISTS bookdb;
USE bookdb;

-- Create the books table
CREATE TABLE IF NOT EXISTS books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    description TEXT
);

-- Truncate the table to avoid duplicate entries on re-initialization
TRUNCATE TABLE books;

-- Insert at least 10 book records
INSERT INTO books (title, author, description) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'A novel about the American dream, wealth, and the Jazz Age in Long Island.'),
('To Kill a Mockingbird', 'Harper Lee', 'A classic of modern American literature, exploring racial injustice in the American South.'),
('1984', 'George Orwell', 'A dystopian novel set in a totalitarian society under constant surveillance.'),
('Brave New World', 'Aldous Huxley', 'A dystopian novel that explores a future society controlled by technology and conditioning.'),
('The Catcher in the Rye', 'J.D. Salinger', 'A story about teenage angst and alienation, narrated by the protagonist Holden Caulfield.'),
('Moby Dick', 'Herman Melville', 'The saga of Captain Ahab and his obsessive quest to hunt the white whale, Moby Dick.'),
('War and Peace', 'Leo Tolstoy', 'An epic novel that intertwines the lives of Russian aristocratic families during the Napoleonic era.'),
('Pride and Prejudice', 'Jane Austen', 'A romantic novel that also critiques the British gentry at the end of the 18th century.'),
('Dune', 'Frank Herbert', 'A science fiction epic about political intrigue, religion, and the struggle for control of a desert planet.'),
('Foundation', 'Isaac Asimov', 'A science fiction series about a galactic empire in decline and a plan to preserve collective knowledge.'),
('The Hobbit', 'J.R.R. Tolkien', 'The adventure of hobbit Bilbo Baggins, who is swept into an epic quest to reclaim a treasure guarded by a dragon.');
