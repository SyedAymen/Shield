// =====================================================================
//  SHIELD DAUGHTER BOARD + ARDUINO UNO Q  --  TRANSPARENT TOP CASE
// =====================================================================
//  Units: mm.  Z = 0 is the TOP SURFACE of the daughter-board PCB.
//  X/Y origin = bottom-left corner of the daughter-board outline.
//
//  CONFIDENCE LEVELS
//   [GERBER]  measured from your fab files (outline, holes, J1/J2, J5, J13)
//   [DATASHEET] Arduino UNO Q datasheet: 68.58 x 53.34 mm, UNO hole
//             pattern, bottom-side parts < 2 mm
//   [PHOTO]   read off the 3D render / UNO Q photo you sent (+/-0.7 mm)
//   [ASSUMED] not published anywhere I could reach -> VERIFY (see list)
//
//  ASSUMPTIONS TO VERIFY BEFORE PRINTING / CUTTING
//   1. stack_gap  (daughter-board top -> UNO Q bottom). Set from the
//      mated JMEDIA/JMISC connector pair. 8 mm is a conservative guess.
//   2. UNO Q position over J1/J2 (unoq_dx / unoq_dy / unoq_rot).
//      Default = centred on the J1/J2 pair, same orientation as a shield.
//   3. Heights: USB-A 7.4, mPCIe card envelope 9.0, UNO Q headers 8.5.
// =====================================================================

// ---------------------------------------------------------------
//  VIEW CONTROLS
// ---------------------------------------------------------------
view_mode   = "assembly";   // "assembly" | "print_lid" | "print_base"
show_pcb    = true;
show_unoq   = true;
show_cards  = true;         // mPCIe card envelopes (LoRa / LTE)
show_lid    = true;
show_base   = true;
explode     = 0;            // mm of vertical separation between parts
cutaway     = false;        // true = remove everything with y > cut_y
cut_y       = 45;
lid_alpha   = 0.25;         // transparency of the lid in preview

$fn = 36;

// ---------------------------------------------------------------
//  DAUGHTER BOARD  [GERBER]
// ---------------------------------------------------------------
bw  = 163.74;       // board width  (X)
bh  = 97.56;        // board height (Y)
pt  = 1.6;          // PCB thickness
bcr = 2.0;          // outline corner radius
hd  = 2.7;          // mounting hole dia (M2.5 clearance)
holes = [[2.9,96.29],[160.4,96.29],[2.9,3.29],[160.4,3.29]];

// J1 (JMEDIA) and J2 (JMISC) male headers, 60 pin, 1.27 mm pitch
j1x = [23.40, 30.464];
j2x = [69.66, 76.72];
jy  = [51.27, 88.10];

// ---------------------------------------------------------------
//  STACK / UNO Q
// ---------------------------------------------------------------
stack_gap  = 8.0;      // [ASSUMED] daughter top surface -> UNO Q bottom surface
unoq_t     = 1.6;
unoq_w     = 68.58;    // [DATASHEET]
unoq_h     = 53.34;    // [DATASHEET]
unoq_conn_h= 2.0;      // [DATASHEET] bottom-side parts < 2 mm
unoq_hdr_h = 8.5;      // UNO header height above its PCB (tallest UNO Q part)
unoq_holes = [[13.97,2.54],[15.24,50.8],[66.04,7.62],[66.04,35.56]]; // UNO pattern
unoq_hole_d= 3.2;      // R1.6 [DATASHEET]
unoq_dx = 0;  unoq_dy = 0;  unoq_rot = 0;     // [ASSUMED] placement tweaks
usbc_local_y = 38.3;   // [PHOTO] UNO Q USB-C centre, from its bottom edge

hdr_h = stack_gap - unoq_conn_h;   // daughter header height so the stack closes
mate_x = (j1x[0] + j2x[1]) / 2;
mate_y = (jy[0] + jy[1]) / 2;
unoq_cx = mate_x + unoq_dx;
unoq_cy = mate_y + unoq_dy;
function unoq_g(px,py) = (unoq_rot==0)
    ? [unoq_cx-unoq_w/2+px, unoq_cy-unoq_h/2+py]
    : [unoq_cx+unoq_w/2-px, unoq_cy+unoq_h/2-py];

