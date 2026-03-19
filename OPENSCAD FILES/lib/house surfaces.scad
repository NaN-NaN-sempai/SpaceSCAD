include <main.scad>;

wallDefaultHeight = 290;
wallDefaultColor = "white";

baseboardDefaultHeight = 10;
baseboardDefaultWidth = 1;
baseboardDefaultColor = "white";
displayBaseboardDefault = true;

ceilingDefaultColor = "white";
ceilingDisplayDefault = true;

flooringDefaultColor = "white";
flooringDisplayDefault = true;

defaultAlpha = 1;

module wall(
    l = 20,
    w = 13,
    h = wallDefaultHeight,
    
    displayBaseboard = displayBaseboardDefault,
    
    baseboardH = baseboardDefaultHeight,
    baseboardW = baseboardDefaultWidth,
    
    wallColor = wallDefaultColor,
    baseboardColor = baseboardDefaultColor,
    
    alpha = defaultAlpha,
    ) {
        
    color(wallColor, alpha = alpha)
    cube([l,w,h]);
        
    if(displayBaseboard)
    color(baseboardColor, alpha = alpha)
    translate([-.01, -baseboardW])
    cube([l + .02,w + (baseboardW*2),baseboardH]);
} 

module ceiling(
    w = 20, l=20, h = wallDefaultHeight,
    ceilColor = ceilingDefaultColor,
    displayCeiling = ceilingDisplayDefault,
    alpha = defaultAlpha,
    ) {
      
    if(displayCeiling)
    color(ceilColor, alpha = alpha)
    translate([0,0,h])
    square([w,l], center=false);
    
}

module flooring(
    w = 20, l=20,
    ceilColor = flooringDefaultColor,
    displayFloor = flooringDisplayDefault,
    alpha = defaultAlpha,
    ) {
       
    if(displayFloor)
    color(ceilColor, alpha = alpha * 3)
    square([w,l], center=false);
}

module room(w = 300, l = 300, h = wallDefaultHeight) {
    flooring(w,l);
    
    translate([0,-13])
    wall(w, h=h);
    
    translate([0,0])
    rotate([0,0,90])
    wall(l, h=h);
    
    translate([0,l])
    wall(w, h=h);
    
    translate([w + 13,0])
    rotate([0,0,90])
    wall(l, h=h);
    
    ceiling(w,l,h);
}
