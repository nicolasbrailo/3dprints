// NAS enclosure for an Intel NUC6i7KYK (Skull Canyon), 4x 3.5" HDDs and a PSU
//
// Two zones side by side:
//   - the tower: 4 drives stacked flat, PSU above them. A 92 mm fan on
//     the outside of the front wall pushes air along the drive gaps into
//     the cable bay at the back. The PSU fan blows up through the open
//     top; its mains end faces the front, DC cables out the back.
//   - the NUC zone: the NUC stands on its front-I/O end in a cradle,
//     its lid face flat against the tower wall (no ports or vents
//     there) and its open (M.2) face pointing outwards. The SATA
//     cables bend out of that face and loop around the NUC's back edge
//     into the cable bay through an arched window in the tower wall.
//
//   top view
//        front (y = 0)
//   +----------------------+  +-----------+
//   | fan                  |  |           |
//   | HDD stack / PSU      |  |    NUC    |<- SATA bend clearance
//   |                      |  |           |
//   |----------------------|  |           |
//   | cable bay (open back)|  |           |
//   +----------------------   +-----------+
//        back
//
// Axes: X = width (tower on the left, NUC on the right), Y = depth
// (front -> back), Z = up. Origin at the front-left-bottom corner.
//
// Printed parts, all upright and without supports:
//   - bay: the tower's floor and its left, right and front walls, up to
//     the top of the drive stack, plus the NUC cradle hanging off the
//     right wall. Open top and back; the drives slide in from the back
//     onto their ledges. A tongue runs along the top of the walls.
//   - psu_tray: sits on the bay, its floor being the bay's roof. A groove
//     under it presses over the bay's tongue, whose crush ribs make it a
//     friction fit. The PSU screws to a front plate through the standard
//     TFX holes in its mains end; side walls and guide ribs hold it too.
//     Open top.
//   - nuc_clip, nuc_clip_back: hook over the tray's right wall at the
//     NUC's front and back edges and hold its top against the wall.
//   - fit_test: a short tongue and groove, to tune the friction fit.
// Screws: the fan (M3 heat-set inserts in the front wall), the drives
// (6-32 through the tower walls, from pockets in their outer faces) and the
// PSU (its 3 standard 6-32 screws through the tray's front plate).

part = "all"; // [assembly, all, bay, psu_tray, nuc_clip, nuc_clip_back, back_cover, top_cover, fit_test]
show_covers    = true;   // assembly: draw the back and top covers
show_hardware  = false;  // assembly: draw drives, PSU, NUC and fan
show_clearance = true;   // assembly: draw ghost volumes for cable / bend space

/* [Drives (3.5", SFF-8301)] */
hdd_w   = 101.6;
hdd_l   = 147;
hdd_h   = 26.1;
hdd_n   = 4;
hdd_gap = 8;     // vertical air gap between drives
// side mounting holes: from the drive's front end, and above its bottom
hdd_hole_y = [28.5, 130.1];
hdd_hole_z = 6.35;

/* [PSU] */
psu_w       = 84;
psu_l       = 175;
psu_h       = 65;
psu_cable   = 25;  // room for the DC cables, PSU back end -> tray's back edge

/* [NUC] */
nuc_l          = 216; // standing height
nuc_w          = 116; // runs along Y
nuc_t          = 28;  // runs along X
nuc_cradle_h   = 20;  // lifts the front-I/O end off the table
nuc_fit        = 0.5; // clearance around the NUC in the cradle / clip
sata_clear     = 40;  // bend room off the NUC's open face
nuc_back_clear = 20;  // room for the SATA loop around the NUC's back edge
nuc_win_gap    = 5;   // NUC's back edge -> front of the cable window

/* [Fan] */
fan_s       = 92;
fan_t       = 25;
fan_gap     = 5;    // front wall -> front of the drives
fan_hole_sp = 82.5; // fan screw spacing

/* [Frame] */
wall        = 4;   // wall thickness
bar         = 10;  // floor lattice bar width
edge_bar    = 14;  // floor lattice outer bars
floor_t     = 5;   // bay floor
tray_t      = 5.5; // tray floor: the groove plus a 1.25 mm roof over it
ledge       = 6;   // drive ledge reach under the drive (and its height, 45° underside)
hdd_fit     = 0.5; // side clearance per side between drive and tower wall
bay_min     = 40;  // minimum cable bay depth behind the drives
bed         = 220; // printer bed size, for the fit report

