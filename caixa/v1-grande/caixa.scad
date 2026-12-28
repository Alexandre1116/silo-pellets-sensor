// WPSE306N | mm | provisional. z=0 acoustic face. +Y towards cable storage.
// Export with openscad -D 'part="body"' -o body.stl caixa.scad (or lid, print_all, preview, assembled)
// Sources: shop.pimoroni.com/products/ultrasonic-distance-sensor (49x22x19, photos);
// esr.co.uk/arduino/vma306.htm (45x20). Pitch estimated from photos and 2.54 mm header.
// Install on bench. Seat cans first, secure insulated splices and optional ESP with foam tape.
// Route cable in an S around posts, lay into open slot. Seal gaps with electronics-safe neutral RTV.
// Close all six hooks; tether both eyes independently of mounting tape before overhead use.
part="print_all";
pcbX=49; pcbY=22; pcbT=1.6; boardGap=1.3; // max envelope, smaller 45x20 locates on cans
canD=16; pitch=25.6; canH=11; radial=0.95; pitchAllowance=0.6;
face=1.6; seat=5; stopPlay=0.85; padX=20; padY=8; padD=3.2;
headerPitch=2.54; pins=5; dupont=14; insulator=3; bend=7;
coilX=60; coilY=46; coilZ=26;
espX=18; espY=22.5; espGap=1.7; rail=1.6; railH=4; sideMargin=.5; exitShift=2.6; usbLane=12;
wall=1.8; cover=2; radius=3.4; depth=34; frontMargin=4;
slot=5.2; slotDepth=5.2; postD=5; postOffset=3; postStep=10;
clipT=1.6; clipW=10; clipL=17; gap=.32; ridge=.85; preload=.12; ramp=.65; land=.5; lead=1.3; root=1.6;
lipT=1.25; lipH=2.6; lipGap=.32; ear=7; eyeD=3.4; earH=9;
plateGap=8; eps=.02; $fn=64;
X=pcbX+2*boardGap+espX+2*espGap+2*rail+sideMargin;
Y=frontMargin+max(pcbY,espY)+dupont+insulator+bend+coilY+frontMargin;
W=X+2*wall; D=Y+2*wall; H=face+depth; R=radius-wall;
sx=wall+boardGap+pcbX/2; sy=wall+frontMargin+pcbY/2;
ex=wall+pcbX+2*boardGap+rail+espGap+espX/2; ey=wall+frontMargin+espGap;
cy=D-wall-frontMargin-coilY; cx=ex+exitShift; bore=canD+2*radial;
assert(depth+face-seat-pcbT>=dupont+insulator+bend && depth-lipH>=coilZ);
assert(X>=coilX && cx-postOffset-postD/2-wall>=coilX && seat>face && seat<canH);
assert(radial>pitchAllowance/2 && pitch>bore && padX-padD/2>headerPitch*pins/2);
assert(clipL>lipH+lead+land+ramp && ridge>gap && preload>0 && preload<ramp);
assert(2*W+plateGap+2*(gap+ridge+clipT)<180 && D+ear<180,"rotate plate or export separately");
echo(case=[W,D,H+cover], free=[coilX,coilY,coilZ], sensor=[sx,sy], esp=[ex,ey],projection=canH-seat);
module box(x,y,z,a,b,c) translate([x,y,z]) cube([a,b,c]);
module roundRect(x,y,w,d,r,z,h) translate([x+r,y+r,z]) linear_extrude(h) offset(r=r) square([w-2*r,d-2*r]);
// profile in outward distance and z; runs along y
module section(points,w) translate([0,w/2,0]) rotate([90,0,0]) linear_extrude(w) polygon(points);
module sides() for(i=[0,1]) translate([i*W,0,0]) scale([2*i-1,1,1]) children();
module clips() sides() for(y=[D*.18,D*.5,D*.82]) translate([0,y,0]) children();
// Complementary ramps. At closure the ridge pushes each cantilever out by preload.
module catch() translate([0,0,H-clipL]) section([[-eps,-eps*ramp/ridge],[ridge,ramp],[ridge,ramp+land],[0,ramp+land+lead],[-eps,ramp+land+lead]],clipW+2);
module hook() translate([0,0,H-clipL]) section([[gap+ridge+clipT,-lead],[gap+ridge+clipT,clipL+cover],[-eps,clipL+cover],[-eps,clipL],[gap,clipL],[gap+ridge,clipL-root],[gap+ridge,ramp*(gap+ridge+preload)/ridge],[gap,ramp*(gap+preload)/ridge],[gap,-land],[gap+ridge,-lead]],clipW);
// Paired eyes on front wall, thread BOTH to an independent lid anchor. Teardrop roof.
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
 box(cx-slot/2,D-wall-eps,H-slotDepth,slot,wall+2*eps,slotDepth+eps);
 }
 pads(face-eps,seat-face+eps);
 // PCB-free keepout above edge header. Optional ESP on insulating foam, USB towards +Y.
 for(i=[-1,1]) box(ex+i*(espX/2+espGap+rail/2)-rail/2,ey-espGap,face-eps,rail,espY+2*espGap,railH+eps);
 box(ex-espX/2-espGap-eps,ey-espGap-rail,face-eps,espX+2*espGap+2*eps,rail+eps,railH+eps);
 for(i=[1:3]) translate([cx+pow(-1,i)*postOffset,D-wall-i*postStep,face-eps]) cylinder(d=postD,h=depth-.45+eps);
 clips() catch();
 // full-height lug starts on bed
 translate([W*.45,0,0]) box(-ear/2,-ear,0,ear,ear+.5,H-2*earH-4+eps);
 eye(H-earH*2-4);
}
module lid(){
 roundRect(0,0,W,D,radius,H,cover);
 difference(){
 t=wall+lipGap;
 roundRect(t,t,W-2*t,D-2*t,R-lipGap,H-lipH,lipH+eps);
 box(t+lipT,t+lipT,H-lipH-eps,W-2*t-2*lipT,D-2*t-2*lipT,lipH+3*eps);
 box(cx-slot/2-1,D-wall-lipGap-lipT-eps,H-lipH-eps,slot+2,lipT+2*eps,lipH+2*eps);
 }
 stop=seat+pcbT+stopPlay;
 pads(stop,H-stop+eps);
 clips() hook();
 // external lug stops outside body wall
 difference(){eye(H+cover-earH); box(W*.45-ear/2-eps,-gap,H-earH,ear+2*eps,1+gap,earH);}
}
module flatLid() translate([0,D,H+cover]) rotate([180,0,0]) lid();
module mock(){color("SeaGreen") box(sx-pcbX/2,sy-pcbY/2,seat,pcbX,pcbY,pcbT);
 for(a=[-1,1]) translate([sx+a*pitch/2,sy,seat-canH]){color("Silver") cylinder(d=canD,h=canH);color("#263141") translate([0,0,-.1]) cylinder(d=canD-2,h=.15);}
 color("#273543") box(ex-espX/2,ey,face+1,espX,espY,pcbT);
 color("Silver") box(ex-usbLane/3,ey+espY-4,face+1+pcbT,usbLane*2/3,5,3);
 for(i=[-2,-1,0,2]) color("#464646") box(sx+i*headerPitch-1.2,sy+pcbY/2,seat+pcbT,2.4,dupont,2.4);
 for(i=[0:3]) color("#d58532") translate([wall+coilX/2,cy+coilY/2,face+4+i*3]) scale([1.32,1,1]) rotate_extrude() translate([18,0]) circle(d=2.4);
}
if(part=="body") body(); else if(part=="lid") flatLid();
else if(part=="print_all"){body();translate([W+plateGap,0,0]) flatLid();}
else if(part=="preview"){color("#47879c") body();mock();translate([W+plateGap,0,0]) color("#f1ba67") flatLid();}
else if(part=="assembled"){color("#47879c") body();mock();color("#f1ba67") lid();}
else assert(false,"unknown part");