include <lib/main.scad>;
include <lib/metalom.scad>;

module test() {    
    for(i = [0:10]){
    
        translate(vx*i*10)
        metalom(l=60);    
    }
}


echoMetalom = 1;


module quadro(w = 50, h=50,
    ang = 60,
    pini = [-25,0],
    move = 7,
    steps = 14,
    
    showIndicators = 0

) {
        
    metalom(l=h);
    
    translate([w-2,0])
    metalom(l=h);
    
    translate([0,0,2])
    rotate([0,90])
    metalom(l=w);
    
    translate([0,0,h])
    rotate([0,90])
    metalom(l=w);
    
    
    module diffCube () {
        translate([2,-1,2])
        cube([w-4, 4, h-4]);
    }
    
    if(0)
    diffCube();
    
    module grade(
        ang = 60,
        pini = -25,
        move = 7,
        steps = 14,
        
        showIndicators = 0)
    {
        vecRot = [cos(ang), sin(ang)];
        tess = 90;
        ang2 = tess-ang;
        vecRot2 = [cos(ang2), sin(ang2)];
        for(i = [0:steps]){
            pi = [pini, 0] + [move,0] *i;
            t = (0 - pi[0]) / vecRot[0];
            pf = [pi[0] + vecRot[0] * t, pi[1] + vecRot[1] * t];
            
            check = pf[1] < h-4 && pf[1] > 0;
            
            pfix = check?
                [pf[0], 0, pf[1]]:
                [pi[0], 0, pi[1]];
            
            if(showIndicators)
            translate(pi)
            color("red")
            cube([3,3,1]);
            
            
            if(check || (pi[0] < w-4 && pi[0] >= 0)) {
                
                p = pfix;
                dist = rayRectDistance([p[2], p[0]], vecRot2, [h-4,w-4]);

                translate([0,0,2] + p)
                rotate(vy*ang2)
                metalom(l=dist+3);
            }
        }
        
    }
    //
    
    
    
        
        intersection(){
            diffCube();
            grade(
                ang,
                pini,
                move,
                steps,
                showIndicators
            );
        }
    
    
    
    
}

quadro(200, 160,
    pini=-400,
    ang = 56,
    move=15,
    steps=150);

translate(vx*-10)
ruler(v0, vz*160, textRotation = 180, textSize = 4);

translate(vz*165)
ruler(v0, vx*200, textRotation = 180, textSize = 4);