// ---------------------------------------------------------------
//  EDGE CONNECTORS ON THE DAUGHTER BOARD  [PHOTO]
// ---------------------------------------------------------------
usba_x  = [12.35, 39.65, 62.95];   // J9, J14, J15 centres
usba_w  = 14.5;  usba_d = 15.6;  usba_h = 7.4;  usba_over = 1.9;
usbc_f_x = 84.15;                  // J7 (front edge)
usbc_b_x = 50.95;                  // J11 (back edge)
usbc_w  = 8.9;  usbc_d = 7.4;  usbc_h = 3.2;  usbc_over = 1.0;

// mPCIe sockets J6 (LoRa, upper) / J8 (LTE, lower) and card envelopes
j6_y = [61.3, 91.9];   j8_y = [1.8, 31.9];   // [PHOTO]
mp_sock_x = [98.8, 108.9];  mp_sock_h = 5.6;
mp_card_x0 = 100.4;  mp_card_len = 50.95;  mp_card_w = 30.0;
mp_card_z0 = 3.0;    mpcie_top = 9.0;      // [ASSUMED] card + shield-can envelope

// ---------------------------------------------------------------
//  CASE PARAMETERS
// ---------------------------------------------------------------
gap       = 0.6;     // clearance PCB edge -> cavity wall
wall      = 2.4;     // side wall thickness
roof_t    = 2.4;     // roof thickness
roof_clear= 2.0;     // air above tallest part
standoff_h= 4.0;     // PCB underside clearance (THT tails + base)
base_t    = 3.0;
post_d    = 5.4;     // lid screw post OD
peg_post_d= 3.2;     // solid post OD at a 'peg' corner (no screw)
peg_d     = 2.4;     // locating peg dia (fits the 2.7 PCB hole)
standoff_d= 5.5;     // base standoff OD
// order = holes[] order: top-left, top-right, bottom-left, bottom-right
// bottom-left sits only ~2 mm from the J9 USB-A shell -> locating peg, not a screw
corner_mode = ["screw","screw","peg","screw"];
pilot_d   = 2.2;     // pilot hole for M2.5 thread-forming screw
pocket_d  = 1.8;     // outside pocket depth at edge connectors
sma_d     = 6.6;     // SMA bulkhead hole
sma_holes = [[12,6],[22,6],[76.6,6]];    // [y, z]  LTE main, LTE GNSS, LoRa
usb_tunnel = true;   // guide sleeve to UNO Q USB-C (rot 0 only)
vents      = true;   // roof vent slots
unoq_clamp = false;  // pins from roof into UNO Q holes (only if placement verified)

// derived case geometry
j5_top = 8.6;
inner_top = max([stack_gap+unoq_t+unoq_hdr_h, mpcie_top, usba_h, j5_top]) + roof_clear;
lid_top   = inner_top + roof_t;
lid_bot   = -(pt + standoff_h);
base_bot  = lid_bot - base_t;

cx0 = -gap;      cy0 = -gap;      cw = bw+2*gap;   ch = bh+2*gap;   cr = bcr+gap;
ox0 = cx0-wall;  oy0 = cy0-wall;  ow = cw+2*wall;  oh = ch+2*wall;  orad = cr+wall;

echo(str("OUTER footprint  : ", ow, " x ", oh, " mm"));
echo(str("INNER cavity     : ", cw, " x ", ch, " mm"));
echo(str("LID height       : ", lid_top-lid_bot, " mm (from base plate top)"));
echo(str("INNER clear above PCB top: ", inner_top, " mm"));
echo(str("TOTAL height w/ base: ", lid_top-base_bot, " mm"));

// ---------------------------------------------------------------
//  HELPERS
// ---------------------------------------------------------------
module rrect(x0,y0,w,h,r,z0,t) {
    translate([0,0,z0]) linear_extrude(height=t)
        translate([x0,y0]) offset(r=r) offset(delta=-r) square([w,h]);
}
module box(x0,y0,z0,w,d,h) { translate([x0,y0,z0]) cube([w,d,h]); }
module boxc(cx,cy,z0,w,d,h){ translate([cx-w/2,cy-d/2,z0]) cube([w,d,h]); }

