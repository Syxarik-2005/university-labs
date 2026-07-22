CREATE TABLE CarWashes 
(ID_car_wash SERIAL PRIMARY KEY,
Car_wash_name VARCHAR(200) NOT NULL,
Address TEXT NOT NULL);

ALTER TABLE CarWashes 
ADD CONSTRAINT U_CarWashesNameAdress UNIQUE (Car_wash_name, Address);


CREATE TABLE Boxes
(ID_box SERIAL PRIMARY KEY,
ID_car_wash INTEGER NOT NULL,
Box_name VARCHAR(200),
Num INTEGER);

ALTER TABLE Boxes
ADD CONSTRAINT CH_BoxesNullNameOrNum CHECK 
(Box_name IS NOT NULL AND Num IS NULL OR Box_name IS NULL AND Num IS NOT NULL);

ALTER TABLE Boxes
ADD CONSTRAINT CH_BoxesNum CHECK (Num > 0);


CREATE TABLE Employees
(ID_employee SERIAL PRIMARY KEY,
Surname VARCHAR(200) NOT NULL,
Employee_name VARCHAR(150) NOT NULL,
Patronymicname VARCHAR(200),
Birthday DATE NOT NULL,
Phone_number CHAR(11) NOT NULL UNIQUE,
ID_car_wash INTEGER NOT NULL,
ID_box INTEGER);

ALTER TABLE Employees
ADD CONSTRAINT CH_EmployeesSurname CHECK (Surname ~ '^[а-яА-ЯёЁ-]+$' OR Surname  ~ '^[a-zA-Z-]+$');

ALTER TABLE Employees
ADD CONSTRAINT CH_EmployeesName CHECK (Employee_name ~ '^[а-яА-ЯёЁ-]+$' OR Employee_name ~ '^[a-zA-Z-]+$');

ALTER TABLE Employees
ADD CONSTRAINT CH_EmployeesPatronymicname CHECK (Patronymicname ~ '^[а-яА-ЯёЁ]+$' OR Patronymicname ~ '^[a-zA-Z]+$');

ALTER TABLE Employees
ADD CONSTRAINT CH_EmployeesBirthday CHECK (Birthday >= (CURRENT_DATE - INTERVAL '80 years'));

ALTER TABLE Employees
ADD CONSTRAINT CH_EmployeesPhoneNum CHECK (Phone_number ~ '^[0-9]+$' AND Phone_number LIKE '8%');

ALTER TABLE Employees
ADD CONSTRAINT U_EmployeesFullNameAndBirthday UNIQUE(Surname, Employee_name, Patronymicname, Birthday);


CREATE TABLE Services
(ID_service SERIAL PRIMARY KEY,
Service_name VARCHAR(200) NOT NULL,
Price MONEY NOT NULL);


CREATE TABLE CarWashServices
(ID_car_wash INTEGER,
ID_service INTEGER);

ALTER TABLE CarWashServices
ADD CONSTRAINT PK_CarWashServices PRIMARY KEY (ID_car_wash, ID_service);


CREATE TABLE AutoCosmetics
(ID_cosmetic SERIAL PRIMARY KEY,
Cosmetic_name VARCHAR(200) NOT NULL UNIQUE,
Price MONEY NOT NULL);


CREATE TABLE CosmeticsForServices
(ID_service INTEGER,
ID_cosmetic INTEGER,
Amount INTEGER NOT NULL,
Cosmetics_cost MONEY NOT NULL);

ALTER TABLE CosmeticsForServices
ADD CONSTRAINT PK_CosmeticsForServices PRIMARY KEY (ID_service, ID_cosmetic);

ALTER TABLE CosmeticsForServices
ADD CONSTRAINT CH_CosmeticsForServicesAmount CHECK (Amount >= 0);


CREATE TABLE Warehouses
(ID_car_wash INTEGER,
Warehouse_name VARCHAR(200) NOT NULL);

ALTER TABLE Warehouses
ADD CONSTRAINT PK_Warehouses PRIMARY KEY (ID_car_wash);


CREATE TABLE CosmeticsInWarehouses
(ID_cosmetic INTEGER,
ID_car_wash INTEGER,
Amount INTEGER NOT NULL);

ALTER TABLE CosmeticsInWarehouses
ADD CONSTRAINT PK_CosmeticsInWarehouses PRIMARY KEY (ID_cosmetic, ID_car_wash);

ALTER TABLE CosmeticsInWarehouses
ADD CONSTRAINT CH_CosmeticsInWarehousesAmount CHECK (Amount >= 0);


