namespace com.satinfotech.studentdb;
using {managed,cuid } from '@sap/cds/common';

@assert.unique:{
    student_id:[student_id]
}
entity Student: cuid,managed {
    @title : 'Student ID'
    student_id : String(10);
    @title : 'Gender'
    gender:String(1);
    @title : 'First Name'
    first_name : String(40) @mandatory;
    @title : 'Last Name'
    last_name : String(40) @mandatory;
    @title : 'Email ID'
    email_id : String(100) @mandatory;
    @title : 'PAN Number'
    pan_number : String(10);
    @title: 'DOB'
    dob:Date @mandatory;
    @title: 'Age'
    virtual age: Integer @Core.Computed;
    @title:'Course'
    course: Association to courses;
    @title:'Is Alumni'
    is_alumni:Boolean default false;
}

@cdds.persistance.skip
entity Gender {
    @tittle: 'code'
    key code:String(1);
    @title: 'Description'
    Description: String(10);
}

entity courses: managed {
    @title: 'code'
    key code:String(5);
    @title: 'description'
    description: String(40);

}