// ---------------------------------------------------------------
//  DAUGHTER BOARD MODEL
// ---------------------------------------------------------------
module pcb() {
    color("ForestGreen") difference() {
        rrect(0,0,bw,bh,bcr,-pt,pt);
        for (p=holes) translate([p[0],p[1],-pt-1]) cylinder(d=hd,h=pt+2);
    }
    // J1 / J2 headers
    color("DimGray") {
        box(j1x[0],jy[0],0,j1x[1]-j1x[0],jy[1]-jy[0],hdr_h);
        box(j2x[0],jy[0],0,j2x[1]-j2x[0],jy[1]-jy[0],hdr_h);
    }
    // USB-A x3 (front edge)
    color("Silver") for (x=usba_x)
        box(x-usba_w/2,-usba_over,0,usba_w,usba_d,usba_h);
    // USB-C J7 front, J11 back
    color("Silver") {
        box(usbc_f_x-usbc_w/2,-usbc_over,0,usbc_w,usbc_d,usbc_h);
        box(usbc_b_x-usbc_w/2,bh+usbc_over-usbc_d,0,usbc_w,usbc_d,usbc_h);
    }
    // J5 2x20 header
    color("Black") box(86.86,44.89,0,5.08,50.8,2.5);
    color("Gold") for (i=[0:19]) for (c=[88.13,90.67])
        box(c-0.32,46.16+i*2.54-0.32,2.5,0.64,0.64,j5_top-2.5);
    // J13 2x3
    color("Black") box(97.09,52.98,0,7.62,5.08,8.5);
    // mPCIe sockets
    color("DimGray") {
        box(mp_sock_x[0],j6_y[0],0,mp_sock_x[1]-mp_sock_x[0],j6_y[1]-j6_y[0],mp_sock_h);
        box(mp_sock_x[0],j8_y[0],0,mp_sock_x[1]-mp_sock_x[0],j8_y[1]-j8_y[0],mp_sock_h);
    }
    // misc low parts under / around the UNO Q  [PHOTO]
    color("Silver") box(104.5,35.0,0,14.6,12.5,1.8);            // J12 SIM
    color("Silver") box(3.05,55.6,0,6.75,16.3,1.0);             // J3 FPC
    color("DarkSlateGray") boxc(53.6,40.9,0,7,7,0.9);           // U2 hub
    color("DimGray") box(53.9,74.4,0,5.6,9.0,2.4);              // D1
    color("DimGray") box(45.6,80.1,0,5.5,3.1,1.8);              // F1
}

// mPCIe card envelopes (translucent)
module cards() {
    color([0.9,0.5,0.1,0.55]) {
        translate([mp_card_x0,(j6_y[0]+j6_y[1])/2-mp_card_w/2,mp_card_z0])
            cube([mp_card_len,mp_card_w,mpcie_top-mp_card_z0]);
        translate([mp_card_x0,(j8_y[0]+j8_y[1])/2-mp_card_w/2,mp_card_z0])
            cube([mp_card_len,mp_card_w,mpcie_top-mp_card_z0]);
    }
}

