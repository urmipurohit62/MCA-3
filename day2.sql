#Movie

CREATE TABLE Movie(
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    language VARCHAR(30),
    duration INT,
    release_date DATE
);

#Screen

CREATE TABLE Screen(
    screen_id INT PRIMARY KEY,
    screen_name VARCHAR(30),
    capacity INT,
    screen_type VARCHAR(20)
);

#Show

CREATE TABLE Shows(
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_date DATE,
    show_time TIME,
    ticket_price DECIMAL(8,2),
    FOREIGN KEY(movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY(screen_id) REFERENCES Screen(screen_id)
);

#Booking

CREATE TABLE Booking(
    booking_id INT PRIMARY KEY,
    show_id INT,
    customer_name VARCHAR(100),
    tickets INT,
    booking_date DATE,
    FOREIGN KEY(show_id) REFERENCES Shows(show_id)
);

#QUERY :-

1. SELECT *FROM Movie;

2. SELECT screen_name, capacity, screen_type FROM Screen;

3. SELECT s.show_id, sc.capacity - IFNULL(SUM(b.tickets),0) AS Seats_Left FROM Shows s JOIN Screen sc
ON s.screen_id=sc.screen_id LEFT JOIN Booking b ON s.show_id=b.show_id WHERE s.show_id=1
GROUP BY s.show_id,sc.capacity;

4. SELECT m.title, SUM(b.tickets) AS Total_Tickets FROM Movie m JOIN Shows s ON m.movie_id=s.movie_id
JOIN Booking b ON s.show_id=b.show_id WHERE MONTH(s.show_date)=MONTH(CURDATE()) AND YEAR(s.show_date)=YEAR(CURDATE())
GROUP BY m.title ORDER BY Total_Tickets DESC LIMIT 1;

5. SELECT
SUM(b.tickets*s.ticket_price) AS Today_Revenue FROM Booking b
JOIN Shows s ON b.show_id=s.show_id WHERE b.booking_date=CURDATE();