--sql file used by the docker database container to create and fill the tables on first start

--main table holding the running programs
create table if not exists programs(
program_id varchar(10) not null primary key,
program_name varchar(100) not null,
target_level varchar(30),
duration_weeks int,
description varchar(255)
);

--users table, password is stored as a hash, each user can follow a program
create table if not exists users(
userid varchar(50) not null primary key,
password varchar(200) not null,
email varchar(120),
fitness_level varchar(30),
running_goal varchar(100),
program_id varchar(10),
foreign key (program_id) references programs(program_id)
);

--products sold in the shop
create table if not exists products(
product_id varchar(10) not null primary key,
product_name varchar(100) not null,
category varchar(50),
price float,
stock_quantity int
);

--runs logged by each user
create table if not exists runs(
run_id serial primary key,
userid varchar(50) not null,
run_date date,
distance_km float,
duration_minutes int,
notes varchar(255),
foreign key (userid) references users(userid)
);

--orders link users to the products they bought
create table if not exists orders(
order_id varchar(10) not null primary key,
userid varchar(50) not null,
product_id varchar(10) not null,
quantity int,
order_date date,
foreign key (userid) references users(userid),
foreign key (product_id) references products(product_id)
);

--insert data into the programs table
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p1', 'Couch to 5K', 'Beginner', 9, 'A gentle plan that builds from walking to running 5 km.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p2', 'Beginner 10K Builder', 'Beginner', 10, 'Takes new runners from 5 km to 10 km at an easy pace.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p3', 'Walk Run Starter', 'Beginner', 6, 'Mixes walking and running intervals to build confidence.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p4', 'First Parkrun Prep', 'Beginner', 4, 'Prepares you to complete your first parkrun.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p5', 'Beginner Strength for Runners', 'Beginner', 6, 'Simple bodyweight exercises to support your running.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p6', '10K Improver', 'Intermediate', 8, 'Helps regular runners lower their 10 km time.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p7', 'Half Marathon Ready', 'Intermediate', 12, 'Builds endurance for a first half marathon.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p8', 'Tempo Training Block', 'Intermediate', 6, 'Weekly tempo runs to raise your threshold pace.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p9', 'Hill Strength Program', 'Intermediate', 8, 'Hill sessions that build leg power and good form.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p10', 'Trail Running Intro', 'Intermediate', 6, 'Teaches the skills needed to run safely on trails.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p11', 'Sub 3 Hour Marathon', 'Advanced', 16, 'High mileage plan for experienced marathoners chasing sub 3.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p12', 'Ultra Marathon Foundations', 'Advanced', 20, 'Long back to back runs to prepare for 50 km and beyond.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p13', 'Speed and Intervals', 'Advanced', 8, 'Track sessions to sharpen your 5 km and 10 km speed.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p14', 'Advanced Half Marathon', 'Advanced', 12, 'Race specific workouts for a fast half marathon.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p15', 'Mountain Trail Challenge', 'Advanced', 10, 'Steep climbs and technical descents for trail racers.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p16', 'Core and Mobility for Runners', 'All Levels', 4, 'Short routines to improve stability and reduce injury risk.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p17', 'Recovery Week Plan', 'All Levels', 2, 'Easy runs and rest days to help your body recover.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p18', 'Winter Running Plan', 'All Levels', 8, 'Keeps you running safely through the dark winter months.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p19', 'Run Club Social Plan', 'All Levels', 6, 'Relaxed group runs suitable for every ability.');
insert into programs(program_id, program_name, target_level, duration_weeks, description) values('p20', 'Marathon Training Starter', 'All Levels', 18, 'A flexible marathon plan that scales to your current fitness.');

