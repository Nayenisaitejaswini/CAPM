sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"courses/test/integration/pages/coursesList",
	"courses/test/integration/pages/coursesObjectPage"
], function (JourneyRunner, coursesList, coursesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('courses') + '/test/flp.html#app-preview',
        pages: {
			onThecoursesList: coursesList,
			onThecoursesObjectPage: coursesObjectPage
        },
        async: true
    });

    return runner;
});

