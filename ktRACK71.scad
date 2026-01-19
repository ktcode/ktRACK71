//
// ktRACK71
//
//

gap1 = 0.001;
gap2 = 0.003;
th = 1.5;

H = 11.25;
Y = 5.25;
A = 5;//1;

AR=15;
AX=86;
AY=86;
AZ=14.5;

SR=10;
SX=92;
SY=79;
SZ=25;

CL=20;
CX=26;
CXX=CX+th*2;
CY=14-th;
CYY=CY+th;

CLS=20;
CXS=16;
CXXS=CXS+th*2;
CYS=10-th;
CYYS=CYS+th;



box6();
//box5();
//box4();
//box3d();
//box3b2();
//box3c();
//box3ba();
//box3b();
//box2b();
//box2a();
box1x();



module box6()
{
difference()
{
    union()
    {
        cov_s(45);
        
        translate([15, -10, 0]) rotate([0, 0, 30]) cube([20, 30, CYS+th]);
        translate([4, -10, CYS+th]) rotate([0, 180, -30]) cube([20, 30, CYS+th]);
    }
    translate([th, -gap1, -gap1]) cube([CXS, 180+gap2, CYS]);
    translate([-15, -30, 0]) cube([60, 30, CYS+th]);

    translate([15-th, -10, 0]) rotate([0, 0, 30]) cube([20, 30, CYS]);
    translate([4+th, -10, CYS]) rotate([0, 180, -30]) cube([20, 30, CYS]);
}
cov_s_lock(45);
}



module box5()
{
difference()
{
    union()
    {
        cov_s(120);
        
        translate([22, 0, 0]) rotate([0, 0, 15]) cube([CXXS+5, 110, CYS+th]);
    }
    translate([th, -gap1, -gap1]) cube([CXS, 180+gap2, CYS]);
    translate([22+th, 0, -gap1]) rotate([0, 0, 15]) cube([CXS+5, 110, CYS]);
    translate([-30, 0, 0]) cube([30, 180, CYYS]);
}
translate([0, 0, 0]) cube([th, 120, CYYS]);
       
cov_s_lock(120);
translate([CXXS, 120, 0]) rotate([0, 0, 180]) cov_s_lock(120);
}


module box4()
{
difference()
{
    union()
    {
        translate([CXXS-30, 50, 0]) cube([30, th, CYYS]);
        cov_s(50);
        translate([CXXS, 50, 0]) rotate([0, 0, 180]) cov_s_lock(50);
    }
    translate([CXXS-30-th, 50-15, 0]) cube([30, 15, CYS]);
}
}




module box3a()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(120);
        translate([0, 1, 0]) cube([th, 19-1, 21]);
    }
    translate([120-20, 0+19-4, th]) cube([20, 20, 21-th]);
    translate([120-20, 0+th, 0]) cube([20, 20, 21-th]);
    translate([120-20, -9, 0]) cube([20, 20, 13]);
    translate([th, th, 0]) cube([55, 19-th, 21-th*2]);
}
}
module box3b()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(225);
    }
}
}
module box3b2()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(36);
    }
}
}
module box3ba()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(225);
    }
    #translate([0, th+7, th]) cube([15, 15, 21-th]);
    #translate([225-15, th+7, th]) cube([15, 15, 21-th]);
}
}
module box3c(_L3C=72+4)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(_L3C);
    }
    translate([_L3C-20, 0+19-4, th]) cube([20, 20, 21-th]);
    translate([_L3C-20, 0+th, 0]) cube([20, 20, 21-th]);
    translate([_L3C-20, -9, 0]) cube([20, 20, 13]);
}
}
module box3d(_L3D=60+20)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) box3base(_L3D);
    }
    translate([0, 0+19-4, th]) cube([20, 20, 21-th]);
    translate([0, 0+th, 0]) cube([20, 20, 21-th]);
    translate([0, -9, 0]) cube([20, 20, 13]);
    #translate([_L3D-60, th, 0]) cube([60, 19-th, 21-th*2]);
}
}


module box3base(_3L=30)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([_3L, 19, 21]);
        translate([0, -9, 6.5]) cube([_3L, 9, 21-6.5]);
    }
    translate([0, th, th]) cube([_3L, 19-th, 21-th*2]);

    translate([0, -9, 6.5+5]) rotate([45, 0, 0]) cube([_3L, 19, 15]);
}
}