/* [Bay <-> tray] */
tongue_w    = 2;
tongue_h    = 4;
groove_fit  = 0.25; // per side, and above the tongue
// 45° lead-in at the groove's mouth, this much wider per side. At
// (wall - tongue_w) / 2 - groove_fit it spans the whole wall top, so the
// tray seats on the wall's two top edges and centres itself.
groove_lead = 0.75;
// Crush ribs on the tongue's sides make it a friction fit: they reach
// `crush` past the groove's wall and deform as the tray is pressed on.
// Tune with part = "fit_test".
crush       = 0.15;
rib_r       = 0.8;
rib_sp      = 40;   // rib spacing along the tongue

/* [Tray corner tabs] */
// Thin discs at the tray floor's corners that hold them down on the bed
// against warping; snap them off after printing.
tab_d       = 12;
tab_t       = 0.4;

/* [PSU mounting] */
// The PSU (TFX12V) screws to a front plate through the 3 standard 6-32
// holes in its mains face. Positions on that face as seen from the
// front of the NAS, fan up: [x from its left edge, z from its bottom],
// from the TFX12V design guide (fig. 9), which matched measurements.
psu_plate_t = 2;   // thin, like the steel panel the PSU's screws expect
psu_holes   = [[9, 12.8], [9, 56.8], [79.8, 28.8]];
// TFX chassis cutout (fig. 12): x, z, width, height on the face; here it
// stays open to the top so the plate prints without a bridge
psu_win     = [9, 6.3, 70.8, 57];
psu_pad_r   = 5.5; // plate around each screw hole
psu_hole_d  = 4.2; // loose 6-32 clearance: the spec is for an 85 mm face, ours is 84
guide_y     = [60, 120];  // clear of the NUC clips' inner legs
guide_l     = 10;
guide_h     = 20;
guide_fit   = 0.5;

/* [Tray wall windows] */
// Pointed-arch windows in both tray walls, between posts at the front,
// at the guide ribs and at the back.
twin_post   = 10;  // front / back posts
twin_bottom = 8;   // rail above the tray floor
twin_top    = 18;  // rail along the top: the NUC clips hook over it

/* [Covers] */
// The tray gets a vented back wall just behind the bay's back edge; a
// lower back cover closes the bay's open back below it, and a top cover
// closes the tray.
cover_t     = 2.5; // tray back wall and cover plates
cover_lip   = 2;   // lips and channel walls
cover_lip_h = 5;   // top cover's lips, below its plate
cover_fit   = 0.2; // per side, around the walls the lips / channels meet
chan_d      = 10;  // lower cover's channels, along the bay walls' ends
chan_bump   = 0.2; // crush ribs in the channels: interference
grille_slot = 4;
grille_bar  = 3;

/* [NUC clip] */
clip_t      = 3;
clip_l      = 12;  // along Y, in front of the NUC
clip_drop   = 15;  // how far it reaches down from the wall top
clip_reach  = 10;  // finger length onto the NUC's open face
clip_fit    = 0.2;

/* [Screws] */
insert_d    = 4.0; // M3 heat-set insert for the fan: check your inserts' spec
// Drive screws (6-32, ~4.8 mm thread under the head): each hole sits in
// a flat-bottomed pocket that leaves hdd_screw_wall of plastic, like a
// steel case wall.
hdd_hole_d     = 4.2; // loose 6-32 clearance
hdd_pocket_d   = 10;  // room for the head and a screwdriver
hdd_screw_wall = 1.5;

$fn = 48;

// ---- derived ----------------------------------------------------------
eps = 0.01;

in_w    = hdd_w + 2 * hdd_fit;     // tower interior width
tower_w = in_w + 2 * wall;
width   = tower_w + nuc_fit + nuc_t + sata_clear;
// The PSU side and the drive side (front wall + drives + cable bay; the
// back is open) each need some depth: the larger one sets it.
depth   = max(psu_plate_t + psu_l + psu_cable, wall + fan_gap + hdd_l + bay_min);

hdd_x  = wall + hdd_fit;
hdd_y  = wall + fan_gap;
bay_y  = hdd_y + hdd_l;               // front of the cable bay
bay_d  = depth - bay_y;
bottom_gap = ledge + 2;               // lowest drive's ledges clear the floor
function hdd_z(i) = floor_t + bottom_gap + i * (hdd_h + hdd_gap);

