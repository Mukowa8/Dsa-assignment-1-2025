// modules/service/service.bal

import ballerina/http;

final map<Asset> assetDB = {};

service /assets on new http:Listener(9090) {

    resource function post create(@http:Payload Asset asset) returns Asset {
        assetDB[asset.assetTag] = asset;
        return asset;
    }

    resource function get list() returns Asset[] {
        Asset[] result = [];
        foreach string k in assetDB.keys() {
            Asset? maybe = assetDB[k];
            if maybe is Asset {
                result.push(maybe);
            }
        }
        return result;
    }

    resource function get getAsset/[string tag]() returns Asset|error {
        Asset? found = assetDB[tag];
        if found is Asset {
            return found;
        }
        return error("Asset not found");
    }

    resource function put update/[string tag](@http:Payload Asset updated) returns Asset|error {
        if assetDB.hasKey(tag) {
            assetDB[tag] = updated;
            return updated;
        }
        return error("Asset not found");
    }

    resource function delete remove/[string tag]() returns string {
        if assetDB.hasKey(tag) {
            _ = assetDB.remove(tag);
            return "Asset removed";
        }
        return "Asset not found";
    }

    resource function post addComponent/[string tag](@http:Payload Component c) returns Asset|error {
        Asset? found = assetDB[tag];
        if found is Asset {
            Asset copy = { ...found }; 
            copy.components.push(c);
            assetDB[tag] = copy;
            return copy;
        }
        return error("Asset not found");
    }

    resource function post addSchedule/[string tag](@http:Payload Schedule s) returns Asset|error {
        Asset? found = assetDB[tag];
        if found is Asset {
            Asset copy = { ...found }; 
            copy.schedules.push(s);
            assetDB[tag] = copy;
            return copy;
        }
        return error("Asset not found");
    }

    resource function post addWorkOrder/[string tag](@http:Payload WorkOrder w) returns Asset|error {
        Asset? found = assetDB[tag];
        if found is Asset {
            Asset copy = { ...found }; 
            copy.workOrders.push(w);
            assetDB[tag] = copy;
            return copy;
        }
        return error("Asset not found");
    }

    resource function get overdue() returns Asset[] {
        string today = "2025-09-20";
        Asset[] result = [];
        foreach string k in assetDB.keys() {
            Asset? maybe = assetDB[k];
            if maybe is Asset {
                foreach var s in maybe.schedules {
                    if s.nextDueDate < today {
                        result.push(maybe);
                        break;
                    }
                }
            }
        }
        return result;
    }

    resource function get byFaculty/[string faculty]() returns Asset[] {
        Asset[] result = [];
        foreach string k in assetDB.keys() {
            Asset? maybe = assetDB[k];
            if maybe is Asset && maybe.faculty == faculty {
                result.push(maybe);
            }
        }
        return result;
    }
}