--insert data into the users table, passwords are already hashed
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('CatrionaRuns', 'scrypt:32768:8:1$qyeBp76yWiyjHFn6$e64fb782f6b17c82613afb0d707902fd8b8ace5dd54e35366918699b731e1c9c2dcbe28dab0d15a1eb25171d7f546ce07301309f22960c7cfbc6bb3373553330', 'catriona@example.com', 'Beginner', 'Run my first 5K', 'p1');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('TrailBlazerTom', 'scrypt:32768:8:1$zvnkKwXZol51vz4P$12f1f5d7f8d2bac9cfa4fe081623d9865f724282daaaee93eaa3e42c188bd86d7c2cd5a64424244d5bc741a77a24e333ddb41588543e7e4a04d65ee9baa0a67a', 'tom.trail@example.com', 'Advanced', 'Finish a mountain trail race', 'p15');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('PacePerfectPia', 'scrypt:32768:8:1$4G0v6Tusw4i1xLqF$374dcd4b69f73ec4b46e126301e8b41a7df0ab0671d1b11c72f7bc80409e629be684d2ef3a987310882e8b3ff1950c5b7b6bbac7e72505946f4b8d6a0d1648eb', 'pia.pace@example.com', 'Intermediate', 'Run a sub 50 minute 10K', 'p6');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('MarathonMick', 'scrypt:32768:8:1$rei5cVC1IDoj0ele$dffd3e202b3f6caad8e2024903ef23728e7e048a52a61a9c1331686eb391556009eee2feb43e90c681943be0e75ab7e7e5d71cfb5babf7a303c2a424b0267277', 'mick@example.com', 'Advanced', 'Break 3 hours in the marathon', 'p11');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('SprintQueenSive', 'scrypt:32768:8:1$toU60PHX7jN4UgHs$db9f5d19d1cd65b65596318a6440d1b23ff42a1b3ffe68f7d27a36e4c558c342e705fde7a3913ace665c3a2be3fa560994a111cd8329b868b977d7e6bb601289', 'sive.sprint@example.com', 'Intermediate', 'Improve my 5K speed', 'p8');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('HillHunterHugh', 'scrypt:32768:8:1$cDHJxvwR1NHSd9RA$4b30f023d92724421b2df1df0f0fc7d4ce8afd251c0699cd93d234c7a1918e246608b3e82a6a4c2a2291d061836f29d8a7cc0ff9946c7fccfcf8a2b9fbc90159', 'hugh.hills@example.com', 'Advanced', 'Run a fast half marathon', 'p14');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('FastFeetFiona', 'scrypt:32768:8:1$FQqJNZYOCFgXjRbQ$e4c86037405a88f11eed2e4e9c4a1e7814ff3eb899a65e3696bcf69fe42b3c9e90e0d1c5709cacfa25779bfc3e2009ca956ddccb825a9a7fc50a938609c6f2e4', 'fiona@example.com', 'Beginner', 'Run 5K without stopping', 'p3');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('ParkrunPadraig', 'scrypt:32768:8:1$yZw9Gq2l3XWMLkLA$5615e40095b97d5bb6deefa8ba26146ab2fda7804fef020f784234fe2ee7e4d96a369d67310f26ce78e07971f8292e835b92c35b77f5f1cd846048419dcb78a1', 'padraig@example.com', 'All Levels', 'Run parkrun every week', 'p19');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('StrideSarahK', 'scrypt:32768:8:1$USUKq4G2E7RKgX3Y$3e9c39b0dbf210b5d14738756f597d06f6150ece613bc31cb2b3a924916a85c0e8876b88cfaf32940299594ed4923bbfaa7a678ea29e9aec644286c54c818ed9', 'sarah.k@example.com', 'Intermediate', 'Complete a half marathon', 'p7');
insert into users(userid, password, email, fitness_level, running_goal, program_id) values('UltraUna', 'scrypt:32768:8:1$w1nbTPIyVmCiieBL$2af6f2e62bb18d4a68ad6aeb960071c1fc5fb8df5dbcd3b243ee6a801727eb47c3ed9880637a28a673e8a09a125736dc89e2116a8e0ad7b4cce4b7077f0a1e5f', 'una.ultra@example.com', 'Advanced', 'Finish a 50 km ultra', 'p12');

--insert data into the products table
insert into products(product_id, product_name, category, price, stock_quantity) values('pr1', 'Cushioned Road Running Shoe', 'Footwear', 129.99, 45);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr2', 'Trail Running Shoe', 'Footwear', 139.99, 30);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr3', 'Lightweight Racing Flat', 'Footwear', 159.99, 20);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr4', 'GPS Running Watch', 'Electronics', 249.99, 15);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr5', 'Chest Strap Heart Rate Monitor', 'Electronics', 59.99, 25);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr6', 'Wireless Sport Earbuds', 'Electronics', 89.99, 40);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr7', 'Hydration Running Vest', 'Accessories', 64.99, 35);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr8', 'Reflective Running Belt', 'Accessories', 19.99, 60);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr9', 'Insulated Water Bottle', 'Accessories', 14.99, 80);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr10', 'Breathable Running T-Shirt', 'Clothing', 29.99, 70);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr11', 'Waterproof Running Jacket', 'Clothing', 89.99, 25);
insert into products(product_id, product_name, category, price, stock_quantity) values('pr12', 'Compression Running Tights', 'Clothing', 44.99, 50);

