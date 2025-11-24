using CatalogService as service from '../../srv/cat-service';
annotate service.ProductCollection with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ProductID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Name',
                Value : ProductName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : ProductDescription,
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
            Label : 'ID',
            Value : ProductID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Name',
            Value : ProductName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : ProductDescription,
        },
    ],
);