// Top of the bay = where the tray sits: an air gap above the top drive.
bay_top = hdd_z(hdd_n - 1) + hdd_h + hdd_gap;
psu_z   = bay_top + tray_t;
psu_x   = wall + (in_w - psu_w) / 2;
psu_y   = psu_plate_t;

// Cable window in the right wall, over the cable bay, with a 45° pointed
// top so it prints without support.
win_y0   = bay_y;
win_y1   = depth - edge_bar;
win_z0   = floor_t + edge_bar;
win_apex = bay_top - 10;

// The NUC stands in front of the cable window, so the SATA cables come
// around its back edge straight into the window.
nuc_x = tower_w + nuc_fit;
nuc_y = win_y0 - nuc_win_gap - nuc_w;
nuc_z = nuc_cradle_h;
nuc_h_total = nuc_z + nuc_l;
cradle_cw = 4;                                  // cradle wall thickness
bay_w = nuc_x + nuc_t + nuc_fit + cradle_cw;    // bay part, incl. the cradle

// The tray's walls reach the top of the PSU or of the standing NUC,
// whichever is higher, so the clip can hold the NUC.
top_z  = max(psu_z + psu_h, nuc_h_total);
height = top_z;

fan_x  = wall + (in_w - fan_s) / 2;
fan_cx = fan_x + fan_s / 2;
fan_cz = (hdd_z(0) + hdd_z(hdd_n - 1) + hdd_h) / 2;  // centred on the drives
fan_z  = fan_cz - fan_s / 2;

clip_y0 = nuc_y - nuc_fit - clip_l;
clip_x0 = tower_w - wall - clip_fit - clip_t;   // inner leg, inside the tray

assert(bay_d >= bay_min, "Cable bay too shallow");
assert(psu_w <= in_w, "PSU wider than the tower interior");
assert(fan_s <= in_w, "Fan wider than the tower interior");
assert(ledge < hdd_gap, "Ledges would hit the drive below: reduce ledge or raise hdd_gap");
assert(fan_z >= floor_t, "Fan does not fit above the floor");
assert(fan_z + fan_s <= bay_top, "Fan taller than the bay");
assert(fan_cz + (fan_s - 6) / 2 * sqrt(2) < bay_top - 5, "Fan opening's point runs into the top of the wall");
assert(win_apex - (win_y1 - win_y0) / 2 > win_z0, "Cable window too short for its arch");
assert(tongue_w < wall, "Tongue wider than the wall");
assert(tray_t - (tongue_h + groove_fit) >= 1.2, "Groove leaves the tray floor too thin");
assert(psu_x - guide_fit > wall, "No room for the PSU guide ribs");
assert(clip_x0 > psu_x + psu_w, "NUC clip's inner leg hits the PSU");
assert(nuc_h_total <= top_z, "NUC taller than the tray walls");
assert(clip_y0 >= 0, "Front NUC clip runs off the front of the tray");
assert(min(guide_y) - guide_l / 2 > clip_y0 + clip_l
       && max(guide_y) + guide_l / 2 < nuc_y + nuc_w + nuc_fit,
       "PSU guide ribs hit the NUC clips' inner legs");

echo(str("Footprint incl. SATA bend room W x D x H: ", width, " x ", depth, " x ", height, " mm"));
echo(str("Bay: ", bay_w, " x ", depth, " x ", bay_top + tongue_h,
         " mm; tray: ", tower_w, " x ", back_y, " x ", top_z - bay_top, " mm"));
echo(str("Cable bay depth: ", bay_d, " mm"));
echo(str("Bay fits a ", bed, " mm bed: ", bay_w <= bed && depth <= bed));

// ---- helpers ----------------------------------------------------------

// 2D rectangle w x h with an nx x ny grid of windows, leaving bars of
// width `edge` around them and `bar` between them.
module lattice(w, h, nx, ny, edge = bar) {
    cw = (w - 2 * edge - (nx - 1) * bar) / nx;
    ch = (h - 2 * edge - (ny - 1) * bar) / ny;
    difference() {
        square([w, h]);
        for (i = [0 : nx - 1], j = [0 : ny - 1])
            translate([edge + i * (cw + bar), edge + j * (ch + bar)])
                square([cw, ch]);
    }
}

