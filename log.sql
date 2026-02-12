-- Keep a log of any SQL queries you execute as you solve the mystery.
-- Reading the crime scene reports for that day
SELECT year, description FROM crime_scene_reports WHERE day = 28 AND month = 7;
-- Reading interviews conducted that day
SELECT name, transcript FROM interviews WHERE day = 28 AND month = 7 AND year = 2025;
-- Reviewing bakery security logs in 10-min range for cars that left the garage
SELECT hour, minute, activity, license_plate FROM bakery_security_logs WHERE year = 2025 AND month = 7 AND day = 28 AND hour = 10 AND minute >= 5 AND minute <= 25;
-- Retreiving the data of the car owners for the cars that left the garage
SELECT name, phone_number, passport_number FROM people WHERE license_plate IN (
    SELECT license_plate FROM bakery_security_logs WHERE year = 2025 AND month = 7 AND day = 28 AND hour = 10 AND minute >= 5 AND minute <= 25 AND activity = 'exit'
);
-- Linking things together: joining tables to see better vision
SELECT hour, minute, activity, people.license_plate, name, phone_number, passport_number FROM people
JOIN bakery_security_logs ON bakery_security_logs.license_plate = people.license_plate
WHERE year = 2025 AND month = 7 AND day = 28 AND hour = 10 AND minute >= 5 AND minute <= 25 AND activity = 'exit';
-- Observing all ATM transactions occured before the theft
SELECT name, account_number FROM people
JOIN bank_accounts ON people.id = bank_accounts.person_id
WHERE account_number IN (
    SELECT account_number FROM atm_transactions WHERE year = 2025 AND month = 7 AND day = 28 AND transaction_type = 'withdraw' AND atm_location = 'Leggett Street'
);
-- Observing phone calls that lasted less than a minute in that day
SELECT name, receiver FROM people
JOIN phone_calls ON people.phone_number = phone_calls.caller
WHERE year = 2025 AND month = 7 AND day = 28 AND duration <= 60;
-- Now getting receivers data
SELECT phone_number, name FROM people
WHERE phone_number IN (
    SELECT receiver FROM people
    JOIN phone_calls ON people.phone_number = phone_calls.caller
    WHERE year = 2025 AND month = 7 AND day = 28 AND duration <= 60
);
-- Getting data about earliest flight that took off next day
SELECT flights.id AS ID, hour, minute, abbreviation, full_name, city, destination_airport_id FROM flights
JOIN airports ON flights.origin_airport_id = airports.id
WHERE year = 2025 AND month = 7 AND day = 29
ORDER BY hour ASC, minute ASC LIMIT 1;
-- Getting passengers data from this flight specifically
SELECT name, seat FROM people
JOIN passengers ON passengers.passport_number = people.passport_number
WHERE flight_id = (
    SELECT flights.id AS ID FROM flights
    JOIN airports ON flights.origin_airport_id = airports.id
    WHERE year = 2025 AND month = 7 AND day = 29
    ORDER BY hour ASC, minute ASC LIMIT 1
);
-- Now it's clear, among the suspects, who is the theif and who is his accomplice
-- Now let's find where he headed
SELECT DISTINCT abbreviation, full_name, city FROM airports
JOIN flights ON flights.destination_airport_id = airports.id
WHERE airports.id = (
    SELECT destination_airport_id FROM flights
    JOIN airports ON flights.origin_airport_id = airports.id
    WHERE year = 2025 AND month = 7 AND day = 29
    ORDER BY hour ASC, minute ASC LIMIT 1
);