CREATE TABLE Clients
(ID_Client SERIAL PRIMARY KEY,
Surname VARCHAR(200) NOT NULL,
Client_name VARCHAR(150) NOT NULL,
Patronymicname VARCHAR(200),
Birthday DATE NOT NULL,
Phone_number CHAR(11) NOT NULL UNIQUE,
Personal_discount INTEGER);

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsSurname CHECK (Surname ~ '^[а-яА-ЯёЁ-]+$' OR Surname  ~ '^[a-zA-Z-]+$');

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsName CHECK (Client_name ~ '^[а-яА-ЯёЁ-]+$' OR Client_name ~ '^[a-zA-Z-]+$');

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsPatronymicname CHECK (Patronymicname ~ '^[а-яА-ЯёЁ]+$' OR Patronymicname ~ '^[a-zA-Z]+$');

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsBirthday CHECK (Birthday >= (CURRENT_DATE - INTERVAL '100 years'));

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsPhoneNum CHECK (Phone_number ~ '^[0-9]+$' AND Phone_number LIKE '8%');

ALTER TABLE Clients
ADD CONSTRAINT CH_ClientsPersonalDiscount CHECK (Personal_discount IS NULL OR Personal_discount BETWEEN 0 AND 50);

ALTER TABLE Clients
ADD CONSTRAINT U_ClientFullNameAndBirthday UNIQUE(Surname, Client_name, Patronymicname, Birthday);


CREATE TABLE Countries
(ID_country SERIAL PRIMARY KEY,
Country_name VARCHAR(100) NOT NULL UNIQUE);

ALTER TABLE Countries
ADD CONSTRAINT CH_CountriesName CHECK (Country_name ~ '^[а-яА-ЯёЁ\\s-]+$' OR Country_name  ~ '^[a-zA-Z\\s-]+$');


CREATE TABLE AutoBrands
(ID_brand SERIAL PRIMARY KEY,
Brand_name VARCHAR(200) NOT NULL UNIQUE,
ID_country INTEGER);

ALTER TABLE AutoBrands
ADD CONSTRAINT CH_AutoBrandsName CHECK (Brand_name ~ '^[а-яА-ЯёЁ\\s-]+$' OR Brand_name  ~ '^[a-zA-Z\\s-]+$');


CREATE TABLE DrivingCategories
(ID_category SERIAL PRIMARY KEY,
Category_name VARCHAR(3) NOT NULL UNIQUE);

ALTER TABLE DrivingCategories
ADD CONSTRAINT CH_DrivingCategoriesName CHECK (Category_name ~ '^[A-ETmb1]+$');


CREATE TABLE AutoModels
(ID_model SERIAL PRIMARY KEY,
ID_brand INTEGER NOT NULL,
Model_name VARCHAR(200) NOT NULL,
ID_category INTEGER NOT NULL);

ALTER TABLE AutoModels
ADD CONSTRAINT U_AutoModels UNIQUE (ID_brand, Model_name);


CREATE TABLE RegionsCodes
(Region_code VARCHAR(3) PRIMARY KEY,
Region_name VARCHAR(200) NOT NULL);

ALTER TABLE RegionsCodes
ADD CONSTRAINT CH_RegionsCodesCode CHECK (Region_code ~ '^[0-9]+$');

ALTER TABLE RegionsCodes
ADD CONSTRAINT CH_RegionsCodesName CHECK (Region_name ~ '^[а-яА-ЯёЁ\\s-]+$' OR Region_name ~ '^[a-zA-Z\\s-]+$');


CREATE TABLE Cars
(ID_car SERIAL PRIMARY KEY,
ID_model INTEGER NOT NULL,
Num CHAR(6) NOT NULL,
Region_code VARCHAR(3) NOT NULL);

ALTER TABLE Cars
ADD CONSTRAINT СH_CarsNum CHECK (Num ~ '^[АВЕКМНОРСТУХ]{1}[0-9]{3}[АВЕКМНОРСТУХ]{2}$');

ALTER TABLE Cars
ADD CONSTRAINT U_CarsFullNum UNIQUE (Num, Region_code);


CREATE TABLE ClientsCars
(ID_client INTEGER,
ID_car INTEGER);

ALTER TABLE ClientsCars
ADD CONSTRAINT PK_ClientsCars PRIMARY KEY (ID_client, ID_car);
 

CREATE TABLE WeatherTypes
(ID_weather_type SERIAL PRIMARY KEY,
Weather_type_name VARCHAR(200) NOT NULL UNIQUE);

ALTER TABLE WeatherTypes
ADD CONSTRAINT CH_WeatherTypesName CHECK (Weather_type_name ~ '^[а-яА-ЯёЁ\\s-]+$' OR Weather_type_name  ~ '^[a-zA-Z\\s-]+$');