// A straight run of tongue along Y, w wide, optionally with crush ribs
// on both sides. The ribs taper to nothing at the top to lead it in.
module tongue_seg(l, w, h, ribs) {
    p = groove_fit + crush;   // how far a rib stands off the tongue's face
    cube([w, l, h]);
    if (ribs)
        for (y = [rib_sp / 2 : rib_sp : l - rib_sp / 2 + eps], s = [0, 1])
            translate([s == 0 ? rib_r - p : w - rib_r + p, y, 0]) {
                cylinder(r = rib_r, h = h - 1);
                translate([0, 0, h - 1]) cylinder(r1 = rib_r, r2 = rib_r - p, h = 1);
            }
}

// The tongue / groove path: along the top of the left, front and right
// walls, centred on them.
module tongue_path(w, h, z, ribs = false) {
    o = (wall - w) / 2;
    translate([o, o, z]) {
        tongue_seg(depth - o, w, h, ribs);
        translate([tower_w - wall, 0, 0]) tongue_seg(depth - o, w, h, ribs);
        translate([tower_w - 2 * o, 0, 0]) rotate([0, 0, 90]) tongue_seg(tower_w - 2 * o, w, h, ribs);
    }
}

// ---- bay --------------------------------------------------------------

// Cradle the NUC stands in: it hangs off the tower's right wall and
// stands on the table. The NUC rests on its front-I/O end on ledges at
// its four corners, held against the wall by corner posts on its open
// face; between the corners it's open, so air reaches the NUC's bottom
// end and open face. Low end walls stop it sliding along Y, covering
// only the bottom stop_rise of the exhaust grilles.
module nuc_cradle() {
    cw     = cradle_cw;
    ledge  = 4;   // ledge width under the NUC
    corner = 15;  // ledge / post length along Y at each corner
    grip   = 15;  // how far the posts reach up the NUC
    stop_rise = 5;
    x1 = nuc_x + nuc_t + nuc_fit;   // NUC's open face
    for (y = [nuc_y - nuc_fit - cw, nuc_y + nuc_w + nuc_fit])
        translate([tower_w, y, 0]) cube([x1 + cw - tower_w, cw, nuc_z + stop_rise]);
    for (y0 = [nuc_y - nuc_fit, nuc_y + nuc_w + nuc_fit - corner]) {
        translate([tower_w, y0, 0]) cube([nuc_fit + ledge, corner, nuc_z]);
        translate([x1 - ledge, y0, 0]) cube([ledge, corner, nuc_z]);
        translate([x1, y0, 0]) cube([cw, corner, nuc_z + grip]);
    }
}

// Drive ledges: the drives slide in from the back and sit on these. The
// 45° underside prints without support.
module drive_ledges(side) {
    for (i = [0 : hdd_n - 1])
        translate([side == 0 ? wall : tower_w - wall, hdd_y + hdd_l, hdd_z(i)])
            mirror([side, 0, 0]) rotate([90, 0, 0]) linear_extrude(hdd_l)
                polygon([[0, 0], [ledge, 0], [0, -ledge]]);
}

// 6-32 holes for the drives' side mounting holes, through a wall at
// x0 .. x0 + wall. Each sits in a flat-bottomed pocket in the wall's
// outer face (+X for the right wall, -X for the left), which leaves only
// hdd_screw_wall of plastic, so the drives' short screws reach.
module drive_screws(x0, outer_plus_x) {
    pocket = wall - hdd_screw_wall;
    for (i = [0 : hdd_n - 1], y = hdd_hole_y)
        translate([x0, hdd_y + y, hdd_z(i) + hdd_hole_z]) {
            translate([-eps, 0, 0]) rotate([0, 90, 0]) cylinder(d = hdd_hole_d, h = wall + 2 * eps);
            translate([outer_plus_x ? wall - pocket : -eps, 0, 0]) rotate([0, 90, 0])
                cylinder(d = hdd_pocket_d, h = pocket + eps);
        }
}

// Fan opening: a circle with a 45° pointed top (teardrop), so the wall
// prints without support or bridging; a plain circle this big would sag
// at the top. The point pokes a little above the fan's frame.
module fan_opening() {
    r = (fan_s - 6) / 2;
    hull() {
        circle(r);
        translate([0, r * sqrt(2)]) square(eps, center = true);
    }
}

