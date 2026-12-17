/// IMPORT

// This was based of Withered Freddy's draw code

// Base position
var WallOriginX = 1088;
var WallOriginY = IsRunning ? 488 : 3000; // Go underground if not active

// Torso position
var TorsoX = WallOriginX + 256 + ((Direction * Frame) / 2);
var TorsoY = (WallOriginY + 235) - abs(dsin(Frame * 1) * 15);
var TorsoA = ((dsin((Frame - 15) * 2) * 2) + 13) * Direction;

// Jaw position
var JawX = TorsoX - rot_x(-40 * Direction, 30, TorsoA);
var JawY = TorsoY - rot_y(-40 * Direction, 30, TorsoA);
var JawA = ((dsin((Frame - 30) * 2) * 7.5) - 2.5) * Direction;

// Head Position
var HeadX = JawX + rot_x(30.5 * Direction, -40.5, JawA);
var HeadY = JawY + rot_y(30.5 * Direction, -40.5, JawA);

// Mouth Opening
var MouthOpenFactor = IsTired ? 2 : 3;
var MouthOpenOffset = IsTired ? 0 : 50;

// Head Position Part 2 (depends on mouth opening)
var HeadA = (JawA * MouthOpenFactor) + (MouthOpenOffset * Direction);

// Lower arms if tired
var ArmRotateFactor = IsTired ? 10 : 15;

// Front Arm Pos
var FrontArmX = TorsoX + rot_x(17 * Direction, -37, TorsoA);
var FrontArmY = TorsoY + rot_y(17 * Direction, -37, TorsoA);
var FrontArmA = ((dsin((Frame - 20) * 2) * ArmRotateFactor) + 10) * Direction;

// Back Arm Pos (No longer used)
//var BackArmX = TorsoX + rot_x(-13 * Direction, -87, TorsoA);
//var BackArmY = TorsoY + rot_y(-13 * Direction, -87, TorsoA);
//var BackArmA = ((dsin((Frame - 30) * 2) * 5) + 10) * Direction;


var SDirection = Direction; // I forgot why I did this


// Apply everything to the bodypart objects :

with (Torso)
{
    x = TorsoX;
    y = TorsoY;
    image_xscale = SDirection;
    image_angle = TorsoA * -1;
}

with (Jaw)
{
    x = JawX;
    y = JawY;
    image_xscale = SDirection;
    image_angle = JawA * -1;
}

with (Head)
{
    x = HeadX;
    y = HeadY;
    image_xscale = SDirection;
    image_angle = HeadA * -1;
}

with (Arm)
{
    x = FrontArmX;
    y = FrontArmY;
    image_xscale = SDirection;
    image_angle = FrontArmA * -1;
}
