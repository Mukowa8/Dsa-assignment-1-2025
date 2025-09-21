import ballerina/grpc;

listener grpc:Listener ep = new (9090);
Car[] car_data = [];
Users[] users_data = [];
Cart[] carts_data = [];

@grpc:Descriptor {value: HELLOWORLD_DESC}
service "CarRental" on ep {

    remote function addCars(Car value) returns CarMessage|error {
        car_data.push(value);
        // Return success message
        return {message: "Product added successfully:"};
    }

    remote function createUser(Users value) returns UserCreatedMessage|error {
        // Add the new user to the users_data array
        users_data.push(value);
        // Return success message
        return {message: "User created successfully"};
    }

    remote function updateCar(Car value) returns CarMessage|error {
        // Loop through the cars_data array to find the product to update
        Car[] cars = car_data;
        foreach var car in cars {

            // If the cars plate number matches, update the product details
            if car.plateNo == value.plateNo {
                car.prize = value.prize;
                car.status = value.status;
                // Return success message
                return {message: "Product updated successfully"};
            }
        }
        // If product is not found, return an error
        return error("Product not found");

    }

    remote function removeCar(string value) returns CarMessage|error {
        Car? removedCar = null;
        // Loop through the products_data array to find the product to delete
        foreach Car car in car_data {
            int i = 0;
            // If SKU matches, remove the product
            if car.plateNo == value {
                removedCar = car_data.remove(i);
            }
            i = i + 1;
        }
        // If product was successfully removed, return success message
        if removedCar != null {
            return {
                message: "Product deleted successfully"
            };
        }
        else {
            // If product is not found, return an error
            return error("Product not found");
        }

    }

    remote function listAvailableCars() returns Car|error {
        foreach Car car in car_data {
            if car.status == AVAILABLE {
                return car;
            }
        }
        return error("No cars are available");
    }

    remote function GetProduct(string value) returns Car|error {
        foreach Car car in car_data {
            if car.plateNo == value {
                return car;
            }
        }
        return error("Car not found");
    }

    remote function addToCart(Cart value) returns CartMessage|error {
        // Add the product to the cart_data array
        carts_data.push(value);
        // Return success message
        return {message: "Product added to cart successfully"};
    }

    remote function placeOrder(PlaceOrder value) returns CartMessage|error {
        return {message: "Order placed successfully"};
    }
}
