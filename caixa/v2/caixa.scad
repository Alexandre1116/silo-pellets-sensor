// WPSE306N | mm | provisional. z=0 acoustic face. +Y towards cable storage.
// Export with openscad -D 'part="body"' -o body.stl caixa.scad (or lid, print_all, preview, assembled)
// Sources: shop.pimoroni.com/products/ultrasonic-distance-sensor (49x22x19, photos);
// esr.co.uk/arduino/vma306.htm (45x20). Pitch estimated from photos and 2.54 mm header.
// v2. Fit ESP backside onto lid plinth with 1 mm insulating foam tape, USB at -Y.
// Strain-relieve USB to the silo lid outside. Insulate splices. Keep loose wires off snaps.
// Attach a short independent safety tether through BOTH rear eyes. Test off silo first.
part="print_all";
pcbX=49; pcbY=22; pcbT=1.6; boardGap=1.3; // max envelope, smaller 45x20 locates on cans
canD=16; pitch=25.6; canH=11; radial=0.95; pitchAllowance=0.6;
face=1.6; seat=5; stopPlay=0.85; padX=20; padY=8; padD=3.2;
headerPitch=2.54; pins=5; dupont=14; insulator=3; bend=7;
espX=18; espY=22.52; espT=1.6; espGap=.8; foam=1; stand=2.4; spine=10;
usbW=14; usbH=9; usbOver=1.5; usbZ=1.65; edgeGap=.55; fenceT=1.25;
wall=1.8; cover=2; radius=3.4; depth=30; frontMargin=6.8;
wireR=6.7; straight=29; bundle=3.6; loopZ=16; rearClear=2;
clipT=1.6; clipW=10; clipL=17; gap=.32; ridge=.85; preload=.12; ramp=.65; land=.5; lead=1.3; root=1.6;
lipT=1.25; lipH=2.6; lipGap=.32; ear=7; eyeD=3.4; earH=9;
plateGap=8; eps=.02; $fn=64;
X=pcbX+2*boardGap; Y=frontMargin+pcbY+dupont+insulator+bend;
W=X+2*wall; D=Y+2*wall; H=face+depth; R=radius-wall;
sx=wall+boardGap+pcbX/2; sy=wall+frontMargin+pcbY/2;
ex=W/2; ey=wall+edgeGap; ez=H-stand-foam-espT; bore=canD+2*radial;
portZ=ez-usbZ; slotBottom=portZ-usbH/2; cap=H-portZ-usbH/2;
loopY=D-wall-rearClear-wireR-bundle/2;
assert(H-seat-pcbT>=dupont+insulator+bend && cap>0 && seat>face && seat<canH);
assert(ey+espY+espGap+fenceT<sy+pcbY/2-headerPitch && ex-espX/2-espGap-fenceT>sx-padX+padD/2);
assert(loopY-wireR-bundle/2>sy+pcbY/2+headerPitch && straight+2*wireR+bundle<X);
assert(radial>pitchAllowance/2 && pitch>bore && padX-padD/2>headerPitch*pins/2);
assert(clipL>lipH+lead+land+ramp && ridge>gap && preload>0 && preload<ramp);
assert(2*W+plateGap+2*(gap+ridge+clipT)<180 && D+ear<180,"rotate plate or export separately");
echo(shell=[W,D,H+cover], envelope=[W+2*(gap+ridge+clipT),D+ear,H+cover], sensor=[sx,sy], esp=[ex,ey,ez],portZ=portZ,loop=[loopY,loopZ,2*straight+2*PI*wireR]);
module box(x,y,z,a,b,c) translate([x,y,z]) cube([a,b,c]);
module roundRect(x,y,w,d,r,z,h) translate([x+r,y+r,z]) linear_extrude(h) offset(r=r) square([w-2*r,d-2*r]);
// profile in outward distance and z; runs along y
module section(points,w) translate([0,w/2,0]) rotate([90,0,0]) linear_extrude(w) polygon(points);
module sides() for(i=[0,1]) translate([i*W,0,0]) scale([2*i-1,1,1]) children();
module clips() sides() for(y=[D*.22,D*.78]) translate([0,y,0]) children();
// Complementary ramps. At closure the ridge pushes each cantilever out by preload.
module catch() translate([0,0,H-clipL]) section([[-eps,-eps*ramp/ridge],[ridge,ramp],[ridge,ramp+land],[0,ramp+land+lead],[-eps,ramp+land+lead]],clipW+2);
module hook() translate([0,0,H-clipL]) section([[gap+ridge+clipT,-lead],[gap+ridge+clipT,clipL+cover],[-eps,clipL+cover],[-eps,clipL],[gap,clipL],[gap+ridge,clipL-root],[gap+ridge,ramp*(gap+ridge+preload)/ridge],[gap,ramp*(gap+preload)/ridge],[gap,-land],[gap+ridge,-lead]],clipW);
module rear() translate([0,D,0]) mirror([0,1,0]) children();
// Paired eyes on rear wall, thread BOTH to an independent lid anchor. Teardrop roof.
module eye(z) translate([W*.45,0,z]) rotate([0,0,-90]) difference(){
 box(-.5,-ear/2,0,ear+.5,ear,earH);
 translate([ear/2,0,earH/2]) rotate([90,0,0]) linear_extrude(ear+1,center=true) hull(){circle(d=eyeD); translate([0,eyeD*.7]) circle(d=.1);}
}
module pads(z,h) for(a=[-1,1],b=[-1,1]) translate([sx+a*padX,sy+b*padY,z]) cylinder(d=padD,h=h);
module body(){
 difference(){
 roundRect(0,0,W,D,radius,0,H);
 roundRect(wall,wall,X,Y,R,face,depth+eps);
 for(a=[-1,1]) translate([sx+a*pitch/2,sy,-eps]) cylinder(d=bore,h=face+2*eps);
 box(ex-usbW/2,-eps,slotBottom,usbW,wall+2*eps,H-slotBottom+eps);
 }
 pads(face-eps,seat-face+eps);
 clips() catch();
 // full-height lug starts on bed
 rear(){
 translate([W*.45,0,0]) box(-ear/2,-ear,0,ear,ear+.5,H-2*earH-4+eps);
 eye(H-earH*2-4);
 }
}
module lid(){
 roundRect(0,0,W,D,radius,H,cover);
 difference(){
 t=wall+lipGap;
 roundRect(t,t,W-2*t,D-2*t,R-lipGap,H-lipH,lipH+eps);
 box(t+lipT,t+lipT,H-lipH-eps,W-2*t-2*lipT,D-2*t-2*lipT,lipH+3*eps);
 box(ex-espX/2-espGap-fenceT-eps,t-eps,H-lipH-eps,espX+2*(espGap+fenceT+eps),lipT+2*eps,lipH+2*eps);
 }
 // Centre plinth leaves soldered pin rows free. Fences locate the board; foam retains it.
 box(ex-spine/2,ey,H-stand,spine,espY,stand+eps);
 for(i=[-1,1]) box(ex+i*(espX/2+espGap+fenceT/2)-fenceT/2,ey+2,ez, fenceT,espY-4,H-ez+eps);
 box(ex-spine/2,ey+espY+espGap,ez,spine,fenceT,H-ez+eps);
 box(ex-usbW/2+gap,eps,H-cap,usbW-2*gap,wall-eps,cap+eps);
 stop=seat+pcbT+stopPlay;
 pads(stop,H-stop+eps);
 clips() hook();
 // external lug stops outside body wall
 rear()  difference(){eye(H+cover-earH); box(W*.45-ear/2-eps,-gap,H-earH,ear+2*eps,1+gap,earH);}
}
module flatLid() translate([0,D,H+cover]) rotate([180,0,0]) lid();
module mock(){color("SeaGreen") box(sx-pcbX/2,sy-pcbY/2,seat,pcbX,pcbY,pcbT);
 for(a=[-1,1]) translate([sx+a*pitch/2,sy,seat-canH]){color("Silver") cylinder(d=canD,h=canH);color("#263141") translate([0,0,-.1]) cylinder(d=canD-2,h=.15);}
 for(i=[-2,-1,0,2]) color("#464646") box(sx+i*headerPitch-1.2,sy+pcbY/2,seat+pcbT,2.4,dupont+insulator,2.4);
 color("#d58532") translate([sx,loopY,loopZ]){
 for(i=[-1,1]){
 translate([i*straight/2,0,0]) rotate([0,0,-i*90]) rotate_extrude(angle=180) translate([wireR,0]) circle(d=bundle);
 translate([-straight/2,i*wireR,0]) rotate([0,90,0]) cylinder(d=bundle,h=straight);
 }}
}
module esp(){color("#293648") box(ex-espX/2,ey,ez,espX,espY,espT);
 color("Silver") box(ex-4.5,ey-usbOver,ez-2*usbZ,9,7,2*usbZ);
 color("#17191c") box(ex-3.8,ey-usbOver-.1,portZ-1,7.6,.2,2);
 color("#141e24") box(ex-3,ey+9,ez-1.5,6,6,1.5);
}
if(part=="body") body(); else if(part=="lid") flatLid();
else if(part=="print_all"){body();translate([W+plateGap,0,0]) flatLid();}
else if(part=="preview"){color("#47879c") body();mock();translate([W+plateGap,0,0]){color("#f1ba67") flatLid();translate([0,D,H+cover]) rotate([180,0,0]) esp();}}
else if(part=="assembled"){color("#47879c") body();mock();esp();color("#f1ba67") lid();}
else assert(false,"unknown part");