CREATE TABLE Seasons
(ID_season SERIAL PRIMARY KEY,
Season_name VARCHAR(6) NOT NULL UNIQUE);

ALTER TABLE Seasons
ADD CONSTRAINT CH_SeasonsName CHECK (Season_name ~ '^[а-яА-ЯёЁ]+$' OR Season_name  ~ '^[a-zA-Z]+$');
 

CREATE TABLE Promotions
(ID_promotion SERIAL PRIMARY KEY,
Promotion_name VARCHAR(200) NOT NULL,
ID_season INTEGER,
ID_weather_type INTEGER);


CREATE TABLE Discounts
(ID_discount SERIAL PRIMARY KEY,
ID_promotion INTEGER NOT NULL,
Discount_persentage SMALLINT,
Discount_amount MONEY,
Description TEXT);


ALTER TABLE Discounts
ADD CONSTRAINT CH_DiscountsPersentageAndAmount CHECK 
(Discount_persentage IS NOT NULL AND (Discount_persentage BETWEEN 0 AND 99) 
AND Discount_amount IS NULL OR Discount_persentage IS NULL AND Discount_amount IS NOT NULL);


CREATE TABLE Orders
(Order_num INTEGER PRIMARY KEY,
ID_box INTEGER NOT NULL,
Start_date TIMESTAMP NOT NULL,
Finish_date TIMESTAMP NOT NULL,
Total_cost MONEY NOT NULL,
ID_car INTEGER NOT NULL,
ID_client INTEGER NOT NULL,
ID_employee INTEGER NOT NULL,
ID_promotion INTEGER);

ALTER TABLE Orders
ADD CONSTRAINT CH_OrdersNum CHECK (Order_num > 0);

ALTER TABLE Orders
ADD CONSTRAINT CH_OrdersDates CHECK (Finish_date > Start_date);


CREATE TABLE ServicesInOrders
(Order_num INTEGER,
ID_service INTEGER);

ALTER TABLE ServicesInOrders
ADD CONSTRAINT PK_ServicesInOrders PRIMARY KEY (Order_num, ID_service);


CREATE TABLE Statuses
(ID_status SERIAL PRIMARY KEY,
Status_name VARCHAR(20) NOT NULL UNIQUE);

ALTER TABLE Statuses
ADD CONSTRAINT CH_StatusesName CHECK (Status_name ~ '^[а-яА-ЯёЁ\\s-]+$' OR Status_name ~ '^[a-zA-Z\\s-]+$');


CREATE TABLE Complaints
(ID_complaint SERIAL PRIMARY KEY,
Order_num INTEGER NOT NULL,
Registration_date TIMESTAMP NOT NULL,
Complaint_text TEXT NOT NULL,
ID_status INTEGER NOT NULL);

ALTER TABLE Complaints
ADD CONSTRAINT U_Complaints UNIQUE (Order_num, Registration_date);

ALTER TABLE Warehouses
ADD CONSTRAINT FK_WarehousesID_car_wash FOREIGN KEY (ID_car_wash)
REFERENCES CarWashes (ID_car_wash)
ON DELETE CASCADE;


ALTER TABLE Boxes
ADD CONSTRAINT FK_BoxesID_car_wash FOREIGN KEY (ID_car_wash)
REFERENCES CarWashes (ID_car_wash)
ON DELETE CASCADE;


ALTER TABLE Employees
ADD CONSTRAINT FK_EmployeesID_car_wash FOREIGN KEY (ID_car_wash)
REFERENCES CarWashes (ID_car_wash)
ON DELETE CASCADE;

ALTER TABLE Employees
ADD CONSTRAINT FK_EmployeesID_box FOREIGN KEY (ID_box)
REFERENCES Boxes (ID_box)
ON DELETE CASCADE;


ALTER TABLE CarWashServices
ADD CONSTRAINT FK_CarWashServicesID_car_wash FOREIGN KEY (ID_car_wash)
REFERENCES CarWashes (ID_car_wash)
ON DELETE CASCADE;

ALTER TABLE CarWashServices
ADD CONSTRAINT FK_CarWashServicesID_service FOREIGN KEY (ID_service)
REFERENCES Services (ID_service)
ON DELETE CASCADE;


ALTER TABLE CosmeticsForServices
ADD CONSTRAINT FK_CosmeticsForServicesID_service FOREIGN KEY (ID_service)
REFERENCES Services (ID_service)
ON DELETE CASCADE;

