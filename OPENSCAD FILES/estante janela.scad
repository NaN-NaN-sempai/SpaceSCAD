include <lib/house surfaces.scad>;
include <lib/metalom.scad>;
include <lib/main.scad>;


roofHeight = 290;

difference(){
    
    wall(600, h=roofHeight, baseboardColor="grey");
    
    
    translate([200, -1, (roofHeight/2)])
    color("grey")
    cube([150, 15, 50]);
}

ceiling(600, 200, ceilColor = "grey");

translate([200,13, roofHeight/2]) {
    wid = 30;
    
    metOff = 25;
    metH = (roofHeight/2) + metOff;
    
    translate([-17,0, -metOff])
    metalom(l=metH);
    
    translate([-17,wid+2, -metOff])
    metalom(l=metH);
    
    translate([-17,2, -metOff+2])
    rotate([-90,0])
    metalom(l=wid);
    
    
    translate([150+15,0, -metOff])
    metalom(l=metH);
    
    translate([150+15,wid+2, -metOff])
    metalom(l=metH);
    
    translate([150+15,2, -metOff+2])
    rotate([-90,0])
    metalom(l=wid);
    
    pOff = 19 + 20;
    
    translate([-pOff, 0, -5])
    prateleira(
        l=wid+4,
        w= 150 + pOff*2,
        noFrame = 1
    );
    
    translate([-pOff, 0, 53])
    prateleira(
        l=wid+4,
        w= 150 + pOff*2,
        noFrame = 1
    );
    
    
    
    
    // rulers
    
    
    
    
    translate(vz*-metOff)
    ruler(vx*-15,vx*165, textRotation = 180, textSize = 5);
    
    translate([167,0,-metOff])
    ruler(v0,vx * 19, textRotation = 180, textSize = 5);
    
    translate([-37,0,-metOff -10])
    ruler(v0,vx * (145 + pOff*2), textRotation = 180, textSize = 5);
    
    translate([190,0,-3])
    ruler(v0,vz * 56, textRotation = 180, textSize = 5);
    
    translate([190,0,-5])
    ruler(v0,vz * -20, textRotation = 180, textSize = 5);
    
    translate([195,0,-5])
    ruler(v0,vy * (wid+4), textRotation = 180, textSize = 5);
}






