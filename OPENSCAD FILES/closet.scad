include <lib/metalom.scad>;
include <lib/main.scad>;
use <lib/reference.scad>;
include <lib/house surfaces.scad>;

showRulers = true;

displayWood = true;
echoMetalom = true;


alt = 212; 
leng = 125;
wid = 40;


altSec = (alt-10- 32)/5;


module armacao1() {
    color("black"){
        metalom(l=alt);

        translate([leng-2, 0])
        metalom(l=alt);

        translate([0, wid-2])
        metalom(l=alt);

        translate([leng-2, wid-2])
        metalom(l=alt);
        
        translate([0,0,alt])
        rotate([0,90])
        metalom(l=leng);
        
        translate([0,wid-2,alt])
        rotate([0,90])
        metalom(l=leng);
        
        translate([0,2,alt])
        rotate([-90,0])
        metalom(l=wid-4);
        
        translate([leng-2,2,alt])
        rotate([-90,0])
        metalom(l=wid-4);
    }
    
    
    translate([0,0,8])
    prateleira(w=leng, l=wid, re=1);
}
//


module closet1 () { 
    armacao1();


    translate([0,0,8+(alt-10- 32)/5])
    prateleira(w=(leng/2)+1, l=wid, re=1);

    translate([(leng/2)-1,0,8+altSec])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);





    translate([0,0,8+(altSec * 2)])
    prateleira(w=(leng/2)+1, l=wid, re=1);

    translate([0,0,8+(altSec * 3)])
    prateleira(w=(leng/2)+1, l=wid, re=1);

    translate([0,0,8+(altSec * 4)])
    prateleira(w=(leng/2)+1, l=wid, re=1);

    translate([0,0,8+(altSec * 5)])
    prateleira(w=(leng/2)+1, l=wid, re=1);

    translate([(leng/2)-1,0,8+(altSec * 5)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);


    
    color("white")
    translate([(leng/2)+1,(wid/2), (altSec*5)-1])
    rotate([0,90])
    cylinder(h = 59.5, r=1, $fn = 20);

    color("black"){
        translate([(leng/2)-1,0,42])
        metalom(l=138);
        
        translate([(leng/2)-1,wid-2,42])
        metalom(l=138);
    
        translate([leng-2,(wid/2)-1, (altSec*5)-2])
        metalom(l=10);
        
        translate([(leng/2)-1,(wid/2)-1, (altSec*5)-2])
        metalom(l=10);
    }




    // REFERENCES
    translate([leng + 4,0])
    ruler([0, 0,8+32+2+2], [0, 0,alt-32-2], textSize = 3, textRotation = 180);

    translate([leng/2 + 4,-3, altSec])
    ruler([0, 0,8+32+2+2], [0, 0,8+(altSec*2)], textSize = 3, textRotation = 180);

    translate([0,-3, (alt/2) -20])
    ruler([(leng/2)-1, 0,0], [2, 0,0], textSize = 3, textRotation = 180);

    translate([leng + 4,0])
    ruler(v0, [0, 0,8], textSize = 3, textRotation = 180);

    translate([leng + 16,0])
    ruler(v0, [0, 0,alt], textSize = 3, textRotation = 180);

    translate([0,0, alt + 8])
    ruler(v0, [leng, 0, 0], textSize = 3, textRotation = 180);

    translate([leng + 4,0,0])
    ruler(v0, [0, wid, 0], textSize = 3, textColor = "red", lineRotation = 0, textRotation = 180);
    

    translate([leng  - 20,0, 8 + (altSec *5 )])
    ruler(v0, [0, 0,-8.5], textSize = 3, textRotation = 180);
    
    
    color("black")
    translate([leng/2,0,alt+15])
    rotate([90,0,180])
    text("Closet", halign="center");

}
//


module inside1(){
    translate([0,0,8+(alt-10- 32)/5])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

    color("black")
    translate([0,0,altSec+10])
    rotate([-90,0])
    metalom(l=wid);

