using cap.demo as cd from '../db/Employee';

@path: 'Service'
service EmployeeSerive {
    @odata.draft.enabled
    entity EmployeeS as projection on cd.employee;

//entity branchS as projection on cd.branch;

}

annotate EmployeeSerive.EmployeeS with @( // design level annotations
    UI    : {
        LineItem           : [
            {
                $Type: 'UI.DataField',
                Value: ID,
            },
            {
                $Type: 'UI.DataField',
                Value: NAME,
            },
            {
                $Type: 'UI.DataField',
                Value: DESIGNATION,
            },

        ],
        FieldGroup #empdata: {
            $Type: 'UI.fieldgrouptype',
            Data : [
                {
                    $Type: 'UI.DataField',
                    Value: ID,
                },
                {
                    $Type: 'UI.DataField',
                    Value: NAME,
                },
                {
                    $Type: 'UI.DataField',
                    Value: DESIGNATION,
                }
            ]
        }
    },

    Facets: [
        {
            $Type : 'UI.referencefacet',
            Target: 'UI.fieldgroup#empdata',
            Label : 'Identification',
            ID    : 'ID'

        },
        {
            $Type : 'UI.referencefacet',
            Target: 'UI.fieldgroup#empdata',
            Label : 'Name',
            ID    : 'ID'

        },
        {
            $Type : 'UI.referencefacet',
            Target: 'UI.fieldgroup#empdata',
            Label : 'Designation',
            ID    : 'ID'

        }
    ]
)

{
    ID          @title               : 'Identification'
                @UI.CriticalityLabels: 'Identification of Employee';
    NAME        @title: 'Name';
    DESIGNATION @title: 'Designation'
}

//{
//    fieldgroup #empdata
//}
