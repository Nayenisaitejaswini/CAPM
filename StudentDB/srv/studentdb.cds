using {com.satinfotech.studentdb as db} from '../db/schema';

service StudentDB {
    entity Student as projection on db.Student;
    entity Gender as projection on db.Gender;
    entity courses as projection on db.courses;
}

annotate StudentDB.Student with @odata.draft.enabled;
annotate StudentDB.courses with @odata.draft.enabled;

annotate StudentDB.Student with {
    first_name   @assert.format : '^[a-zA-Z]{2,}$';
    last_name    @assert.format: '^[a-zA-Z]{2,}$';
    email_id     @assert.format : '^[a-zA-Z0-9,_%+-]+@[a-zA-Z0-9,-]+\.[a-zA-Z]{2,}$';
    pan_number   @assert.format : '^[A-Z]{5}[0-9]{4}[A-Z]$';

}

annotate StudentDB.courses with @(
    UI.LineItem:[
        {
            $Type :'UI.DataField',
            Value: code
        },
        {
            $Type :'UI.DataField',
            Value: description
        }
    ],
    UI.FieldGroup #CourseInformation: {
        $Type : 'UI.FieldGroupType',
        Data: [
            {
                Value: code,

            },
            {
                Value: description,
            }
        ],
    },
    UI.Facets: [
        {
            $Type:'UI.ReferenceFacet',
            ID:'StudentInfoFacet',
            Label:'Student Information',
            Target: '@UI.FieldGroup#CourseInformation',
        },
    ],

 ) ;

annotate StudentDB.Gender with @(
    UI.LineItem:[
        {
            
            $Type: 'UI.DataField',
            Value: code
        },
        {
            $Type: 'UI.DataField',
            Value: Description
        },
    ]
);


annotate StudentDB.Student with @(
    UI.LineItem: [
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type : 'UI.DataField',
            Value: student_id
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type : 'UI.DataField',
            Label: 'Gender',
            Value: gender
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type : 'UI.DataField',
            Value: first_name
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type: 'UI.DataField',
            Value: last_name
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type: 'UI.DataField',
            Value: email_id
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type: 'UI.DataField',
            Value: pan_number
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            $Type: 'UI.DataField',
            Value: dob
        },
        {
            ![@HTML5.CssDefaults]: { width: '6rem' },
            Value: course_code
        },
        {
            Value : is_alumni
        }
    ],
        UI.SelectionFields: [ first_name, last_name, email_id, pan_number]
    
);

annotate StudentDB.Student with @(
    UI.FieldGroup #StudentInformation: {
        $Type : 'UI.DataField',
        Data: [
            {
                $Type : 'UI.DataField',
                Value: student_id,

            },
            {
                $Type : 'UI.DataField',
                Label: 'Gender',
                Value: gender,
            },
             {
                $Type : 'UI.DataField',
                Value: first_name,

            },
             {
                $Type : 'UI.DataField',
                Value: last_name,

            },
             {
                $Type : 'UI.DataField',
                Value: email_id,
            },
             {
                $Type : 'UI.DataField',
                Value: pan_number,
            },
             {
                $Type : 'UI.DataField',
                Value: dob,
            },
            {
                $Type:'UI.DataField',
                Label:'Course',
                Value:course_code
            }
        ],
    },
    UI.Facets: [
        {
            $Type:'UI.ReferenceFacet',
            ID:'StudentInfoFacet',
            Label:'Student Information',
            Target: '@UI.FieldGroup#StudentInformation',
        },
    ],
);

annotate StudentDB.Student with {
    gender @(
        Common.ValueListWithFixedValues: true,
        Common.ValueList:{
            Label:'Gender',
            CollectionPath:'Gender',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty:gender_code,
                    ValueListProperty:'code'
                },
                {
                    $Type: 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'description'
                }
            ]
        }
    );
    course @(
        Common.ValueListWithFixedValues: true,
        Common.ValueList: {
            Label: 'Course',
            CollectionPath: 'courses',
            Parameters: [
                {
                    $Type: 'Common.ValueListParameterInOut',
                    LocalDataProperty: course_code,
                    ValueListProperty: 'code'
                },
                {
                    $Type: 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'description'
                }
            ]
        }
    );
};



