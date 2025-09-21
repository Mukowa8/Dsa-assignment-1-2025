import ballerina/grpc;
import ballerina/protobuf;
import ballerina/protobuf.types.empty;
import ballerina/protobuf.types.wrappers;

public const string HELLOWORLD_DESC = "0A1068656C6C6F776F726C642E70726F746F120A68656C6C6F776F726C641A1E676F6F676C652F70726F746F6275662F77726170706572732E70726F746F1A1B676F6F676C652F70726F746F6275662F656D7074792E70726F746F22B9010A0343617212120A046D616B6518012001280952046D616B6512140A056D6F64656C18022001280952056D6F64656C12120A047965617218032001280552047965617212140A057072697A6518042001280252057072697A6512180A076D696C6561676518052001280552076D696C6561676512180A07706C6174654E6F1806200128095207706C6174654E6F122A0A0673746174757318072001280E32122E68656C6C6F776F726C642E537461747573520673746174757322260A0A4361724D65737361676512180A076D65737361676518012001280952076D657373616765223F0A05557365727312120A046E616D6518012001280952046E616D65120E0A0269641802200128095202696412120A04726F6C651803200128095204726F6C65222E0A1255736572437265617465644D65737361676512180A076D65737361676518012001280952076D657373616765222E0A044361727412160A06706C61744E6F1801200128095206706C61744E6F120E0A0269641802200128095202696422270A0B436172744D65737361676512180A076D65737361676518012001280952076D65737361676522260A0A506C6163654F7264657212180A076D65737361676518012001280952076D65737361676522430A144C69737450726F6475637452656573706F6E7365122B0A0870726F647563747318012003280B320F2E68656C6C6F776F726C642E436172520870726F64756374732A270A06537461747573120D0A09415641494C41424C451000120E0A0A554E5641494C41424C45100132FC030A0943617252656E74616C12320A0761646443617273120F2E68656C6C6F776F726C642E4361721A162E68656C6C6F776F726C642E4361724D657373616765123F0A0A6372656174655573657212112E68656C6C6F776F726C642E55736572731A1E2E68656C6C6F776F726C642E55736572437265617465644D65737361676512340A09757064617465436172120F2E68656C6C6F776F726C642E4361721A162E68656C6C6F776F726C642E4361724D65737361676512410A0972656D6F7665436172121C2E676F6F676C652E70726F746F6275662E537472696E6756616C75651A162E68656C6C6F776F726C642E4361724D657373616765124D0A116C697374417661696C61626C654361727312162E676F6F676C652E70726F746F6275662E456D7074791A202E68656C6C6F776F726C642E4C69737450726F6475637452656573706F6E7365123B0A0A47657450726F64756374121C2E676F6F676C652E70726F746F6275662E537472696E6756616C75651A0F2E68656C6C6F776F726C642E43617212360A09616464546F4361727412102E68656C6C6F776F726C642E436172741A172E68656C6C6F776F726C642E436172744D657373616765123D0A0A706C6163654F7264657212162E68656C6C6F776F726C642E506C6163654F726465721A172E68656C6C6F776F726C642E436172744D657373616765620670726F746F33";

