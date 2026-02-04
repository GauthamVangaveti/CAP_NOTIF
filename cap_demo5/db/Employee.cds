namespace cap.demo;
 using { cuid, managed } from '@sap/cds/common';
entity employee : cuid, managed {
    key ID : String(30) @title : 'Identification';
    NAME : String(50);
    DESIGNATION : String(100);
   
}
//entity branch : managed {
//   key branchid : String(30);
//}