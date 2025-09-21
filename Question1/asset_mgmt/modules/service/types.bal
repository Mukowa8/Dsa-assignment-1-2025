// modules/service/types.bal

type Component record {
    string id;
    string name;
};

type Schedule record {
    string id;
    string type;
    string nextDueDate;
};

type Task record {
    string id;
    string description;
    string status;
};

type WorkOrder record {
    string id;
    string description;
    string status;
    Task[] tasks = [];
};

type Asset record {
    string assetTag;
    string name;
    string faculty;
    string department;
    string acquiredDate;
    string status;
    Component[] components = [];
    Schedule[] schedules = [];
    WorkOrder[] workOrders = [];
};