// Arched cable window, drawn as (y, z).
module cable_window() {
    w = win_y1 - win_y0;
    hull() {
        translate([win_y0, win_z0]) square([w, win_apex - w / 2 - win_z0]);
        translate([win_y0 + w / 2, win_apex]) square(eps, center = true);
    }
}

module bay() {
    difference() {
        union() {
            // floor under the tower only: it ties the walls together at the
            // bottom, as the back is open
            linear_extrude(floor_t) lattice(tower_w, depth, 2, 4, edge_bar);
            // left, right and front walls
            translate([0, 0, floor_t]) {
                cube([wall, depth, bay_top - floor_t]);
                translate([tower_w - wall, 0, 0]) cube([wall, depth, bay_top - floor_t]);
                cube([tower_w, wall, bay_top - floor_t]);
            }
            drive_ledges(0);
            drive_ledges(1);
            tongue_path(tongue_w, tongue_h, bay_top, ribs = true);
            nuc_cradle();
        }
        // fan opening and its screws: M3 inserts pressed in from the front
        translate([fan_cx, wall + eps, fan_cz]) rotate([90, 0, 0])
            linear_extrude(wall + 2 * eps) fan_opening();
        for (dx = [-1, 1], dz = [-1, 1])
            translate([fan_cx + dx * fan_hole_sp / 2, -eps, fan_cz + dz * fan_hole_sp / 2])
                rotate([-90, 0, 0]) cylinder(d = insert_d, h = wall + 2 * eps);
        translate([tower_w - wall - eps, 0, 0]) rotate([90, 0, 90])
            linear_extrude(wall + 2 * eps) cable_window();
        drive_screws(0, false);           // outer face at -X
        drive_screws(tower_w - wall, true);
    }
}

// ---- PSU tray ---------------------------------------------------------

// Front plate the PSU's mains end screws to. It is the TFX chassis
// cutout made into a frame between the tray walls: open from the
// cutout's bottom edge up, so no bridge, with a pad around each screw
// hole whose underside rises from the frame at 45°. Drawn as (x, z).
module psu_front_plate_2d() {
    difference() {
        union() {
            difference() {
                translate([wall, psu_z]) square([in_w, psu_h]);
                translate([psu_x + psu_win[0], psu_z + psu_win[1]]) square([psu_win[2], psu_h]);
            }
            for (h = psu_holes)
                translate([psu_x + h[0], psu_z + h[1]]) hull() {
                    circle(psu_pad_r);
                    translate([0, -psu_pad_r * sqrt(2)]) square(eps, center = true);
                }
        }
        for (h = psu_holes) translate([psu_x + h[0], psu_z + h[1]]) circle(d = psu_hole_d);
    }
}

// The groove's 45° lead-in: a run along Y centred on x = 0, rising from
// z = 0, groove_lead wider per side at the bottom than the groove.
module lead_seg(l) {
    wt = tongue_w + 2 * groove_fit;
    wb = wt + 2 * groove_lead;
    hull() {
        translate([-wb / 2, 0, 0]) cube([wb, l, eps]);
        translate([-wt / 2, 0, groove_lead - eps]) cube([wt, l, eps]);
    }
}

// Lead-in along the groove path: left, right and front walls.
module groove_lead_path(z) {
    translate([0, 0, z - eps]) {
        for (x = [wall / 2, tower_w - wall / 2]) translate([x, -1, 0]) lead_seg(depth + 2);
        translate([-1, wall / 2, 0]) rotate([0, 0, -90]) lead_seg(tower_w + 2);
    }
}

// Y spans of the tray wall windows: between the front post, the guide
// ribs and the back post.
twin_spans = [
    [twin_post, guide_y[0] - guide_l / 2],
    [guide_y[0] + guide_l / 2, guide_y[1] - guide_l / 2],
    [guide_y[1] + guide_l / 2, depth - twin_post]
];
twin_z0 = psu_z + twin_bottom;
twin_z1 = top_z - twin_top;   // apex height
for (s = twin_spans)
    assert(twin_z1 - (s[1] - s[0]) / 2 - twin_z0 >= 5, "Tray wall window too wide for its height");

// The windows, drawn as (y, z): a rectangle with a 45° pointed top, so
// they print without support.
module tray_windows_2d() {
    for (s = twin_spans) {
        w = s[1] - s[0];
        hull() {
            translate([s[0], twin_z0]) square([w, twin_z1 - w / 2 - twin_z0]);
            translate([s[0] + w / 2, twin_z1]) square(eps, center = true);
        }
    }
}

