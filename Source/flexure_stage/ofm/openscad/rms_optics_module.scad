/*
*
* The optics module holds the camera and whatever lens you are
* using as an objective - current options are either the lens
* from the Raspberry Pi camera module, or an RMS objective lens
* and a second "tube length conversion" lens (usually 50mm).
*/

use <./libs/lib_optics.scad>
use <./libs/optics_configurations.scad>

// These parameters can be overwritten here or from command line with -D
// OPTICS: "rms_f50d13", "rms_infinity_f50d13"
// BEAMSPLITTER: true, false
// CAMERA "picamera_2", "m12", "logitech_c270", "arducam_b0196"
// PARFOCAL_DISTANCE 45, <any custom distance>
OPTICS = "rms_f50d13";
BEAMSPLITTER = false;
CAMERA = "picamera_2";
PARFOCAL_DISTANCE = 45;

configurable_optics_module(OPTICS,
                           CAMERA,
                           BEAMSPLITTER,
                           PARFOCAL_DISTANCE,
                           camera_rotation=rms_optics_camera_rotation(CAMERA),
                           beamsplitter_rotation=0);
