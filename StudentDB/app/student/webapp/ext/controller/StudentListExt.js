sap.ui.define([
    "sap/m/MessageToast"
], function(MessageToast) {
    'use strict';

    return {
        
        SetAlumni: function(oBindingContext,aSelectedContexts) {
            aSelectedContexts.array.forEach(element => {

                var aData=jQuery.ajax({
                    type:"PATCH",
                    contentType:"application/json",
                    url:"/einvoice"+aSelectedContexts[0].sPath,
                    dataType:JSON.stringify({is_Alumni:true})
                    }).then(element.requestRefresh());
                });
        },
        GetAlumni:async function(oBindingContext,aSelectedContexts){
            if(aSelectedContexts.length>1){
                return false;
            }
            var aData=jQuery.ajax({
                type:"GET",
                contentType:"application/json",
                url:"/odata/v4/student-db"+aSelectedContexts[0].sPath,
            })
                return !element.is_Alumni;
        },
        SetStudent:function(oBindingContext,aSelectedContexts){
            aSelectedContexts.forEach(element=>{
                var aData=jQuery.ajax({
                    type:"PATCH",
                    contentType:"application/json",
                    url:"/odata/v4/student-db"+element.sPath,
                    data:JSON.stringify({is_Alumni:false})
                }).then(element.requestRefresh());
            });
        }
            }
        }
)
