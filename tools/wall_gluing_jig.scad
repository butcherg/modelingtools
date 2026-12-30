//dimension of the alignment column 90 degree legs
ad=10;	
//height of the alignment column, includes height of the base	
ah=30;		
//height of the base
bh=5;
// offset of the alignment column to make the 90 degree ledges		
margin=2;	
//inset of the corner glue-avoidance indent
inset=1.5;	


module alignment_column(d=10, h=50, i=1) {
	x=d*cos(45);
	y=d*sin(45);

	pts = [
		[0,0],
		[0,d],
		[x,y],
		[d,0]
	];

	difference() {
		linear_extrude(h) polygon(pts);
		cylinder(d=i, h=h*2, $fn=90);
		translate([x,y,0]) cylinder(d=i, h=h*2, $fn=90);
	}
}

translate([margin,margin,0]) alignment_column(d=ad, h=ah, i=inset);
cube([ad+margin, ad+margin, bh]);