// Vertical slots with 45° pointed tops filling a w x h rectangle, in
// `rows` rows, drawn as 2D. Pointed tops print without support when the
// grille stands upright, and do no harm when it prints flat.
module grille_2d(w, h, rows = 1) {
    n  = floor((w + grille_bar) / (grille_slot + grille_bar));
    x0 = (w - n * grille_slot - (n - 1) * grille_bar) / 2;
    sh = (h - (rows - 1) * grille_bar) / rows;
    for (i = [0 : n - 1], j = [0 : rows - 1])
        translate([x0 + i * (grille_slot + grille_bar), j * (sh + grille_bar)]) hull() {
            square([grille_slot, sh - grille_slot / 2]);
            translate([grille_slot / 2, sh]) square(eps, center = true);
        }
}

back_y = depth + cover_t;   // outer face of the tray's back wall and the lower cover

module psu_tray() {
    difference() {
        union() {
            translate([0, 0, bay_top]) linear_extrude(tray_t) lattice(tower_w, depth, 2, 4, edge_bar);
            for (x = [0, tower_w], y = [0, back_y])
                translate([x, y, bay_top]) cylinder(d = tab_d, h = tab_t);
            // vented back wall, behind the bay's back edge so the PSU keeps
            // its cable room; its floor strip carries it
            difference() {
                translate([0, depth, bay_top]) cube([tower_w, cover_t, top_z - bay_top]);
                translate([wall + 6, back_y + eps, psu_z + 5]) rotate([90, 0, 0])
                    linear_extrude(cover_t + 2 * eps) grille_2d(in_w - 12, top_z - 8 - psu_z - 5);
            }
            translate([0, depth, bay_top]) cube([tower_w, cover_t, tray_t]);
            // side walls
            for (x = [0, tower_w - wall])
                translate([x, 0, bay_top]) cube([wall, depth, top_z - bay_top]);
            translate([0, psu_plate_t, 0]) rotate([90, 0, 0])
                linear_extrude(psu_plate_t) psu_front_plate_2d();
            // guide ribs either side of the PSU
            for (y = guide_y) {
                translate([wall, y - guide_l / 2, psu_z])
                    cube([psu_x - guide_fit - wall, guide_l, guide_h]);
                translate([psu_x + psu_w + guide_fit, y - guide_l / 2, psu_z])
                    cube([tower_w - wall - psu_x - psu_w - guide_fit, guide_l, guide_h]);
            }
        }
        // groove over the bay's tongue, with its lead-in
        translate([0, 0, -eps]) tongue_path(tongue_w + 2 * groove_fit, tongue_h + groove_fit + eps, bay_top);
        groove_lead_path(bay_top);
        for (x = [0, tower_w - wall])
            translate([x - eps, 0, 0]) rotate([90, 0, 90])
                linear_extrude(wall + 2 * eps) tray_windows_2d();
    }
}

// ---- covers -----------------------------------------------------------

// Closes the bay's open back, below the tray's back wall and flush with
// it: a plate with a grille for the drives' exhaust, and on its inside
// two channels that slide over the back ends of the bay's walls, gripping
// them with crush ribs. Pull it off to slide drives in or out.
module back_cover() {
    ow = cover_fit + cover_lip;    // channel wall + gap, either side of a bay wall
    x0 = -ow;
    w  = tower_w + 2 * ow;
    p  = cover_fit + chan_bump;    // rib stand-off from the channel wall
    r  = 0.8;
    difference() {
        translate([x0, depth, 0]) cube([w, cover_t, bay_top]);
        translate([x0 + 8, back_y + eps, 10]) rotate([90, 0, 0])
            linear_extrude(cover_t + 2 * eps) grille_2d(w - 16, bay_top - 20, 2);
    }
    for (wx = [0, tower_w - wall]) {
        outside = wx == 0 ? -ow : tower_w + cover_fit;
        inside  = wx == 0 ? wall + cover_fit : tower_w - wall - cover_fit - cover_lip;
        // channel walls: full height outside the bay wall; inside, clear
        // of the bay's floor
        translate([outside, depth - chan_d, 0]) cube([cover_lip, chan_d, bay_top]);
        translate([inside, depth - chan_d, floor_t + 1])
            cube([cover_lip, chan_d, bay_top - floor_t - 1]);
        // crush ribs on both channel walls, facing the bay wall
        for (s = [0, 1])
            translate([s == 0 ? wx - cover_fit - r + p : wx + wall + cover_fit + r - p,
                       depth - chan_d / 2, floor_t + 1])
                cylinder(r = r, h = bay_top - floor_t - 1);
    }
}

