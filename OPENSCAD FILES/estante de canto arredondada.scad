include <lib/metalom.scad>
include <lib/main.scad>;

showRulers = true;
 


module peca_canto_arredondada(){
module armacao() {
    color("black"){
    
    metalom(l= 180);
    
    translate([28,0,0])
    metalom(l= 180);
    
    translate([0,0,2])
    metalom(l=30, r = [0,90,0]);
    
    translate([0,0,180])
    metalom(l=30, r = [0,90,0]);
    }
}


module madeira(ra, h) {
    color("#ffc18c")
    linear_extrude(h)
    intersection(){
        circle(r=ra, $fn = 100);
        translate([0,2,0])
        square(ra);    
    }
}



translate([2,0,0])
armacao();

translate([2,0,0])
rotate([0,0,90])
armacao();


for(i = [0:4])    
    translate([2,0,15 +((180-5-2)/5)*(i)])
    madeira(30, 2);    
}




peca_canto_arredondada();


translate([34,0,3])
ruler(v0, [0,30,0], textSize = 5, textColor="red", textRotation=210);

translate([0,33,3])
ruler(v0, [32,0,0], textSize = 5, textColor="red", textRotation=210);

translate([46,0,0])
ruler(v0, [0,0,180], textSize = 5, textColor="red", textRotation=210);

translate([38,2,17+34.5])
ruler(v0, [0,0,33], textSize = 5, textColor="red", textRotation=210);


translate([60,0])
woman1();

translate([-30,0])
womanSide1();

