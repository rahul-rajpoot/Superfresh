// JavaScript Document
// for Layout of Navigation & Animation -------------------------------------------------------

function show(objname, myCont, nav_head) {
    var shorts = document.getElementById(objname).style;
    var shortcont = document.getElementById(myCont).style;
    var nav = document.getElementById(nav_head).style;
    if (shorts.width == "1.6%") {
        shorts.display = "block";
        shorts.width = "21.4%";
        shortcont.width = "77.7%"
        nav.display = "none";
    }
    else {
        shorts.display = "block";
        shorts.width = "1.6%";
        shorts.display = "none";
        shortcont.width = "98.2%";
        nav.display = "block";
    }
}
// for Detecting Height & Width of of the actual content displayed-----------------------------

var theWidth, theHeight;
// Window dimensions:
if (window.innerWidth) {
    theWidth = window.innerWidth;
}
else if (document.documentElement && document.documentElement.clientWidth) {
    theWidth = document.documentElement.clientWidth;
}
else if (document.body) {
    theWidth = document.body.clientWidth;
}
if (window.innerHeight) {
    theHeight = window.innerHeight;
}
else if (document.documentElement && document.documentElement.clientHeight) {
    theHeight = document.documentElement.clientHeight;
}
else if (document.body) {
    theHeight = document.body.clientHeight;
}

var h = theHeight - 107 + "px";
var g = theHeight - 107 + "px";

var hscroll = "";
var vScroll = "";