module box2b()
{
difference()
{
union()
{
difference()
{
    union()
    {
        translate([0, 80+140, 0]) cov(20);
        translate([0, 80+140+20, 0+CYY])  rotate([-35, 180, 180]) cube([CXX, 30, CY+th]);
        translate([-40+CXX, 80, 0]) cube([40, 140, 28]);
    }
    translate([-40+CXX+th, 80+th, 0]) cube([40-th*2, 140-th*2, 28-th]);
    translate([-40+CXX, 80, 28]) cube([40, 140, 28]);
    
    translate([0, 0, 0]) cov_diff(95);
    translate([th, 80+140-th, 0]) cube([CX,20+gap2+th, CY]);
}
translate([0, 80, CYY]) cube([CXX, 15, 28-CYY]);
translate([-(40-CXX), 80, 0]) cube([40-CXX, 15, 28]);
}
translate([-(40-CXX), 80, 28-CYY]) rotate([45, 0, 0]) cube([CXX+(40-CXX), 15+10, 28-CYY]);
translate([0, 80, 28]) rotate([180, 0, -90-52]) cube([40-CXX, 15+3, 28]);
}
}

module box2a()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cov(95);
        translate([0, 0, 0]) cov_lock(95);
        translate([CXX, 95, 0]) rotate([0, 0, 180]) cov_lock(95);
    }
}
}




module box1()
{
difference()
{
    union()
    {
        translate([58-CXX, 115, 0]) cov();
        translate([58-CXX, 115+20, CYY]) rotate([-21.8, 180, 180]) cube([CXX, 30, CY+th]);
        box1_gawa();
        translate([0, 0, 0]) rotate([0, 0, 90]) cov();
        translate([-CL, 0, CYY]) rotate([0, 0, 90]) rotate([-21.8, 180, 180]) cube([CXX, 30, CY+th]);
    }
    translate([0, 0, 22]) cube([58, 115, 22]);
    translate([58-CXX+th, 115-th, 0]) cube([CX,20+gap2+th, CY]);
    translate([th, th, 0]) rotate([0, 0, 90]) cube([CX,20+gap2+th, CY]);
    
    translate([58-15/2, -15/2, 22-15/2]) rotate([45, 0, 45]) cube([30, 30, 30]);
    
    difference()
{
    union()
    {
        translate([th, th, 0]) cube([58-th*2, 115-th*2, 22-th]);
    }
    translate([th, CXX, 22+gap1]) rotate([0, 180, -18.5]) cube([58, 115, 22+gap2]);
}
}

difference()
{
    union()
    {
        translate([58-CXX, 115, 0]) cov_lock();
        translate([0, 0, 0]) rotate([0, 0, 90]) cov_lock();
        translate([58-15, 0, 0]) cube([15, 15, 22]);
    }
    translate([58-15/2, -15/2, 22-15/2]) rotate([45, 0, 45]) cube([30, 30, 30]);
}
}




module box1_gawa()
{
difference()
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([58, 115, 22]);
    }
    translate([0, CXX, 22+gap1]) rotate([0, 180, -18.5]) cube([58, 115, 22+gap2]);
}
difference()
{
    union()
    {
        translate([th, th, 0]) cube([58-th*2, 115-th*2, 22-th]);
    }
    translate([th, CXX, 22+gap1]) rotate([0, 180, -18.5]) cube([58, 115, 22+gap2]);
}
}
}



module cov(_L=CL)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([CXX, _L, CY+th]);
    }
    translate([th, -gap1, -gap1]) cube([CX, _L+gap2, CY]);
}
}
module cov_lock(_L=CL)
{
difference()
{
    union()
    {
        translate([th, _L-7-4, 8]) cube([0.5, 7, 1]);
        translate([CXX-th-0.5, _L-7-4, 8]) cube([0.5, 7, 1]);
    }
}
}
module cov_diff(_L=CL)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([CXX, _L, CY+th]);
    }
}
}




module cov_s(_L=CLS)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([CXXS, _L, CYS+th]);
    }
    translate([th, -gap1, -gap1]) cube([CXS, _L+gap2, CYS]);
}
}
module cov_s_lock(_L=CLS)
{
difference()
{
    union()
    {
        translate([th, _L-7-4, 4]) cube([0.5, 7, 1]);
        translate([CXXS-th-0.5, _L-7-4, 4]) cube([0.5, 7, 1]);
    }
}
}
module cov_s_diff(_L=CLS)
{
difference()
{
    union()
    {
        translate([0, 0, 0]) cube([CXXS, _L, CYS+th]);
    }
}
}



