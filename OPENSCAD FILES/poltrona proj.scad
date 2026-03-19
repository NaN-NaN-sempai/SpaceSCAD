include <lib/main.scad>;

showRulers = true;


showHip = false;

hip = 20;
cop = 1;

cad = sqrt((hip*hip)-(cop*cop));

p1 = [0, 0,0 ];
p2 = [0, cad, cop];

module suporte() {
    module encaixe() {
        rotate([0,90,0])
        cylinder(2, r= .4);
    }

    translate([0,0,14])
    encaixe();

    translate([0,0,14])
    translate([0,cad,cop])
    encaixe();
}

suporte();

translate([47-2,0,0])
suporte();





if(!showHip)
translate([-1,0,14])
ruler(p1,[p2[0],p2[1], 0],
width=.1, spacing=.5, rotation=90);

if(showHip)
translate([-1,0,14])
ruler(p1,p2,
width=.1, spacing=.5);

translate([-1, cad, 14])
ruler([0,0,0],[0,0,1],
width=.1,
rotation=45, spacing=.5);

translate([0,-1,14])
ruler([0,0,0],[47,0,0],
rotation=45, width=.1);

translate([48.5,-1.5,0])
ruler(p1, [0,0,14], width=.1, rotation=55);

translate([48,0 + cad,0])
ruler(p1, [0,0,15], width=.1, rotation=55);

translate([48.5,-1.5,0])
ruler([0,0,14], [0,0,14+30], width=.1, rotation=55);
translate([47-((47-53)/2),cad,16])
ruler([0,0,0],[(47-53)/2,0,0], width=.1,rotation=90);






