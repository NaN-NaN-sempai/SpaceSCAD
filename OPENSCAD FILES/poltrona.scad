include <myLib.scad>;

showRulers = true;

module braco () {
    polyhedron(
        points = [
            [0,0,0],
            [0,9.5,0], // bot back
            [0,0,43],
            [0,9.5,43], // top back
            
            [73,0,0],
            [73,16.5,0], // bot front
            [73,0,43],
            [73,16.5,48.5], // top front
            
            [9,0,43],
            [9,10.363,48.5],
            
        ],
        faces = [
            [0,1,3,2], // back
            [0,1,5,4], // down
            [4,5,7,6], // front
            [0,2,6, 4], // inside
            
            [2,9,8], [2,9,3],
            [9,8,6,7], // top
            [1,5,7,9,3]
        ]
    ); 
}

translate([0,53+9.5,0])
braco();

translate([0,9.5])
mirror([0,1,0])
braco();

ruler([-2, 53+9.5, 10], [-2, 9.5, 10], objColor = "red");