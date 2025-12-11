USE BD_HOSHOVSKA;
GO

CREATE TABLE Clients (
    client_id INT PRIMARY KEY IDENTITY(1,1),
    first_name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(50),
    address VARCHAR(100),
    photo VARCHAR(100),
    medical_restrictions TEXT,
    training_program TEXT,
    progress TEXT,
    results TEXT
);

CREATE TABLE Staff (
    staff_id INT PRIMARY KEY IDENTITY(1,1),
    first_name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    qualification VARCHAR(100),
    specialization VARCHAR(100),
    work_schedule VARCHAR(100),
    salary DECIMAL(10,2) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(50)
);

CREATE TABLE Halls (
    hall_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(50) NOT NULL,
    capacity INT NOT NULL,
    type VARCHAR(50)
);

CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY IDENTITY(1,1),
    hall_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    condition VARCHAR(50),
    purchase_date DATE,
    last_service_date DATE,
    notes TEXT,
    FOREIGN KEY (hall_id) REFERENCES Halls(hall_id)
);

CREATE TABLE Services (
    service_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    duration_minutes INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    type VARCHAR(50)
);

CREATE TABLE Memberships (
    membership_id INT PRIMARY KEY IDENTITY(1,1),
    client_id INT NOT NULL,
    type VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    duration VARCHAR(50),
    conditions TEXT,
    available_services TEXT,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

CREATE TABLE Schedule (
    schedule_id INT PRIMARY KEY IDENTITY(1,1),
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    duration_minutes INT NOT NULL,
    activity_type VARCHAR(100) NOT NULL,
    trainer_id INT NOT NULL,
    hall_id INT NOT NULL,
    available_slots INT NOT NULL,
    FOREIGN KEY (trainer_id) REFERENCES Staff(staff_id),
    FOREIGN KEY (hall_id) REFERENCES Halls(hall_id)
);

CREATE TABLE Finance (
    finance_id INT PRIMARY KEY IDENTITY(1,1),
    client_id INT,
    staff_id INT,
    equipment_id INT,
    service_id INT,
    operation_type VARCHAR(50) NOT NULL,
    description TEXT,
    amount DECIMAL(14,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20),
    created_at DATETIME NOT NULL DEFAULT GETDATE(),
    updated_at DATETIME,
    paid_at DATETIME,
    FOREIGN KEY (client_id) REFERENCES Clients(client_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id),
    FOREIGN KEY (equipment_id) REFERENCES Equipment(equipment_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);
GO