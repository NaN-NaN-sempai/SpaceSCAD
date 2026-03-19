showReference = true;

module woman1() {
    if(showReference)
    scale(.39)
    translate([0,0,285])
    rotate([90])
    color("black", alpha=.1)
    import("img/woman1.svg");
}
module woman2() {
    if(showReference)
    scale(.18)
    translate([0,0,620])
    rotate([90])
    color("black", alpha=.1)
    import("img/woman2.svg");
}
module woman3() {
    if(showReference)
    scale(.36)
    translate([0,0,305])
    rotate([90])
    color("black", alpha=.1)
    import("img/woman3.svg");
}


module womanSide1() {
    if(showReference)
    translate([0,-1,111])
    scale(.325)
    rotate([90,0,90])
    color("black", alpha=.1)
    import("img/womanSide1.svg");
}

module womanSide2() {
    if(showReference)
    translate([0,0,109])
    scale(.265)
    rotate([90,0,90])
    color("black", alpha=.1)
    import("img/womanSide2.svg");
}


module man1() {
    if(showReference)
    translate([0,0,117])
    scale(.27)
    rotate([90])
    color("black", alpha=.1)
    import("img/man1.svg");
}
module man2() {
    if(showReference)
    translate([0,0,115])
    scale(.38)
    rotate([90])
    color("black", alpha=.1)
    import("img/man2.svg");
}
module man3() {
    if(showReference)
    scale(.113)
    translate([0,0,1030])
    rotate([90])
    color("black", alpha=.1)
    import("img/man3.svg");
}


module manSide1() {
    if(showReference)
    translate([0,48,115])
    scale(.044)
    rotate([90, 0, -90])
    color("black", alpha=.1)
    import("img/manSide1.svg");
}
module manSide2() {
    if(showReference)
    translate([0,75,116])
    scale(.228)
    rotate([90, 0, -90])
    color("black", alpha=.1)
    import("img/manSide2.svg");
}