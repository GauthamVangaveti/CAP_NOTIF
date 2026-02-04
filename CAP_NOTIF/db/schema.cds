using { cuid, managed } from '@sap/cds/common';

namespace ap.notification;

entity MaintainanceItem : cuid, managed {
    s4Id: String(50);
    ProblemDescription : String (5000);
}
