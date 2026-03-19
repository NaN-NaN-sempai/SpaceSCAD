 v0 = [0,0,0];
 vx = [1,0,0];
 vy = [0,1,0];
 vz = [0,0,1];
vxy = [1,1,0];
vyx = vxy;
vxz = [1,0,1];
vzx = vxz;
vyz = [0,1,1];
vzy = vyz;
 va = [1,1,1];

function rotate_vector(v, axis, ang) =
    v*cos(ang) +
    cross(axis, v)*sin(ang) +
    axis*(axis*v)*(1-cos(ang));
    
function rotateVector(v, axis, ang) =
    let(a = axis / norm(axis))
        v*cos(ang) +
        cross(a, v)*sin(ang) +
        a*(a*v)*(1-cos(ang));
        
function normalize2D(v) =
    let(len = sqrt(v[0]*v[0] + v[1]*v[1]))
    len == 0 ? [0,0] : [v[0]/len, v[1]/len];
    
function rayRectDistance(p, v, size) =
    let(
        sx = v[0] > 0 ? (size[0] - p[0]) / v[0] :
             v[0] < 0 ? (0 - p[0]) / v[0] :
             undef,

        sy = v[1] > 0 ? (size[1] - p[1]) / v[1] :
             v[1] < 0 ? (0 - p[1]) / v[1] :
             undef,

        s = [
            if (sx != undef && sx >= 0) sx,
            if (sy != undef && sy >= 0) sy
        ]
    )
    len(s) ? min(s) : undef;
    
function clamp(x, a, b) = min(max(x, a), b);

function angleBetween(v1, v2) =
    let(
        mag1 = norm(v1),
        mag2 = norm(v2)
    )
    (mag1 == 0 || mag2 == 0)
        ? undef
        : acos(clamp((v1 * v2) / (mag1 * mag2), -1, 1));

module line(
        p1=[0,0,0], p2=[0,0,0], w=.5
    ) {
    v = p2 - p1;
        
    dist = norm(v);

    if (dist > 0) {
        dir = v / dist;
        axis = cross([0,0,1], dir);
        axis_len = norm(axis);
        angle = acos(dir[2]);

        translate(p1)
        rotate(
            a = angle,
            v = axis_len == 0 ? [1,0,0] : axis
        )
        translate([-w/2, -w/2, 0])   // centraliza
            cube([w, w, dist]);
    }
}



showRulers = true;
function showRulersFunc (bool = true) =
    showRulers;

module ruler( p1=[0,0,0], p2=[0,0,0],


        spacing = 1.5,

        textRotation = 90,
        lineRotation = 90,
        rotation,

        rulerColor = [0,0,0,.3],
        textColor = [0,0,0,.3],
        objColor,

        textOffset=v0,

        textSize = 1.5,
        width = .5,
        name = "",
    ){
      
    textRotation = rotation? rotation : textRotation;
    lineRotation = rotation? rotation : lineRotation;
    
    textColor = objColor ? objColor : textColor;
    rulerColor = objColor ? objColor : rulerColor;
    
    v = p2 - p1;
    dist = norm(v);

    dir = v / dist;
    
    mid = (p1 + p2) / 2;
    
    vnorm = (p2 - p1) / norm(p2 - p1);
    prePerp = norm(cross(vnorm,[0,0,1])) > 0
        ? cross(vnorm,[0,0,1])
        : cross(vnorm,[1,0,0]);
    perp = prePerp / norm(prePerp);
    perpRot = rotate_vector(perp, dir, lineRotation);
    space = perpRot*spacing;
    textPos = mid - perpRot*(spacing/2);
    
    if(showRulersFunc()) {
        
        // text
        translate(textPos)
        translate(textOffset)
        rotate([90,0,-textRotation])
        color(textColor)
        linear_extrude(height=0.2){
            text(str(round(dist*1000)/1000),
            size=textSize,
            halign="right");
            
            if(name)
            translate([0,textSize+2])
            text(name, size=textSize, halign="right");
        }
        
        color(rulerColor)
         union(){
            
            // guides
            line(p1 - space, p1 + space,width);
            
            line(p2 - space, p2 + space,width);
            
            // main line
            line(p1,p2,width);
         }
    }
}


