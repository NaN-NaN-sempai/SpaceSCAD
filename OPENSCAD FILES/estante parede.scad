include <lib/main.scad>;
include <lib/metalom.scad>;
include <lib/house surfaces.scad>;
use <lib/reference.scad>;


wallDefaultColor = "grey";

height = 230;
length = 160;

roomH = 290;

if(1)
room(1500, 1500,roomH);

// https://produto.mercadolivre.com.br/MLB-4392460660-estante-sala-decor-prateleira-mdf-metalon-personalizado-_JM#&gid=1&pid=1

module estante_parede () {
    metalom(l=height);
    
    translate([30, 0])
    metalom(l=height);
    
    translate([0, 30])
    metalom(l=height);
    
    translate([30, 30])
    metalom(l=height);
    
    
    prateleira(w=32, l=32, wood=false, mBack=0, mFront=0);
    
    translate([0,0,height-2])
    prateleira(w=32, l=32, wood=false, mBack=0, mFront=0);
    
    
    spacing = ((141-15)/3);
    
    
    translate([length*-.25,-2,15])
    prateleira(w=length, l=34, noFrame=1, h=3);
    
    // rail
    translate([(length*-.25) + 2,0,25])
    prateleira(w=length-4, l=30, wood=0, re=0, mBack=0, mtype=[1.5]);
    
    translate([(length*-.25),-2, 15 + (spacing)])
    prateleira(w=length, l=34, noFrame=1, h=3);
    
    translate([(length*-.25),-2, 15 + (spacing*2)])
    prateleira(w=length*.7, l=34, noFrame=1, h=3);
    
    translate([(length*-.25),-2, 15+(spacing*3)])
    prateleira(w=length, l=34, noFrame=1, h=3);
    
    
    // rulers
    translate([0,1]){
        
    translate([(length*-.25)-10,0])
    ruler(v0, [0,0, height], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    translate([(length*-.25)-3,0, 15 + spacing + 3])
    ruler(v0, [0,0, spacing-3], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    translate([(length*-.25)+2,0, 15 + spacing + 50])
    ruler(v0, [(length*.25)-2,0, 0], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    translate([2,0, 15 + spacing+10])
    ruler(v0, [28,0, 0], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    
    translate([length * .79,0, 18])
    ruler(v0, [0,0, 6], textSize = 3, textRotation=180, width=1, spacing= 3,textColor = "red");
    
    translate([length* .79,0, 18])
    ruler(v0, [0,32, 0], textSize = 3, textRotation=180, width=1, spacing= 3, textColor = "red", lineRotation=180);
    
    translate([(length*-.25)-3,0])
    ruler(v0, [0,0, 15], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    translate([(length*-.25)-3,2, -60])
    ruler(v0, [0,0, 60], textSize = 3, textRotation=180, width=1, spacing= 3);
    
    translate([(length*-.25)-3,0, -2])
    ruler(v0, [length,0, 0], textSize = 3, textRotation=180, width=1, spacing= 3);
    }
}
//

module prateleira_diamante (t=[2,2]) {
    sqrSize = 40;
    wid = 25;
    
    module quadro(){
        translate([sqrt(2) * -20, 0, sqrt(2) * 20]){
        rotate([0,45])
        translate([0,0])
        metalom(w=t[0], h=t[1], l=sqrSize);
       
        rotate([0,135])
        translate([-t[0],0])
        metalom(w=t[0], h=t[1], l=sqrSize);
       
        rotate([0,225])
        translate([-sqrSize,0,-sqrSize])
        metalom(w=t[0], h=t[1], l=sqrSize);
       
        rotate([0,315])
        translate([sqrSize-t[0],0,-sqrSize])
        metalom(w=t[0], h=t[1], l=sqrSize);
        }
    }
    
    
    
    quadro();
    
    translate([0,wid-t[1]])
    quadro();
    
    wb = 26;
    h = sqrt(2) * sqrSize;
    pad= 5;
    
    pratPos = -2+t[1]; 
    pratL = (wid - t[1]*2)+4;
    
    translate([-wb, pratPos, pad])
    prateleira(w=wb*2, l=pratL, noFrame=1);
    
    translate([-wb, pratPos, h-pad-2])
    prateleira(w=wb*2, l=pratL, noFrame=1);
    
    factor = 1.7;
    translate([-wb*factor, pratPos, (h/2)-1])
    prateleira(w=wb*2*factor, l=pratL, noFrame=1);
    
    
    
    // rulers
    translate([wid * factor + 18, 0,0])
    ruler(v0, [0,0,sqrt(2) * sqrSize], textRotation = 180);
    
    translate([wid * factor + 10, 0, pad])
    ruler(v0, [0,0,h-pad*2], textRotation = 180);
    
    translate([wid * factor + 2, 0, pad+2])
    ruler(v0, [0,0,(h/2) - pad-3], textRotation = 180);
    
    translate([-wb+2, 0, +8])
    ruler(v0, [(wb*2)-4,0, 0], textRotation = 180);
    
    translate([(-wb*factor)+2, 0, +31])
    ruler(v0, [(wb*2*factor)-4,0, 0], textRotation = 180);
    
}
//


if(1)
translate([80,0,roomH-height])
estante_parede();

if(0)
translate([370,0,100])
prateleira_diamante(t=[4,2]);


translate([length+80,30])
man2();