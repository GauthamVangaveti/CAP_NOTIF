using AdminService as service from '../../srv/admin';
annotate service.MaintainanceItem with @(
    odata.draft.enabled: true,
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 's4Id',
                Value : s4Id,
            },
            {
                $Type : 'UI.DataField',
                Label : 'ProblemDescription',
                Value : ProblemDescription,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 's4Id',
            Value : s4Id,
            ![@Common.FieldControl]:#ReadOnly,
        },
        {
            $Type : 'UI.DataField',
            Label : 'ProblemDescription',
            Value : ProblemDescription,
        },
    ],
);