    translate([(leng/2)-1,0,8+altSec])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0, mLeft=0);

    color("black")
    translate([leng-2,0,altSec+10])
    rotate([-90,0])
    metalom(l=wid);




    translate([0,0,8+(altSec * 2)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

    color("black")
    translate([0,0,(altSec*2)+10])
    rotate([-90,0])
    metalom(l=wid);


    translate([0,0,8+(altSec * 3)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

    color("black")
    translate([0,0,(altSec*3)+10])
    rotate([-90,0])
    metalom(l=wid);


    translate([0,0,8+(altSec * 4)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

    color("black")
    translate([0,0,(altSec*4)+10])
    rotate([-90,0])
    metalom(l=wid);


    translate([0,0,8+(altSec * 5)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

    color("black")
    translate([0,0,(altSec*5)+10])
    rotate([-90,0])
    metalom(l=wid);


    translate([(leng/2)-1,0,8+(altSec * 5)])
    prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0, mLeft=0);

    color("black")
    translate([leng-2,0,(altSec*5)+10])
    rotate([-90,0])
    metalom(l=wid);


    color("black"){
        translate([(leng/2)-1,0,42])
        metalom(l=138);
        
        translate([(leng/2)-1,wid-2,42])
        metalom(l=138);
    }
}
//


module closet_parede () {
    
    translate([0,0,-8-(172/2) + (212/2)]){
        translate([0,0,8+(alt-10- 32)/5])
        prateleira(w=(leng/2)+1, l=wid, re=1);
        
        translate([(leng/2)-1,0,8+altSec])
        prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);



        translate([0,0,8+(altSec * 2)])
        prateleira(w=(leng/2)+1, l=wid, re=1);

        translate([0,0,8+(altSec * 3)])
        prateleira(w=(leng/2)+1, l=wid, re=1);

        translate([0,0,8+(altSec * 4)])
        prateleira(w=(leng/2)+1, l=wid, re=1);

        translate([0,0,8+(altSec * 5)])
        prateleira(w=(leng/2)+1, l=wid, re=1);

        translate([(leng/2)-1,0,8+(altSec * 5)])
        prateleira(w=(leng/2)+1, l=wid, re=1, mRight=0);

        color("black"){
            translate([0,0,8+altSec])
            metalom(l=(altSec*4)+2);
            
            translate([leng-2,0,8+altSec])
            metalom(l=(altSec*4)+2);
            
            translate([leng-2,wid-2,8+altSec])
            metalom(l=(altSec*4)+2);
            
            translate([0,wid-2,8+altSec])
            metalom(l=(altSec*4)+2);
            
            
            translate([(leng/2)-1,0,42])
            metalom(l=138);
            
            translate([(leng/2)-1,wid-2,42])
            metalom(l=138);
            
            
            translate([((leng/4) * 3)-1,0,10])
            metalom(l=32);
            
            translate([(leng/4)-1,0,10])
            metalom(l=32);    
        
            translate([leng-2,(wid/2)-1, (altSec*5)-2])
            metalom(l=10);
            
            translate([(leng/2)-1,(wid/2)-1, (altSec*5)-2])
            metalom(l=10);
        }
        translate([0,0,8])
        prateleira(w=leng, l=wid, re=0);
        
        color("white")
        translate([(leng/2)+1,(wid/2), (altSec*5)-1])
        rotate([0,90])
        cylinder(h = 59.5, r=1, $fn = 20);
        
        
        // REFERENCES
        translate([leng + 4,0])
        ruler([0, 0,8+32+2+2], [0, 0,alt-32-2], textSize = 3, textRotation = 180);

        translate([leng/2 + 4,-3, altSec])
        ruler([0, 0,8+32+2+2], [0, 0,8+(altSec*2)], textSize = 3, textRotation = 180);

        translate([0,-3, (alt/2) -20])
        ruler([(leng/2)-1, 0,0], [2, 0,0], textSize = 3, textRotation = 180);

        translate([leng + 4,0,-12])
        ruler(v0, [0, 0,20], textSize = 3, textRotation = 180);

        translate([leng  - 20,0, 8 + (altSec *5 )])
        ruler(v0, [0, 0,-8.5], textSize = 3, textRotation = 180);

        translate([leng + 13,0, 8])
        ruler(v0, [0, 0,(altSec*5)+2], textSize = 3, textRotation = 180);

        translate([leng + 22,0, -12])
        ruler(v0, [0, 0,(altSec*5)+2+20], textSize = 3, textRotation = 180);

        translate([0,0, alt - altSec + 8])
        ruler(v0, [leng, 0, 0], textSize = 3, textRotation = 180);

        translate([leng + 4,0,8+altSec])
        ruler(v0, [0, wid, 0], textSize = 3, textColor = "red", lineRotation = 0, textRotation = 180);
        
        color("black")
        translate([leng/2,0,alt - altSec +15])
        rotate([90,0,180])
        text("Closet - Parede", halign="center");
    }





}
//





if(1)
closet_parede();

if(1)
translate([220,0])
closet1();

translate([leng + 30,0])
woman2();


translate([-60, 0])
manSide1();

baseboardHight = 10;