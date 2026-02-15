CREATE TABLE tbEmployee(
  EmployeeNO INT PRIMARY KEY, 
  LastName VARCHAR(50) NOT NULL,
  FirstName VARCHAR(50) NOT NULL,
  Position VARCHAR(30) NOT NULL
  );
  
    CREATE TABLE tbStatus (
  StatusID INT PRIMARY KEY,
  Status VARCHAR(30) NOT NULL)
      ;
  
  CREATE TABLE tbSalaryRange (
    RangeID INT PRIMARY KEY,
    SalaryRange INT NOT NULL
    );
    
    CREATE TABLE tbRegister (
      RegisterID INT PRIMARY KEY,
      EmployeeNO INT,
      StatusID INT,
      RangeID INT,
      
      FOREIGN KEY (EmployeeNo) REFERENCES tbEmployee (EmployeeNO),
      FOREIGN KEY (StatusID) REFERENCES tbStatus (StatusID),
      FOREIGN KEY (RangeID) REFERENCES tbSalaryRange (RangeId)
      );
      
      INSERT INTO tbEmployee (EmployeeID, LastName, FirstName, Position)
      VALUES
       (1, 'Ano', 'Mary', 'Manager'),
       (2, 'Besonia', 'Rodney', 'Supervisor'),
       (3, 'Delos Reyes', 'Janeine', 'Clerk'),
       (4, 'Mendoza', 'Dimpkle', 'HR'),
       (5, 'Casala', 'Kristel', 'Assistant' );
       
       insert into tbStatus (StatusID, Status)
       VALUES
       (1, 'Active'),
       (2, 'Inactive');
       
       INSERT INTO tbSalaryRange (RangeID, SalaryRange)
       VALUES
       (1, '20,000 - 25,000'),
       (2, '30,000 - 40,000'),
       (3, '45,000 - 60,000');
       
       INSERT INTO tbRegister (registerid, employeeno, statusid, rangeid) 
       VALUES
       (1, 1, 1, 1),
       (2, 2, 2, 2),
       (3, 3, 1, 3);
      