// Closes the tray's top: a plate with a grille for the PSU's exhaust,
// with lips below it just inside the side walls and the back wall so it
// can't slide. It is notched where the NUC clips hook over the right
// wall, and its right lip stops short of their inner legs.
module top_cover() {
    clip_ys = [clip_y0, nuc_y + nuc_w + nuc_fit];   // both clips' front edges
    lz = top_z - cover_lip_h;
    notch = 0.5;
    difference() {
        translate([0, 0, top_z]) cube([tower_w, back_y, cover_t]);
        translate([8, 10, top_z - eps]) linear_extrude(cover_t + 2 * eps)
            grille_2d(tower_w - 16, back_y - 20, 3);
        for (cy = clip_ys)
            translate([clip_x0 - notch, cy - notch, top_z - eps])
                cube([tower_w, clip_l + 2 * notch, cover_t + 2 * eps]);
    }
    // left lip
    translate([wall + cover_fit, 10, lz]) cube([cover_lip, depth - 20, cover_lip_h]);
    // right lip, in pieces between the clips
    rx = tower_w - wall - cover_fit - cover_lip;
    cuts = [10, for (cy = clip_ys) each [cy - notch - 1, cy + clip_l + notch + 1], depth - 10];
    for (k = [0 : 2 : len(cuts) - 1])
        translate([rx, cuts[k], lz]) cube([cover_lip, cuts[k + 1] - cuts[k], cover_lip_h]);
    // back lip, inside the back wall
    translate([wall + 10, depth - cover_fit - cover_lip, lz]) cube([in_w - 20, cover_lip, cover_lip_h]);
}

// ---- NUC clip ---------------------------------------------------------

// Hooks over the tray's right wall in front of the NUC: an inner leg
// inside the tray, a bridge over the wall top, an arm down the wall's
// outer face across the NUC's front edge, and a finger onto the NUC's
// open face. It covers the top clip_drop of the NUC's front exhaust
// grille. The back clip is its mirror image, at the NUC's back edge,
// where it shares the top of the SATA loop's space.
module nuc_clip() {
    z0 = top_z - clip_drop;
    xf = nuc_x + nuc_t + nuc_fit;   // NUC's open face
    translate([0, clip_y0, 0]) {
        translate([clip_x0, 0, z0]) cube([clip_t, clip_l, clip_drop + clip_t]);     // inner leg
        translate([clip_x0, 0, top_z]) cube([xf + clip_t - clip_x0, clip_l, clip_t]); // bridge
        translate([tower_w + clip_fit, 0, z0]) cube([xf + clip_t - tower_w - clip_fit, clip_l, clip_drop]); // arm
    }
    translate([xf, clip_y0, z0]) cube([clip_t, clip_l + nuc_fit + clip_reach, clip_drop + clip_t]); // finger
}

module nuc_clip_back() {
    c = nuc_y + nuc_w / 2;
    translate([0, 2 * c, 0]) mirror([0, 1, 0]) nuc_clip();
}

// A short tongue and a short groove, to tune groove_fit / crush on your
// printer before printing the tray. The groove prints opening down, like
// the tray's, and can be tried on the bay's own tongue.
module fit_test() {
    l = 2 * rib_sp;
    b = 12;   // sample width
    cube([b, l, 5]);
    translate([(b - tongue_w) / 2, 0, 5]) tongue_seg(l, tongue_w, tongue_h, true);
    translate([b + 10, 0, 0]) difference() {
        cube([b, l, tray_t]);
        translate([(b - tongue_w) / 2 - groove_fit, -eps, -eps])
            cube([tongue_w + 2 * groove_fit, l + 2 * eps, tongue_h + groove_fit + eps]);
        translate([b / 2, -1, -eps]) lead_seg(l + 2);
    }
}

// ---- parts: in place, and laid flat for printing ----------------------