ALTER TABLE CosmeticsForServices
ADD CONSTRAINT FK_CosmeticsForServicesID_cosmetic FOREIGN KEY (ID_cosmetic)
REFERENCES AutoCosmetics (ID_cosmetic)
ON DELETE CASCADE;


ALTER TABLE CosmeticsInWarehouses
ADD CONSTRAINT FK_CosmeticsInWarehousesID_cosmetic FOREIGN KEY (ID_cosmetic)
REFERENCES AutoCosmetics (ID_cosmetic)
ON DELETE CASCADE;

ALTER TABLE CosmeticsInWarehouses
ADD CONSTRAINT FK_CosmeticsInWarehousesID_car_wash FOREIGN KEY (ID_car_wash)
REFERENCES Warehouses (ID_car_wash)
ON DELETE CASCADE;


ALTER TABLE AutoBrands
ADD CONSTRAINT FK_AutoBrandsID_country FOREIGN KEY (ID_country)
REFERENCES Countries (ID_country)
ON DELETE CASCADE;

ALTER TABLE AutoModels
ADD CONSTRAINT FK_AutoModelsID_brand FOREIGN KEY (ID_brand)
REFERENCES AutoBrands (ID_brand)
ON DELETE CASCADE;

ALTER TABLE AutoModels
ADD CONSTRAINT FK_AutoModelsID_category FOREIGN KEY (ID_category)
REFERENCES DrivingCategories (ID_category)
ON DELETE CASCADE;


ALTER TABLE Cars
ADD CONSTRAINT FK_CarsID_model FOREIGN KEY (ID_model)
REFERENCES AutoModels (ID_model)
ON DELETE CASCADE;

ALTER TABLE Cars
ADD CONSTRAINT FK_CarsRegion_code FOREIGN KEY (Region_code)
REFERENCES RegionsCodes (Region_code)
ON DELETE CASCADE;


ALTER TABLE ClientsCars
ADD CONSTRAINT FK_ClientsCarsCar FOREIGN KEY (ID_car)
REFERENCES Cars (ID_car)
ON DELETE CASCADE;

ALTER TABLE ClientsCars
ADD CONSTRAINT FK_ClientsCarsClient FOREIGN KEY (ID_client)
REFERENCES Clients (ID_client)
ON DELETE CASCADE;


ALTER TABLE Promotions
ADD CONSTRAINT FK_PromotionsSeason FOREIGN KEY (ID_season)
REFERENCES Seasons (ID_season)
ON DELETE CASCADE;

ALTER TABLE Promotions
ADD CONSTRAINT FK_PromotionsID_weather_type FOREIGN KEY (ID_weather_type)
REFERENCES WeatherTypes (ID_weather_type)
ON DELETE CASCADE;


ALTER TABLE Discounts
ADD CONSTRAINT FK_DiscountsID_promotion FOREIGN KEY (ID_promotion)
REFERENCES Promotions (ID_promotion)
ON DELETE CASCADE;


ALTER TABLE Orders
ADD CONSTRAINT FK_OrdersID_promotion FOREIGN KEY (ID_promotion)
REFERENCES Promotions (ID_promotion)
ON DELETE CASCADE;

ALTER TABLE Orders
ADD CONSTRAINT FK_OrdersID_employee FOREIGN KEY (ID_employee)
REFERENCES Employees (ID_employee)
ON DELETE CASCADE;

ALTER TABLE Orders
ADD CONSTRAINT FK_OrdersID_box FOREIGN KEY (ID_box)
REFERENCES Boxes (ID_box)
ON DELETE CASCADE;

ALTER TABLE Orders
ADD CONSTRAINT FK_OrdersClientsCars FOREIGN KEY (ID_car, ID_client)
REFERENCES ClientsCars (ID_car, ID_client)
ON DELETE CASCADE;


ALTER TABLE ServicesInOrders
ADD CONSTRAINT FK_ServicesInOrdersOrder_num FOREIGN KEY (Order_num)
REFERENCES Orders (Order_num)
ON DELETE CASCADE;

ALTER TABLE ServicesInOrders
ADD CONSTRAINT FK_ServicesInOrdersID_service FOREIGN KEY (ID_service)
REFERENCES Services (ID_service)
ON DELETE CASCADE;


ALTER TABLE Complaints
ADD CONSTRAINT FK_ComplaintsID_status FOREIGN KEY (ID_status)
REFERENCES Statuses (ID_status)
ON DELETE CASCADE;

ALTER TABLE Complaints
ADD CONSTRAINT FK_ComplaintsOrder_num FOREIGN KEY (Order_num)
REFERENCES Orders (Order_num)
ON DELETE CASCADE;
