const cds= require('@sap/cds');
const { elements } = require('@sap/cds/lib/ql/cds.ql-infer');
const { to } = require('@sap/cds/lib/srv/cds-connect');
const { results } = require('@sap/cds/lib/utils/cds-utils');

function calcAge(dob){
    var today=new Date();
    var birthdate=new Date(Date.parse(dob));
    var age=today.getFullYear()-birthdate.getFullYear();
    var m=today.getMonth()-birthdate.getMonth();
    if(m<0 || (m==0 && today.getDate()<birthdate.getDate())) {
        age--;
    }
    return age;
}

module.exports=cds.service.impl(function() {

    const { Student, Gender } = this.entities();

    this.on(['READ'],Student,async(req) => {
        
        const results=await cds.run(req.query);
        console.log(results);
        if(Array.isArray(results)){
            results.forEach(element => {
                element.age=calcAge(element.dob);
            });
        }else{
            results.age=calcAge(results.dob);
        }
        return results;
    });

    this.before(['CREATE', 'UPDATE'], Student, async(req) => {
        age=calcAge(req.data.dob);
        if(age<18 || age>45){
            req.error({'code':"WRONGDOB",message:"Student not the right age for school:"+age, target : 'dob'});
        }

        let query1 = SELECT.from(Student).where({ref:["email_id"]},"=",{val:req.data.email_id});
        const result = await cds.run(query1);
        if (result.length>0){
            req.error({'code':'STEMAILEXISTS',message:'Student with such email already exists', target: 'email_id',field});
        }
    });
    // this.on('READ',Gender ,async(req)=> {
    //     genders:[
    //         {"code":"M", "Description":"Male"},
    //         {"code":"F", "Description":"Female"}
    //     ]
    //     genders.$count=genders.length;
    //     return genders;
    // })
});