public isolated client class CarRentalClient {
    *grpc:AbstractClientEndpoint;

    private final grpc:Client grpcClient;

    public isolated function init(string url, *grpc:ClientConfiguration config) returns grpc:Error? {
        self.grpcClient = check new (url, config);
        check self.grpcClient.initStub(self, HELLOWORLD_DESC);
    }

    isolated remote function addCars(Car|ContextCar req) returns CarMessage|grpc:Error {
        map<string|string[]> headers = {};
        Car message;
        if req is ContextCar {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/addCars", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <CarMessage>result;
    }

    isolated remote function addCarsContext(Car|ContextCar req) returns ContextCarMessage|grpc:Error {
        map<string|string[]> headers = {};
        Car message;
        if req is ContextCar {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/addCars", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <CarMessage>result, headers: respHeaders};
    }

    isolated remote function createUser(Users|ContextUsers req) returns UserCreatedMessage|grpc:Error {
        map<string|string[]> headers = {};
        Users message;
        if req is ContextUsers {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/createUser", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <UserCreatedMessage>result;
    }

    isolated remote function createUserContext(Users|ContextUsers req) returns ContextUserCreatedMessage|grpc:Error {
        map<string|string[]> headers = {};
        Users message;
        if req is ContextUsers {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/createUser", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <UserCreatedMessage>result, headers: respHeaders};
    }

    isolated remote function updateCar(Car|ContextCar req) returns CarMessage|grpc:Error {
        map<string|string[]> headers = {};
        Car message;
        if req is ContextCar {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/updateCar", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <CarMessage>result;
    }

    isolated remote function updateCarContext(Car|ContextCar req) returns ContextCarMessage|grpc:Error {
        map<string|string[]> headers = {};
        Car message;
        if req is ContextCar {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/updateCar", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <CarMessage>result, headers: respHeaders};
    }

    isolated remote function removeCar(string|wrappers:ContextString req) returns CarMessage|grpc:Error {
        map<string|string[]> headers = {};
        string message;
        if req is wrappers:ContextString {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/removeCar", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <CarMessage>result;
    }

    isolated remote function removeCarContext(string|wrappers:ContextString req) returns ContextCarMessage|grpc:Error {
        map<string|string[]> headers = {};
        string message;
        if req is wrappers:ContextString {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/removeCar", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <CarMessage>result, headers: respHeaders};
    }

    isolated remote function listAvailableCars() returns ListProductReesponse|grpc:Error {
        empty:Empty message = {};
        map<string|string[]> headers = {};
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/listAvailableCars", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <ListProductReesponse>result;
    }

    isolated remote function listAvailableCarsContext() returns ContextListProductReesponse|grpc:Error {
        empty:Empty message = {};
        map<string|string[]> headers = {};
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/listAvailableCars", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <ListProductReesponse>result, headers: respHeaders};
    }

    isolated remote function GetProduct(string|wrappers:ContextString req) returns Car|grpc:Error {
        map<string|string[]> headers = {};
        string message;
        if req is wrappers:ContextString {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/GetProduct", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <Car>result;
    }

    isolated remote function GetProductContext(string|wrappers:ContextString req) returns ContextCar|grpc:Error {
        map<string|string[]> headers = {};
        string message;
        if req is wrappers:ContextString {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/GetProduct", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <Car>result, headers: respHeaders};
    }

    isolated remote function addToCart(Cart|ContextCart req) returns CartMessage|grpc:Error {
        map<string|string[]> headers = {};
        Cart message;
        if req is ContextCart {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/addToCart", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <CartMessage>result;
    }

    isolated remote function addToCartContext(Cart|ContextCart req) returns ContextCartMessage|grpc:Error {
        map<string|string[]> headers = {};
        Cart message;
        if req is ContextCart {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/addToCart", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <CartMessage>result, headers: respHeaders};
    }

    isolated remote function placeOrder(PlaceOrder|ContextPlaceOrder req) returns CartMessage|grpc:Error {
        map<string|string[]> headers = {};
        PlaceOrder message;
        if req is ContextPlaceOrder {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/placeOrder", message, headers);
        [anydata, map<string|string[]>] [result, _] = payload;
        return <CartMessage>result;
    }

    isolated remote function placeOrderContext(PlaceOrder|ContextPlaceOrder req) returns ContextCartMessage|grpc:Error {
        map<string|string[]> headers = {};
        PlaceOrder message;
        if req is ContextPlaceOrder {
            message = req.content;
            headers = req.headers;
        } else {
            message = req;
        }
        var payload = check self.grpcClient->executeSimpleRPC("helloworld.CarRental/placeOrder", message, headers);
        [anydata, map<string|string[]>] [result, respHeaders] = payload;
        return {content: <CartMessage>result, headers: respHeaders};
    }
}

public isolated client class CarRentalCarCaller {
    private final grpc:Caller caller;

    public isolated function init(grpc:Caller caller) {
        self.caller = caller;
    }

    public isolated function getId() returns int {
        return self.caller.getId();
    }

    isolated remote function sendCar(Car response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendContextCar(ContextCar response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendError(grpc:Error response) returns grpc:Error? {
        return self.caller->sendError(response);
    }

    isolated remote function complete() returns grpc:Error? {
        return self.caller->complete();
    }

    public isolated function isCancelled() returns boolean {
        return self.caller.isCancelled();
    }
}

public isolated client class CarRentalCarMessageCaller {
    private final grpc:Caller caller;

    public isolated function init(grpc:Caller caller) {
        self.caller = caller;
    }

    public isolated function getId() returns int {
        return self.caller.getId();
    }

    isolated remote function sendCarMessage(CarMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendContextCarMessage(ContextCarMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendError(grpc:Error response) returns grpc:Error? {
        return self.caller->sendError(response);
    }

    isolated remote function complete() returns grpc:Error? {
        return self.caller->complete();
    }

    public isolated function isCancelled() returns boolean {
        return self.caller.isCancelled();
    }
}

public isolated client class CarRentalListProductReesponseCaller {
    private final grpc:Caller caller;

    public isolated function init(grpc:Caller caller) {
        self.caller = caller;
    }

    public isolated function getId() returns int {
        return self.caller.getId();
    }

    isolated remote function sendListProductReesponse(ListProductReesponse response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendContextListProductReesponse(ContextListProductReesponse response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendError(grpc:Error response) returns grpc:Error? {
        return self.caller->sendError(response);
    }

    isolated remote function complete() returns grpc:Error? {
        return self.caller->complete();
    }

    public isolated function isCancelled() returns boolean {
        return self.caller.isCancelled();
    }
}

public isolated client class CarRentalCartMessageCaller {
    private final grpc:Caller caller;

    public isolated function init(grpc:Caller caller) {
        self.caller = caller;
    }

    public isolated function getId() returns int {
        return self.caller.getId();
    }

    isolated remote function sendCartMessage(CartMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendContextCartMessage(ContextCartMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendError(grpc:Error response) returns grpc:Error? {
        return self.caller->sendError(response);
    }

    isolated remote function complete() returns grpc:Error? {
        return self.caller->complete();
    }

    public isolated function isCancelled() returns boolean {
        return self.caller.isCancelled();
    }
}

public isolated client class CarRentalUserCreatedMessageCaller {
    private final grpc:Caller caller;

    public isolated function init(grpc:Caller caller) {
        self.caller = caller;
    }

    public isolated function getId() returns int {
        return self.caller.getId();
    }

    isolated remote function sendUserCreatedMessage(UserCreatedMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendContextUserCreatedMessage(ContextUserCreatedMessage response) returns grpc:Error? {
        return self.caller->send(response);
    }

    isolated remote function sendError(grpc:Error response) returns grpc:Error? {
        return self.caller->sendError(response);
    }

    isolated remote function complete() returns grpc:Error? {
        return self.caller->complete();
    }

    public isolated function isCancelled() returns boolean {
        return self.caller.isCancelled();
    }
}

public type ContextListProductReesponse record {|
    ListProductReesponse content;
    map<string|string[]> headers;
|};

public type ContextPlaceOrder record {|
    PlaceOrder content;
    map<string|string[]> headers;
|};

public type ContextCarMessage record {|
    CarMessage content;
    map<string|string[]> headers;
|};

public type ContextCartMessage record {|
    CartMessage content;
    map<string|string[]> headers;
|};

public type ContextCar record {|
    Car content;
    map<string|string[]> headers;
|};

public type ContextUserCreatedMessage record {|
    UserCreatedMessage content;
    map<string|string[]> headers;
|};

public type ContextUsers record {|
    Users content;
    map<string|string[]> headers;
|};

public type ContextCart record {|
    Cart content;
    map<string|string[]> headers;
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type ListProductReesponse record {|
    Car[] products = [];
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type PlaceOrder record {|
    string message = "";
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type CarMessage record {|
    string message = "";
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type CartMessage record {|
    string message = "";
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type Car record {|
    string make = "";
    string model = "";
    int year = 0;
    float prize = 0.0;
    int mileage = 0;
    string plateNo = "";
    Status status = AVAILABLE;
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type UserCreatedMessage record {|
    string message = "";
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type Users record {|
    string name = "";
    string id = "";
    string role = "";
|};

@protobuf:Descriptor {value: HELLOWORLD_DESC}
public type Cart record {|
    string platNo = "";
    string id = "";
|};

public enum Status {
    AVAILABLE, UNVAILABLE
}