--insert data into the runs table
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('CatrionaRuns', '2026-09-06', 3.0, 21, 'Easy first run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('CatrionaRuns', '2026-09-20', 4.0, 27, 'Felt stronger today');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('CatrionaRuns', '2026-10-11', 5.0, 33, 'First full 5K');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('CatrionaRuns', '2026-11-08', 5.5, 35, 'Steady pace in the rain');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('TrailBlazerTom', '2026-09-13', 12.0, 68, 'Muddy forest trail');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('TrailBlazerTom', '2026-10-25', 18.5, 105, 'Long mountain run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('PacePerfectPia', '2026-09-10', 8.0, 44, 'Comfortable tempo');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('PacePerfectPia', '2026-10-08', 10.0, 54, '10K time trial');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('PacePerfectPia', '2026-11-15', 6.0, 33, 'Easy recovery run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('MarathonMick', '2026-09-27', 21.1, 98, 'Half marathon race pace');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('MarathonMick', '2026-11-01', 30.0, 150, 'Long Sunday run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('SprintQueenSive', '2026-09-17', 5.0, 24, 'Fast 5K effort');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('SprintQueenSive', '2026-10-21', 6.5, 34, 'Track intervals');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('HillHunterHugh', '2026-09-24', 10.0, 52, 'Hill repeats');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('HillHunterHugh', '2026-11-12', 15.0, 78, 'Progressive long run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('FastFeetFiona', '2026-09-09', 3.5, 25, 'Walk run intervals');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('FastFeetFiona', '2026-10-14', 4.0, 28, 'No walking breaks');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('FastFeetFiona', '2026-11-22', 5.0, 36, 'Slow and steady 5K');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('ParkrunPadraig', '2026-09-05', 5.0, 28, 'Saturday parkrun');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('ParkrunPadraig', '2026-10-03', 5.0, 27, 'Windy parkrun');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('ParkrunPadraig', '2026-11-07', 5.0, 26, 'New personal best');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('StrideSarahK', '2026-09-30', 7.0, 40, 'Easy evening run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('StrideSarahK', '2026-11-04', 12.0, 66, 'Longest run so far');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('UltraUna', '2026-10-04', 25.0, 140, 'Back to back long run');
insert into runs(userid, run_date, distance_km, duration_minutes, notes) values('UltraUna', '2026-11-21', 42.2, 225, 'Marathon distance training');

--insert data into the orders table
insert into orders(order_id, userid, product_id, quantity, order_date) values('o1', 'CatrionaRuns', 'pr1', 1, '2026-09-03');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o2', 'CatrionaRuns', 'pr8', 1, '2026-09-03');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o3', 'TrailBlazerTom', 'pr2', 1, '2026-09-08');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o4', 'MarathonMick', 'pr4', 1, '2026-09-12');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o5', 'PacePerfectPia', 'pr10', 2, '2026-09-15');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o6', 'UltraUna', 'pr7', 1, '2026-09-19');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o7', 'SprintQueenSive', 'pr3', 1, '2026-09-24');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o8', 'HillHunterHugh', 'pr5', 1, '2026-09-29');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o9', 'FastFeetFiona', 'pr1', 1, '2026-10-02');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o10', 'ParkrunPadraig', 'pr9', 2, '2026-10-06');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o11', 'StrideSarahK', 'pr12', 1, '2026-10-10');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o12', 'CatrionaRuns', 'pr11', 1, '2026-10-14');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o13', 'MarathonMick', 'pr6', 1, '2026-10-18');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o14', 'UltraUna', 'pr9', 2, '2026-10-22');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o15', 'TrailBlazerTom', 'pr11', 1, '2026-10-27');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o16', 'PacePerfectPia', 'pr4', 1, '2026-11-02');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o17', 'FastFeetFiona', 'pr10', 2, '2026-11-07');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o18', 'StrideSarahK', 'pr8', 1, '2026-11-12');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o19', 'ParkrunPadraig', 'pr12', 1, '2026-11-18');
insert into orders(order_id, userid, product_id, quantity, order_date) values('o20', 'HillHunterHugh', 'pr6', 1, '2026-11-24');
