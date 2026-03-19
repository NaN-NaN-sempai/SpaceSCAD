include <main.scad>;

defaultMetalomSize = 2;

displayWood = true;
echoMetalom = true;

defaultMetalomColor = "black";
defaultMadeiraColor = "#ffc18c";

if(echoMetalom)
echo("\n\n\n\nMETALOMLIST:\n");

module metalom(w = defaultMetalomSize, h = defaultMetalomSize, l = 10, r = v0) {
    if(echoMetalom)
    echo(str("met. ",w*10, " x ", h*10, " => ", l));
    
    rotate(r)
    color(defaultMetalomColor)
    cube([w,h,l]);
}


module prateleira(w = 10, l = 10, h = 2, re = true,
    mFront = true,
    mBack = true,
    mRight = true,
    mLeft = true,

    noFrame = false,

    mtype = [2,2],
    
    wood = true,
){
    mFront = noFrame? false: mFront;
    mBack = noFrame? false: mBack;
    mRight = noFrame? false: mRight;
    mLeft = noFrame? false: mLeft;
    
    mw = re? w-4: w;
    ml = re? l-4: l;
    
    mwid = mtype[0];
    mhei = mtype[1]? mtype[1]: mtype[0];
    
    offw = re? [mwid,0]: v0;
    offw2 = re? [mwid,mwid*2]: v0;
    offl = re? [0,mwid]: v0;
    
    if(mBack)
    translate(offw)
    rotate([90,0, 90])        
    metalom(w=mwid, h=mhei, l=mw);
    
    if(mFront)
    translate([0,ml-mwid] + offw2)
    rotate([90,0, 90])        
    metalom(w=mwid, h=mhei, l=mw);
    
    if(mRight)
    translate([mwid,0] + offl)
    rotate([90,0, 180])
    metalom(w=mwid, h=mhei, l=ml);
    
    if(mLeft)
    translate([w,0] + offl)
    rotate([90,0, 180])
    metalom(w=mwid, h=mhei, l=ml);
    
    if(echoMetalom && wood)
    echo(str("mad. ",w-4," x ",l-4, " x ", h));
    
    if(displayWood && wood)
    color(defaultMadeiraColor)
    translate([mwid,mwid])
    cube([w-(mwid*2),l-(mwid*2),h]);
}