module part_in_place(name) {
    if      (name == "bay")           bay();
    else if (name == "psu_tray")      psu_tray();
    else if (name == "nuc_clip")      nuc_clip();
    else if (name == "nuc_clip_back") nuc_clip_back();
    else if (name == "back_cover")    back_cover();
    else if (name == "top_cover")     top_cover();
}

clip_print_h = clip_drop + clip_t;

module part_printed(name) {
    if (name == "bay")
        part_in_place(name);
    else if (name == "psu_tray")
        translate([0, 0, -bay_top]) part_in_place(name);
    else if (name == "nuc_clip")
        // stood on its front face: the finger grows upwards
        translate([-clip_x0, top_z + clip_t, -clip_y0]) rotate([90, 0, 0]) part_in_place(name);
    else if (name == "nuc_clip_back")
        translate([0, clip_print_h, 0]) mirror([0, 1, 0]) part_printed("nuc_clip");
    else if (name == "back_cover")
        // outer face down, channels up
        translate([cover_fit + cover_lip, 0, back_y]) rotate([-90, 0, 0]) part_in_place(name);
    else if (name == "top_cover")
        // upside down, lips up
        translate([0, back_y, top_z + cover_t]) rotate([180, 0, 0]) part_in_place(name);
    else if (name == "fit_test")
        fit_test();
}

printed_parts = ["bay", "psu_tray", "nuc_clip", "nuc_clip_back", "back_cover", "top_cover"];

// ---- hardware (for the assembly view only) ----------------------------

module hdd() {
    color("#3a3d42") cube([hdd_w, hdd_l, hdd_h]);
    // SATA connectors at the back end
    color("#c8a040") translate([hdd_w / 2 - 25, hdd_l, 2]) cube([40, 4, 8]);
}

module psu() {
    color("#b8bcc2") difference() {
        cube([psu_w, psu_l, psu_h]);
        translate([psu_w / 2, psu_l / 2, psu_h - 2]) cylinder(d = 60, h = 3);
    }
}

module fan() {
    color("#202020") difference() {
        cube([fan_s, fan_t, fan_s]);
        translate([fan_s / 2, -eps, fan_s / 2]) rotate([-90, 0, 0])
            cylinder(d = fan_s - 4, h = fan_t + 2 * eps);
    }
}

module nuc() {
    color("#1e2a44") cube([nuc_t, nuc_w, nuc_l]);
    // open (M.2) face, outwards
    color("#3d7a3d") translate([nuc_t - 0.5, 5, 5]) cube([1, nuc_w - 10, nuc_l - 10]);
}

module hardware() {
    for (i = [0 : hdd_n - 1]) translate([hdd_x, hdd_y, hdd_z(i)]) hdd();
    translate([psu_x, psu_y, psu_z]) psu();
    translate([fan_x, -fan_t, fan_z]) fan();
    translate([nuc_x, nuc_y, nuc_z]) nuc();
}

module clearances() {
    // SATA bend off the NUC's open face
    %translate([nuc_x + nuc_t, nuc_y, nuc_z]) cube([sata_clear, nuc_w, nuc_l]);
    // loop around the NUC's back edge
    %translate([nuc_x, nuc_y + nuc_w, nuc_z]) cube([nuc_t + sata_clear, nuc_back_clear, nuc_l]);
    // cable bay
    %translate([wall, bay_y, floor_t]) cube([in_w, bay_d, bay_top - floor_t]);
    // PSU DC cable room
    %translate([psu_x, psu_y + psu_l, psu_z]) cube([psu_w, depth - psu_y - psu_l, psu_h]);
}

// ---- views ------------------------------------------------------------

part_colors = ["#e07a2e", "#c9652a", "#eb9450"];

module assembly() {
    for (i = [0 : len(printed_parts) - 1])
        if (show_covers || (printed_parts[i] != "back_cover" && printed_parts[i] != "top_cover"))
            color(part_colors[i % len(part_colors)]) part_in_place(printed_parts[i]);
    if (show_hardware) hardware();
    if (show_clearance) clearances();
}

// Every printed part laid out on bed-sized cells.
module all_parts() {
    for (i = [0 : len(printed_parts) - 1])
        translate([i * (bed + 20), 0, 0]) {
            color(part_colors[i % len(part_colors)]) part_printed(printed_parts[i]);
            %translate([0, 0, -1]) cube([bed, bed, 1]);
        }
}

if (part == "assembly") assembly();
else if (part == "all") all_parts();
else part_printed(part);
