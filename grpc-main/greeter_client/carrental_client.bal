import ballerina/io;

CarRentalClient ep = check new ("http://localhost:9090");

public function main() returns error? {

    // Continuously display the menu and prompt for user input
    while true {
        // Print the shopping system menu
        io:println("\n--- Online Shopping System ---");
        io:println("1. Add new car");
        io:println("2. Create User");
        io:println("3. Update Product");
        io:println("4. Delete Product");
        io:println("5. Get all available cars");
        io:println("6. Search for car");
        io:println("7. Add to cart");
        io:println("8. Place Resrvation");
        io:println("9. Exit");

        // Read user input and convert to integer to choose an option
        int choice = check int:fromString(io:readln());

        // Match the user's choice and perform the corresponding operation
        match choice {
            1 => {
                io:println("Enter Car's make: ");
                string make = io:readln();
                string plateNo = io:readln("Enter the plate Number: ");
                string model = io:readln("Car model:");
                float prize = check float:fromString(io:readln("Enter the car Price:"));
                int year = check int:fromString(io:readln("Enter the year: "));
                int mileage = check int:fromString(io:readln("Car mileage: "));
                string status = io:readln("Car Status AVAILBLEE/UNAVAILABLE:");

                // Create a new product object with the provided details
                Car newCar = {
                    make: make,
                    plateNo: plateNo,
                    model: model,

                    prize: prize,
                    year: year,
                    mileage: mileage,
                    status: <Status>status
                };
                // Car addCarsRequest = {make: "ballerina", model: "ballerina", year: 1, prize: 1, mileage: 1, plateNo: "ballerina", status: "AVAILABLE"};
                CarMessage addCarsResponse = check ep->addCars(newCar);
                io:println("Response: ", addCarsResponse);

                //Car addCarsRequest = {make: "ballerina", model: "ballerina", year: 1, prize: 1, mileage: 1, plateNo: "ballerina", status: "AVAILABLE"};
                //CarMessage addCarsResponse = check ep->addCars(addCarsRequest);
                // io:println(addCarsResponse);
            }
            2 => {
                io:println("Enter User ID to Create:");
                string userId = io:readln();
                string name = io:readln();
                string role = io:readln();

                // Create a new Users object and call the createUsers service

                Users newUser = {id: userId, name: "", role: role};
                // Users createUserRequest = {name: "Mimie", id: userId, role: "customer"};
                UserCreatedMessage createUserResponse = check ep->createUser(newUser);
                io:println(createUserResponse);

                //Users createUserRequest = {name: "ballerina", id: "ballerina", role: "ballerina"};
                //UserCreatedMessage createUserResponse = check ep->createUser(createUserRequest);
                //io:println(createUserResponse);
            }
            3 => {
                io:println("Enter car's plate number to Update:");
                string plateNo = io:readln();
                string make = io:readln();
                string model = io:readln();
                float prize = check float:fromString(io:readln());
                string status = io:readln();
                int mileage = check int:fromString(io:readln());
                int year = check int:fromString(io:readln());

                // Create an updated product object
                Car updatedProduct = {
                    make: make,
                    model: model,
                    prize: prize,
                    mileage: mileage,
                    year: year,
                    status: <Status>status,
                    plateNo: plateNo
                };
                //call th update function and print th responce
                CarMessage updateCarResponse = check ep->updateCar(updatedProduct);
                io:println(updateCarResponse);

                // Car updateCarRequest = {make: "ballerina", model: "ballerina", year: 1, prize: 1, mileage: 1, plateNo: "ballerina", status: "AVAILABLE"};
                // CarMessage updateCarResponse = check ep->updateCar(updateCarRequest);
                // io:println(updateCarResponse);
            }
            4 => {
                io:println("Enter plate number to Delete:");
                string plateNo = io:readln();

                CarMessage removeCarResponse = check ep->removeCar(plateNo);
                io:println("Response: ", removeCarResponse);

                // string removeCarRequest = "ballerina";
                //CarMessage removeCarResponse = check ep->removeCar(removeCarRequest);
                //io:println(removeCarResponse);
            }
            5 => {
                // ListProductReesponse listAvailableCarsResponse = check ep->listAvailableCars();
                //io:println( listAvailableCarsResponse);

                ListProductReesponse listAvailableCarsResponse = check ep->listAvailableCars();
                io:println(listAvailableCarsResponse);
            }
            6 => {
                io:println("Enter plate number to Retrieve:");
                string plateNo = io:readln();

                // string getProductRequest = "ballerina";
                Car getProductResponse = check ep->GetProduct(plateNo);
                io:println("Car details: ", getProductResponse);

                //string getProductRequest = "ballerina";
                //Car getProductResponse = check ep->GetProduct(getProductRequest);
                //io:println(getProductResponse);
            }
            7 => {
                io:println("Enter plate number to Add to Cart:");
                string plateNo = io:readln();
                string id = io:readln("Enter ID: ");
                string startDate = io:readln("Start date: ");
                string endDate = io:readln("End Date: ");

                Cart addToCartRequest = {plateNo: plateNo, id: id, startDate: [2025, 0.0510], endDate: [2025, 20]};
                CartMessage addToCartResponse = check ep->addToCart(addToCartRequest);
                io:println("Response: ", addToCartResponse);

                // Cart addToCartRequest = {platNo: "ballerina", id: "ballerina", startDate: [1659688553, 0.310073000d], endDate: [1659688553, 0.310073000d]};
                //CartMessage addToCartResponse = check ep->addToCart(addToCartRequest);
                //io:println(addToCartResponse);
            }
            8 => {
                io:println("Enter Order ID to Place:");
                string userId = io:readln();

                PlaceOrder placeOrderRequest = {message: "ballerina"};
                CartMessage placeOrderResponse = check ep->placeOrder(placeOrderRequest);
                io:println("Order status: ", placeOrderResponse);

                //PlaceOrder placeOrderRequest = {message: "ballerina"};
                //CartMessage placeOrderResponse = check ep->placeOrder(placeOrderRequest);
                //io:println(placeOrderResponse);
            }
            9 => {
                io:println("Exiting...");
                break;
            }
            _ => {
                io:println("Invalid choice! Please try again.");
            }
        }
    }
};
