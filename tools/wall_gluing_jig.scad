//dimension of the alignment column 90 degree legs, mm
aligment_col_90deg_leg=43;	
//height of the alignment column, includes height of the base, mm
alignment_col_height=86;		
//height of the base, mm
base_height=26;
// offset of the alignment column to make the 90 degree ledges, mm		
margin=8;	
//diameter of the corner glue-avoidance indent, mm
inset_diameter=5;	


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

union() {
	translate([margin,margin,0]) 
		alignment_column(
			d=aligment_col_90deg_leg, 
			h=alignment_col_height, 
			i=inset_diameter
		);
	cube([	aligment_col_90deg_leg+margin, 
			aligment_col_90deg_leg+margin, 
			base_height
		]);
}
		
		