// ---------------------------------------------------------------
//  ARDUINO UNO Q MODEL  (outline [DATASHEET], parts [PHOTO])
// ---------------------------------------------------------------
module unoq_outline2d() {
    offset(r=1) offset(delta=-1)
        polygon([[0,0],[68.58,0],[68.58,35.56],[66.04,38.1],[66.04,53.34],[0,53.34]]);
}
module unoq_local() {
    // PCB
    color("MidnightBlue") difference() {
        linear_extrude(height=unoq_t) unoq_outline2d();
        for (h=unoq_holes) translate([h[0],h[1],-1]) cylinder(d=unoq_hole_d,h=unoq_t+2);
    }
    t = unoq_t;
    // female headers (top / bottom edges)
    color("Black") {
        box(16.9,49.9,t,25.4,2.54,unoq_hdr_h);   box(44.8,49.9,t,20.3,2.54,unoq_hdr_h);
        box(26.4,0.9,t,20.3,2.54,unoq_hdr_h);    box(49.3,0.9,t,15.2,2.54,unoq_hdr_h);
    }
    color("Black") {
        box(12.1,39.0,t,12.7,5.08,unoq_hdr_h);   // JCTL 2x5
        box(62.3,25.0,t,5.08,7.62,unoq_hdr_h);   // JSPI 2x3
    }
    color("White") box(62.5,10.8,t,6.0,7.5,4.3);                 // Qwiic
    color("Silver") box(-0.5,usbc_local_y-4.5,t,7.5,9.0,3.3);    // USB-C
    color("LightGray") box(1.7,44.2,t,7,8.3,3.5);                // power button
    color("Gray") box(28.7,23.3,t,11.6,12.5,1.4);                // QRB2210
    color("Black") box(27.0,37.5,t,15.0,9.1,1.2);                // memory
    color("DimGray") box(49.2,34.2,t,8.6,7.8,1.5);               // STM32U585
    color("DodgerBlue") box(31.2,5.0,t,28.0,15.3,1.6);           // LED matrix
    color("ForestGreen") box(5.3,5.5,t,11.7,15.5,2.0);           // Wi-Fi/BT module
}
// ---------------------------------------------------------------
//  LID
// ---------------------------------------------------------------
module edge_cut(x,w,z0,h,front=true,pocket_w=4.5,pocket_h=2.0) {
    if (front) {
        box(x-w/2, oy0-1, z0, w, wall+1.3, h);                         // through-cut
        box(x-(w+pocket_w)/2, oy0-1, z0-0.1, w+pocket_w, 1+pocket_d, h+pocket_h); // pocket
    } else {
        box(x-w/2, oy0+oh-wall-0.3, z0, w, wall+1.3, h);
        box(x-(w+pocket_w)/2, oy0+oh-pocket_d, z0-0.1, w+pocket_w, 1+pocket_d, h+pocket_h);
    }
}

module lid() {
    difference() {
        union() {
            difference() {
                rrect(ox0,oy0,ow,oh,orad,lid_bot,lid_top-lid_bot);
                rrect(cx0,cy0,cw,ch,cr,lid_bot-1,inner_top-lid_bot+1);
            }
            // corner posts with ribs (screw posts or locating-peg posts)
            for (i=[0:len(holes)-1]) {
                p = holes[i];
                pd = (corner_mode[i]=="screw") ? post_d : peg_post_d;
                translate([p[0],p[1],0]) cylinder(d=pd,h=inner_top+0.5);
                wx = (p[0] < bw/2) ? cx0 : cx0+cw;
                wy = (p[1] < bh/2) ? cy0 : cy0+ch;
                translate([min(p[0],wx),p[1]-0.8,0.3]) cube([abs(wx-p[0]),1.6,inner_top]);
                translate([p[0]-0.8,min(p[1],wy),0.3]) cube([1.6,abs(wy-p[1]),inner_top]);
                if (corner_mode[i]=="peg")
                    translate([p[0],p[1],-pt-2.0]) cylinder(d=peg_d,h=pt+2.0+0.1);
            }
            // guide sleeve to the UNO Q USB-C port
            if (usb_tunnel && unoq_rot==0) {
                uc = unoq_g(0,usbc_local_y);
                zc = stack_gap + unoq_t + 1.65;
                translate([cx0-0.01, uc[1]-(14+3.2)/2, zc-(8.6+3.2)/2])
                    cube([uc[0]-0.5-1.2-cx0, 14+3.2, 8.6+3.2]);
            }
            if (unoq_clamp)
                for (h=unoq_holes) {
                    g = unoq_g(h[0],h[1]);
                    translate([g[0],g[1],stack_gap+unoq_t+0.3])
                        cylinder(d=6,h=inner_top-(stack_gap+unoq_t+0.3)+0.5);
                    translate([g[0],g[1],stack_gap-1.0])
                        cylinder(d=2.6,h=unoq_t+1.4);
                }
        }
        // pilot holes (screws enter from below) - screw corners only
        for (i=[0:len(holes)-1]) if (corner_mode[i]=="screw")
            translate([holes[i][0],holes[i][1],-0.2]) cylinder(d=pilot_d,h=11);
        // relief pockets in the lower wall for the base standoffs that overhang the PCB edge
        for (p=holes)
            translate([p[0],p[1],lid_bot-0.1]) cylinder(d=standoff_d+0.4,h=(-pt)-lid_bot+0.1);
        // front edge: USB-A x3 + USB-C J7
        for (x=usba_x) edge_cut(x,15.8,-0.5,usba_h+1.0,true,5.0,2.0);
        edge_cut(usbc_f_x,10.4,-0.5,usbc_h+1.0,true,5.5,2.5);
        // back edge: USB-C J11
        edge_cut(usbc_b_x,10.4,-0.5,usbc_h+1.0,false,5.5,2.5);
        // UNO Q USB-C opening + sleeve bore (left wall)
        if (usb_tunnel && unoq_rot==0) {
            uc = unoq_g(0,usbc_local_y);
            zc = stack_gap + unoq_t + 1.65;
            translate([ox0-1, uc[1]-14/2, zc-8.6/2])
                cube([uc[0]-0.5-1.2-ox0+0.01, 14, 8.6]);
        }
        // SMA bulkhead holes (right wall)
        for (s=sma_holes)
            translate([cx0+cw-0.3,s[0],s[1]]) rotate([0,90,0]) cylinder(d=sma_d,h=wall+1);
        // roof vents
        if (vents)
            for (i=[0:5])
                translate([unoq_cx-unoq_w/2+10+i*7.5, unoq_cy-14, inner_top-0.5])
                    cube([2.4,28,roof_t+1]);
    }
}

