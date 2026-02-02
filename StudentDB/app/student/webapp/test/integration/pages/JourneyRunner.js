sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"student/test/integration/pages/StudentList",
	"student/test/integration/pages/StudentObjectPage"
], function (JourneyRunner, StudentList, StudentObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('student') + '/test/flp.html#app-preview',
        pages: {
			onTheStudentList: StudentList,
			onTheStudentObjectPage: StudentObjectPage
        },
        async: true
    });

    return runner;
});