// ---------------------------------------------------------------
//  BASE PLATE
// ---------------------------------------------------------------
module base() {
    zt = lid_bot;  // plate top
    difference() {
        union() {
            rrect(ox0,oy0,ow,oh,orad,base_bot,base_t);
            // locating lip that nests inside the lid cavity
            translate([0,0,zt]) linear_extrude(height=2.0) difference() {
                translate([cx0+0.2,cy0+0.2]) offset(r=cr-0.2) offset(delta=-(cr-0.2)) square([cw-0.4,ch-0.4]);
                translate([cx0+1.8,cy0+1.8]) offset(r=cr-1.8>0?cr-1.8:0.1) offset(delta=-(cr-1.8>0?cr-1.8:0.1)) square([cw-3.6,ch-3.6]);
            }
            for (p=holes) translate([p[0],p[1],zt]) cylinder(d=standoff_d,h=standoff_h);
        }
        for (p=holes) {
            translate([p[0],p[1],base_bot-1]) cylinder(d=2.7,h=base_t+standoff_h+2);
            translate([p[0],p[1],base_bot-0.01]) cylinder(d1=5.2,d2=2.7,h=1.3);
        }
    }
}

// ---------------------------------------------------------------
//  ASSEMBLY
// ---------------------------------------------------------------
module wrap() {
    if (cutaway) difference() { children(); translate([-50,cut_y,-60]) cube([400,300,200]); }
    else children();
}

if (view_mode == "print_lid") {
    // roof on the bed, no supports except sleeve
    translate([0,oy0+oh,lid_top]) rotate([180,0,0]) color("LightBlue") lid();
} else if (view_mode == "print_base") {
    translate([0,0,-base_bot]) color("DimGray") base();
} else if (view_mode == "none") {
    // nothing: used by collision tests
} else {
    wrap() {
        if (show_base) translate([0,0,-explode*2]) color("DimGray") base();
        if (show_pcb)  translate([0,0,-explode])  pcb();
        if (show_cards) translate([0,0,-explode]) cards();
        if (show_unoq) translate([0,0,explode*0.6]) unoq_placed();
        if (show_lid)  translate([0,0,explode*1.6]) color([0.65,0.88,1.0,lid_alpha]) lid();
    }
}

// UNO Q placed on the stack (frame handled here, single place)
module unoq_placed() {
    translate([unoq_cx,unoq_cy,stack_gap])
        rotate([0,0,unoq_rot])
            translate([-unoq_w/2,-unoq_h/2,0]) unoq_local();
    // 2 mm mating sockets under the UNO Q, drawn in the board frame so they
    // always land on J1/J2 whatever the UNO Q rotation is
    color("DarkSlateGray") for (j=[j1x,j2x])
        translate([j[0],jy[0],stack_gap-unoq_conn_h]) cube([j[1]-j[0],jy[1]-jy[0],unoq_conn_h]);
}
