// ============================================================================
// UNIT - IV: ORTHOGRAPHIC VIEWS USING CAD (COMPLETE 3D ANIMATED GUIDE)
// Optimized for APDE (Android Processing Development Environment) - P3D Mode
// Covers All Textbook Sections & Figures from Beginning to End:
//   Stage 1: Sec 4.1 - Basics of Orthographic Projection & Projectors (Fig 4.1)
//   Stage 2: Sec 4.2 - Principal Planes: V.P., H.P., A.V.P. & X-Y Line (Fig 4.2)
//   Stage 3: Sec 4.3 - Four Quadrants in 3D Space (Fig 4.3)
//   Stage 4: Sec 4.4(a) - First Angle Projection: 3D Inverted-L & 90° Unfold
//   Stage 5: Sec 4.4(b) - Third Angle Projection: 3D Inverted-L & 90° Unfold
//   Stage 6: Sec 4.5 - 1st vs 3rd Angle Comparison & BIS Symbols (Fig 4.5)
//   Stage 7: Sec 4.7(1,2) - Obtaining Front & Top Views: 3D Inverted-T (⊥)
//   Stage 8: Sec 4.7(3) - Complete 3-View Projection + A.V.P. Unfold: 3D Inverted-T
// ============================================================================

int stage = 1;
final int TOTAL_STAGES = 8;

// 3D Camera Orbit & Zoom Controls (Touch-friendly)
float rotX = -0.40;
float rotY = 0.48;
float zoom = 1.0;

// 90-degree Plane Unfolding Animation (0.0 = 3D planes, 1.0 = flat 2D sheet)
float unfold = 0.0;
float targetUnfold = 0.0;
boolean autoUnfold = false;
float autoTimer = 0.0;

// Continuous 3D Projection Pulse Animation (0.0 -> 1.0 loop)
float projPulse = 0.0;

// Toggles for projection lines and rays of sight
boolean showProjectors = true;
boolean showRays = true;

// Touch interaction state
int dragMode = 0; // 0 = none, 1 = orbit 3D, 2 = unfold slider
float prevTouchX, prevTouchY;
int pressedBtnId = 0;
int pressFeedbackFrames = 0;

// Responsive UI layout coordinates
float btnPrevX, btnPrevY, btnPrevW, btnPrevH;
float btnNextX, btnNextY, btnNextW, btnNextH;
float btnProjX, btnProjY, btnProjW, btnProjH;
float btnAutoX, btnAutoY, btnAutoW, btnAutoH;
float btnResetX, btnResetY, btnResetW, btnResetH;
float btnZoomInX, btnZoomInY, btnZoomOutX, btnZoomOutY, btnZoomSize;
float sliderX, sliderY, sliderW, sliderH;
float pillBarX, pillBarY, pillBarW, pillBarH;

void settings() {
  fullScreen(P3D);
}

void setup() {
  smooth(4);
  textAlign(LEFT, TOP);
}

void draw() {
  background(15, 23, 42); // Engineering blueprint slate

  // Continuous 3D projection ray pulse
  projPulse = (projPulse + 0.016) % 1.0;

  if (pressFeedbackFrames > 0) {
    pressFeedbackFrames--;
    if (pressFeedbackFrames == 0) pressedBtnId = 0;
  }

  // Update 90-degree plane unfolding animation
  if (autoUnfold && hasUnfoldFeature(stage)) {
    autoTimer += 0.024;
    targetUnfold = 0.5 - 0.5 * cos(autoTimer); // Smooth 0° -> 90° -> 0°
  }
  unfold = lerp(unfold, targetUnfold, 0.14);

  // Balanced 3D Studio Lighting so every face has clear shading
  ambientLight(118, 124, 136);
  directionalLight(165, 172, 185, -0.45, 0.65, -0.60);
  directionalLight(72, 82, 102, 0.55, -0.45, 0.50);

  // Center 3D Scene with responsive portrait/landscape scaling
  pushMatrix();
  float baseScale = min(width / 255.0, height / 435.0) * zoom;
  translate(width * 0.5, height * 0.48, 0);
  scale(baseScale);
  rotateX(rotX);
  rotateY(rotY);

  switch (stage) {
    case 1: drawStage1_Basics(); break;
    case 2: drawStage2_Planes(); break;
    case 3: drawStage3_FourQuadrants(); break;
    case 4: drawStage4_FirstAngle3D(); break;
    case 5: drawStage5_ThirdAngle3D(); break;
    case 6: drawStage6_BISSymbols(); break;
    case 7: drawStage7_FrontAndTopViews(); break;
    case 8: drawStage8_CompleteThreeViews(); break;
  }
  popMatrix();

  // Draw Android Safe-Area Touch HUD
  drawHUD();
}

// ============================================================================
// STAGE 1: SEC 4.1 BASICS OF ORTHOGRAPHIC PROJECTION (FIG. 4.1)
// ============================================================================
void drawStage1_Basics() {
  float vpZ = -34;
  drawPlaneQuad(-84, -82, vpZ,  84, -82, vpZ,  84, 52, vpZ,  -84, 52, vpZ,
                color(254, 249, 195, 225), color(234, 179, 8));
  drawBadgeLabel3D("V.P. (Plane)", 52, -70, vpZ + 2, color(254, 240, 138), 7.8);

  // 3D Inverted-T Object in front of V.P. (z from 18 to 50)
  color objCol = color(192, 132, 252);
  drawBoxPart(-48, 6, 18,   48, 28, 50, objCol);  // Wide horizontal base
  drawBoxPart(-16, -38, 18,  16, 6, 50, objCol);  // Central vertical stem
  drawBadgeLabel3D("3D Object", 0, 40, 34, color(233, 213, 255), 7.8);

  float[][] pts = {
    {-48, 28}, {48, 28}, {48, 6}, {16, 6},
    {16, -38}, {-16, -38}, {-16, 6}, {-48, 6}
  };

  // Animated Perpendicular Projectors from Object to V.P.
  if (showProjectors) {
    for (int i = 0; i < pts.length; i++) {
      drawAnimatedProjector(pts[i][0], pts[i][1], 18, pts[i][0], pts[i][1], vpZ, color(56, 189, 248));
      stroke(56, 189, 248, 150);
      strokeWeight(1.4);
      drawDashedLine(pts[i][0], pts[i][1], 50, pts[i][0], pts[i][1], 18, 3, 3);
    }
    drawBadgeLabel3D("Projectors (90°)", -58, -48, -6, color(125, 211, 252), 7.5);
  }

  // Projected 2D Inverted-T Shape on V.P.
  stroke(15, 23, 42);
  strokeWeight(2.4);
  fill(96, 165, 250, 230);
  beginShape();
  for (int i = 0; i < pts.length; i++) {
    vertex(pts[i][0], pts[i][1], vpZ + 1.5);
  }
  endShape(CLOSE);
  drawBadgeLabel3D("Projection", -46, -68, vpZ + 2, color(147, 197, 253), 7.8);

  // Animated Parallel Rays of Sight from Observer
  if (showRays) {
    color rayCol = color(74, 222, 128);
    float[][] rays = {{-32, 17}, {0, -18}, {32, 17}, {0, 17}};
    for (int i = 0; i < rays.length; i++) {
      drawArrow3D(rays[i][0], rays[i][1], 92, rays[i][0], rays[i][1], 55, rayCol);
      float pz = lerp(92, 55, projPulse);
      drawPulseDot(rays[i][0], rays[i][1], pz, rayCol);
    }
    drawBadgeLabel3D("OBSERVER (Rays)", 0, -34, 96, rayCol, 7.8);
  }
}

// ============================================================================
// STAGE 2: SEC 4.2 PLANES OF PROJECTION (FIG. 4.2)
// ============================================================================
void drawStage2_Planes() {
  float W = 74, H = 74, D = 74;

  drawPlaneQuad(-W, -H, -D * 0.35,  W, -H, -D * 0.35,  W, 0, -D * 0.35,  -W, 0, -D * 0.35,
                color(254, 240, 138, 220), color(234, 179, 8));
  drawBadgeLabel3D("V.P. (Vertical Plane)", -14, -H + 16, -D * 0.35 + 3, color(254, 240, 138), 7.8);

  drawPlaneQuad(-W, 0, -D * 0.35,  W, 0, -D * 0.35,  W, 0, D * 0.65,  -W, 0, D * 0.65,
                color(186, 230, 253, 220), color(2, 132, 199));
  drawBadgeLabel3D("H.P. (Horizontal Plane)", -8, -4, D * 0.46, color(125, 211, 252), 7.8);

  drawPlaneQuad(W, -H, -D * 0.35,  W, -H, D * 0.65,  W, 0, D * 0.65,  W, 0, -D * 0.35,
                color(187, 247, 208, 220), color(22, 163, 74));
  drawBadgeLabel3D("A.V.P. (Side Plane)", W - 3, -H + 22, D * 0.15, color(134, 239, 172), 7.8);

  // Reference Line X - Y
  stroke(244, 63, 94);
  strokeWeight(4.0);
  line(-W - 14, 0, -D * 0.35,  W + 14, 0, -D * 0.35);
  drawBadgeLabel3D("X", -W - 22, 0, -D * 0.35, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", W + 22, 0, -D * 0.35, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Reference Line (X - Y)", 0, 14, -D * 0.35 + 4, color(251, 113, 133), 7.8);

  // 90-degree corner markers
  noFill();
  stroke(255);
  strokeWeight(1.8);
  line(-W + 12, -12, -D * 0.35,  -W + 12, -12, -D * 0.35 + 12);
  line(-W + 12, -12, -D * 0.35 + 12, -W + 12, 0, -D * 0.35 + 12);
  drawBadgeLabel3D("90°", -W + 24, -10, -D * 0.35 + 10, color(255), 7.8);
}

// ============================================================================
// STAGE 3: SEC 4.3 THE FOUR QUADRANTS (FIG. 4.3)
// ============================================================================
void drawStage3_FourQuadrants() {
  float S = 74;

  drawPlaneQuad(-S, -S, 0,  S, -S, 0,  S, S, 0,  -S, S, 0,
                color(254, 240, 138, 175), color(234, 179, 8));
  drawPlaneQuad(-S, 0, -S,  S, 0, -S,  S, 0, S,  -S, 0, S,
                color(125, 211, 252, 175), color(14, 165, 233));

  stroke(244, 63, 94);
  strokeWeight(4.0);
  line(-S - 14, 0, 0,  S + 14, 0, 0);
  drawBadgeLabel3D("X", -S - 22, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", S + 22, 0, 0, color(251, 113, 133), 9.5);

  drawBadgeLabel3D("1st Quadrant\n(Above HP, Front of VP)", 0, -40, 42, color(74, 222, 128), 7.4);
  drawBadgeLabel3D("2nd Quadrant\n(Above HP, Behind VP)", 0, -40, -42, color(250, 204, 21), 7.4);
  drawBadgeLabel3D("3rd Quadrant\n(Below HP, Behind VP)", 0, 40, -42, color(56, 189, 248), 7.4);
  drawBadgeLabel3D("4th Quadrant\n(Below HP, Front of VP)", 0, 40, 42, color(244, 114, 182), 7.4);

  // Observer Position & Animated Sight Ray
  drawArrow3D(0, -30, 108, 0, -30, 76, color(74, 222, 128));
  drawPulseDot(0, -30, lerp(108, 76, projPulse), color(74, 222, 128));
  drawBadgeLabel3D("OBSERVER", 0, -44, 108, color(74, 222, 128), 8.0);
}

// ============================================================================
// STAGE 4: SEC 4.4(a) FIRST ANGLE PROJECTION (FIG. 4.4a)
// 3D INVERTED-L STEPPED BLOCK in 1st Quadrant (Above HP, In Front of V.P.)
// Unfold 90°: Top View goes BELOW Front View; Left Side View goes RIGHT
// ============================================================================
void drawStage4_FirstAngle3D() {
  float xLeft = -82, xHinge = 28, H = 86, D = 78, avpW = 78;
  float ang = unfold * HALF_PI;

  // 1. V.P. (Non-transparent Vertical Plane)
  drawPlaneQuad(xLeft, -H, 0,  xHinge, -H, 0,  xHinge, 0, 0,  xLeft, 0, 0,
                color(254, 249, 195, 235), color(234, 179, 8));
  drawBadgeLabel3D("V.P.", xLeft + 14, -H + 10, 2.5, color(254, 240, 138), 8.0);

  // X - Y Reference Line
  stroke(244, 63, 94);
  strokeWeight(3.6);
  line(xLeft - 12, 0, 0,  xHinge + avpW + 8, 0, 0);
  drawBadgeLabel3D("X", xLeft - 20, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", xHinge + avpW + 15, 0, 0, color(251, 113, 133), 9.5);

  // 3D Inverted-L Stepped Block in 1st Quadrant
  int objAlpha = int(lerp(255, 38, unfold));
  drawInvertedLBlock1stAngle(objAlpha);

  // Front View on V.P. (z = 1.5)
  drawInvertedLFrontView1st(1.5);
  drawBadgeLabel3D("FRONT VIEW", -24, -78, 2.5, color(147, 197, 253), 7.6);

  // Animated 3D Projectors to V.P. and A.V.P.
  if (showProjectors && unfold < 0.85) {
    int a3d = int(255 * (1.0 - unfold));
    color cVP = color(56, 189, 248, a3d);
    drawAnimatedProjector(-64, -12, 38, -64, -12, 0, cVP);
    drawAnimatedProjector(-64, -30, 38, -64, -30, 0, cVP);
    drawAnimatedProjector(-20, -68, 16, -20, -68, 0, cVP);
    drawAnimatedProjector(16, -68, 16, 16, -68, 0, cVP);
    drawAnimatedProjector(16, -12, 16, 16, -12, 0, cVP);

    // Projectors to A.V.P. (x = xHinge = 28)
    color cAVP = color(250, 204, 21, a3d);
    drawAnimatedProjector(16, -68, 16, xHinge, -68, 16, cAVP);
    drawAnimatedProjector(16, -30, 62, xHinge, -30, 62, cAVP);
    drawAnimatedProjector(16, -12, 62, xHinge, -12, 62, cAVP);
  }

  // 2. Rotating H.P. (Rotates 90° DOWNWARD around X-Y)
  pushMatrix();
  rotateX(-ang);
  drawPlaneQuad(xLeft, 0, 0,  xHinge, 0, 0,  xHinge, 0, D,  xLeft, 0, D,
                color(186, 230, 253, 235), color(2, 132, 199));
  drawBadgeLabel3D("H.P.", xHinge - 14, -3, D - 10, color(125, 211, 252), 8.0);

  drawInvertedLTopView1st(-1.5);
  drawBadgeLabel3D("TOP VIEW", -26, -3, 71, color(110, 231, 183), 7.6);

  if (showProjectors && unfold < 0.25) {
    color cHP = color(74, 222, 128, int(255 * (1.0 - unfold * 4)));
    drawAnimatedProjector(-64, -12, 38, -64, 0, 38, cHP);
    drawAnimatedProjector(-64, -12, 62, -64, 0, 62, cHP);
    drawAnimatedProjector(16, -12, 16, 16, 0, 16, cHP);
    drawAnimatedProjector(16, -12, 62, 16, 0, 62, cHP);
  }
  popMatrix();

  // 3. Rotating A.V.P. (Hinged at x = xHinge; rotates 90° RIGHT to lie flat with V.P.)
  pushMatrix();
  translate(xHinge, 0, 0);
  rotateY(ang);
  drawPlaneQuad(0, -H, 0,  0, -H, avpW,  0, 0, avpW,  0, 0, 0,
                color(187, 247, 208, 235), color(22, 163, 74));
  drawBadgeLabel3D("A.V.P.", -2, -H + 10, avpW - 16, color(134, 239, 172), 8.0);

  drawInvertedLLeftSideView1st(-1.5);
  drawBadgeLabel3D("LEFT SIDE VIEW", -2, -77, 38, color(253, 224, 71), 7.2);
  popMatrix();

  // 4. Complete 2D Orthographic Projection Lines & 45° Miter Transfer when Unfolded
  if (showProjectors && unfold > 0.72) {
    int a2d = int(255 * (unfold - 0.72) / 0.28);
    stroke(244, 63, 94, a2d);
    strokeWeight(1.3);
    // Vertical alignment (Front View <-> Top View)
    drawDashedLine(-64, -12, 1.8, -64, 38, 1.8, 3, 3);
    drawDashedLine(-20, -12, 1.8, -20, 16, 1.8, 3, 3);
    drawDashedLine(16, -12, 1.8, 16, 16, 1.8, 3, 3);

    // Horizontal alignment (Front View <-> Left Side View)
    drawDashedLine(16, -68, 1.8, xHinge + 16, -68, 1.8, 3, 3);
    drawDashedLine(16, -30, 1.8, xHinge + 16, -30, 1.8, 3, 3);
    drawDashedLine(16, -12, 1.8, xHinge + 16, -12, 1.8, 3, 3);

    // 45° Miter Line & Transfer Projectors
    stroke(250, 204, 21, a2d);
    drawDashedLine(xHinge, 0, 1.8, xHinge + 70, 70, 1.8, 4, 3);
    for (float dv : new float[]{16, 38, 62}) {
      drawDashedLine(16, dv, 1.8, xHinge + dv, dv, 1.8, 3, 3);
      drawDashedLine(xHinge + dv, dv, 1.8, xHinge + dv, -12, 1.8, 3, 3);
    }
  }
}

// 3D Inverted-L Stepped Block (1st Quadrant)
void drawInvertedLBlock1stAngle(int alphaVal) {
  color c = color(192, 132, 252, alphaVal);
  // Left horizontal base arm: x[-64..-20], y[-30..-12], z[38..62]
  drawBoxPart(-64, -30, 38, -20, -12, 62, c);
  // Right-front base part: x[-20..16], y[-30..-12], z[16..62]
  drawBoxPart(-20, -30, 16,  16, -12, 62, c);
  // Right-back tall upright column (forms 3D inverted L): x[-20..16], y[-68..-30], z[16..38]
  drawBoxPart(-20, -68, 16,  16, -30, 38, c);
}

void drawInvertedLFrontView1st(float z) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(96, 165, 250, 230);
  // Inverted-L silhouette (_|)
  beginShape();
  vertex(-64, -12, z);
  vertex(16, -12, z);
  vertex(16, -68, z);
  vertex(-20, -68, z);
  vertex(-20, -30, z);
  vertex(-64, -30, z);
  endShape(CLOSE);
  line(-20, -30, z, 16, -30, z);
}

void drawInvertedLTopView1st(float y) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(52, 211, 153, 230);
  // Inverted-L footprint
  beginShape();
  vertex(-64, y, 38);
  vertex(-20, y, 38);
  vertex(-20, y, 16);
  vertex(16, y, 16);
  vertex(16, y, 62);
  vertex(-64, y, 62);
  endShape(CLOSE);
  line(-20, y, 38, 16, y, 38);
  line(-20, y, 38, -20, y, 62);
}

void drawInvertedLLeftSideView1st(float x) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(251, 191, 36, 230);
  // L-profile (|_)
  beginShape();
  vertex(x, -12, 16);
  vertex(x, -12, 62);
  vertex(x, -30, 62);
  vertex(x, -30, 38);
  vertex(x, -68, 38);
  vertex(x, -68, 16);
  endShape(CLOSE);
  line(x, -30, 16, x, -30, 38);
}

// ============================================================================
// STAGE 5: SEC 4.4(b) THIRD ANGLE PROJECTION (FIG. 4.4b)
// 3D INVERTED-L STEPPED BLOCK in 3rd Quadrant (Below HP, Behind Transparent VP)
// Opaque 3D block drawn FIRST so it is 100% visible through translucent planes!
// Unfold 90°: Top View goes ABOVE Front View; Left Side View goes LEFT
// ============================================================================
void drawStage5_ThirdAngle3D() {
  float xHinge = -28, xRight = 82, H = 86, D = 78, avpW = 78;
  float ang = unfold * HALF_PI;

  // STEP A: Draw 3D Inverted-L Stepped Block FIRST (inside 3rd Quadrant: y > 0, z < 0)
  int objAlpha = int(lerp(255, 42, unfold));
  drawInvertedLBlock3rdAngle(objAlpha);

  // Animated 3D Projectors from 3D Inverted-L forward to V.P., upward to H.P., leftward to A.V.P.
  if (showProjectors && unfold < 0.85) {
    int a3d = int(255 * (1.0 - unfold));
    color cVP = color(56, 189, 248, a3d);
    drawAnimatedProjector(-16, 10, -16, -16, 10, 0, cVP);
    drawAnimatedProjector(20, 10, -16, 20, 10, 0, cVP);
    drawAnimatedProjector(64, 48, -38, 64, 48, 0, cVP);
    drawAnimatedProjector(64, 66, -38, 64, 66, 0, cVP);
    drawAnimatedProjector(-16, 66, -16, -16, 66, 0, cVP);

    color cAVP = color(250, 204, 21, a3d);
    drawAnimatedProjector(-16, 10, -16, xHinge, 10, -16, cAVP);
    drawAnimatedProjector(-16, 48, -62, xHinge, 48, -62, cAVP);
    drawAnimatedProjector(-16, 66, -62, xHinge, 66, -62, cAVP);

    if (unfold < 0.25) {
      color cHP = color(74, 222, 128, int(255 * (1.0 - unfold * 4)));
      drawAnimatedProjector(-16, 10, -16, -16, 0, -16, cHP);
      drawAnimatedProjector(20, 10, -16, 20, 0, -16, cHP);
      drawAnimatedProjector(64, 48, -38, 64, 0, -38, cHP);
      drawAnimatedProjector(64, 48, -62, 64, 0, -62, cHP);
    }
  }

  // STEP B: Draw 2D Projected Views on V.P., rotating H.P., and rotating A.V.P.
  drawInvertedLFrontView3rd(1.5);

  pushMatrix();
  rotateX(-ang);
  drawInvertedLTopView3rd(-1.5);
  popMatrix();

  pushMatrix();
  translate(xHinge, 0, 0);
  rotateY(ang);
  drawInvertedLLeftSideView3rd(-1.5);
  popMatrix();

  // STEP C: Draw Translucent V.P., H.P., and A.V.P. Planes LAST so 3D object shows clearly through them!
  // 1. V.P. (Transparent Vertical Plane)
  drawPlaneQuad(xHinge, 0, 0,  xRight, 0, 0,  xRight, H, 0,  xHinge, H, 0,
                color(254, 249, 195, 78), color(234, 179, 8));

  // 2. Rotating H.P. (Extends along -Z; rotateX(-ang) swings it 90° UPWARD above X-Y)
  pushMatrix();
  rotateX(-ang);
  drawPlaneQuad(xHinge, 0, -D,  xRight, 0, -D,  xRight, 0, 0,  xHinge, 0, 0,
                color(186, 230, 253, 85), color(2, 132, 199));
  drawBadgeLabel3D("H.P.", xRight - 14, -3, -D + 10, color(125, 211, 252), 8.0);
  drawBadgeLabel3D("TOP VIEW", 24, -3, -69, color(110, 231, 183), 7.6);
  popMatrix();

  // 3. Rotating A.V.P. (Hinged at x = xHinge; rotates 90° LEFT to lie flat with V.P.)
  pushMatrix();
  translate(xHinge, 0, 0);
  rotateY(ang);
  drawPlaneQuad(0, 0, -avpW,  0, 0, 0,  0, H, 0,  0, H, -avpW,
                color(187, 247, 208, 85), color(22, 163, 74));
  drawBadgeLabel3D("A.V.P.", -2, H - 10, -avpW + 16, color(134, 239, 172), 8.0);
  drawBadgeLabel3D("LEFT SIDE VIEW", -2, 77, -38, color(253, 224, 71), 7.2);
  popMatrix();

  // Reference Line X - Y & View Badges
  stroke(244, 63, 94);
  strokeWeight(3.6);
  line(xHinge - avpW - 8, 0, 0,  xRight + 12, 0, 0);
  drawBadgeLabel3D("X", xHinge - avpW - 15, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", xRight + 20, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("V.P. (Transparent)", xRight - 28, H + 9, 2.5, color(253, 224, 71), 7.5);
  drawBadgeLabel3D("FRONT VIEW", 24, 76, 2.5, color(147, 197, 253), 7.6);

  // 4. Complete 2D Orthographic Projection Lines & 45° Miter Transfer when Unfolded
  if (showProjectors && unfold > 0.72) {
    int a2d = int(255 * (unfold - 0.72) / 0.28);
    stroke(244, 63, 94, a2d);
    strokeWeight(1.3);
    // Vertical alignment (Top View ABOVE <-> Front View BELOW)
    drawDashedLine(-16, -16, 1.8, -16, 10, 1.8, 3, 3);
    drawDashedLine(20, -16, 1.8, 20, 10, 1.8, 3, 3);
    drawDashedLine(64, -38, 1.8, 64, 48, 1.8, 3, 3);

    // Horizontal alignment (Left Side View ON LEFT <-> Front View ON RIGHT)
    drawDashedLine(xHinge - 16, 10, 1.8, -16, 10, 1.8, 3, 3);
    drawDashedLine(xHinge - 16, 48, 1.8, -16, 48, 1.8, 3, 3);
    drawDashedLine(xHinge - 16, 66, 1.8, -16, 66, 1.8, 3, 3);

    // 45° Miter Line in Upper-Left Quadrant & Transfer Lines
    stroke(250, 204, 21, a2d);
    drawDashedLine(xHinge, 0, 1.8, xHinge - 70, -70, 1.8, 4, 3);
    for (float dv : new float[]{16, 38, 62}) {
      drawDashedLine(-16, -dv, 1.8, xHinge - dv, -dv, 1.8, 3, 3);
      drawDashedLine(xHinge - dv, -dv, 1.8, xHinge - dv, 10, 1.8, 3, 3);
    }
  }
}

// 3D Inverted-L Stepped Block (3rd Quadrant: below H.P., behind V.P.)
void drawInvertedLBlock3rdAngle(int alphaVal) {
  color c = color(244, 114, 182, alphaVal);
  // Right horizontal base arm: x[20..64], y[48..66], z[-62..-38]
  drawBoxPart(20, 48, -62,  64, 66, -38, c);
  // Left-back base part: x[-16..20], y[48..66], z[-62..-16]
  drawBoxPart(-16, 48, -62, 20, 66, -16, c);
  // Left-front tall upright column (forms 3D inverted L): x[-16..20], y[10..48], z[-38..-16]
  drawBoxPart(-16, 10, -38, 20, 48, -16, c);
}

void drawInvertedLFrontView3rd(float z) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(96, 165, 250, 225);
  beginShape();
  vertex(-16, 66, z);
  vertex(64, 66, z);
  vertex(64, 48, z);
  vertex(20, 48, z);
  vertex(20, 10, z);
  vertex(-16, 10, z);
  endShape(CLOSE);
  line(-16, 48, z, 20, 48, z);
}

void drawInvertedLTopView3rd(float y) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(52, 211, 153, 225);
  beginShape();
  vertex(-16, y, -16);
  vertex(20, y, -16);
  vertex(20, y, -38);
  vertex(64, y, -38);
  vertex(64, y, -62);
  vertex(-16, y, -62);
  endShape(CLOSE);
  line(-16, y, -38, 20, y, -38);
  line(20, y, -38, 20, y, -62);
}

void drawInvertedLLeftSideView3rd(float x) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(251, 191, 36, 225);
  beginShape();
  vertex(x, 66, -16);
  vertex(x, 66, -62);
  vertex(x, 48, -62);
  vertex(x, 48, -38);
  vertex(x, 10, -38);
  vertex(x, 10, -16);
  endShape(CLOSE);
  line(x, 48, -16, x, 48, -38);
}

// ============================================================================
// STAGE 6: SEC 4.5 BIS SYMBOLS OF ORTHOGRAPHIC PROJECTION (FIG. 4.5)
// ============================================================================
void drawStage6_BISSymbols() {
  drawBadgeLabel3D("FIRST ANGLE (BIS)", -58, -62, 0, color(250, 204, 21), 8.2);
  draw3DFrustum(-74, -16, 0, 22, 11, 30, color(250, 204, 21));
  drawBISSymbol2D(-74, 34, 0, true);
  drawBadgeLabel3D("Frustum Left | Circles Right", -58, 64, 0, color(203, 213, 225), 7.0);

  stroke(100, 116, 139);
  strokeWeight(2);
  line(0, -68, 0, 0, 72, 0);

  drawBadgeLabel3D("THIRD ANGLE (BIS)", 58, -62, 0, color(56, 189, 248), 8.2);
  draw3DFrustum(42, -16, 0, 22, 11, 30, color(56, 189, 248));
  drawBISSymbol2D(42, 34, 0, false);
  drawBadgeLabel3D("Circles Left | Frustum Right", 58, 64, 0, color(203, 213, 225), 7.0);
}

void draw3DFrustum(float x0, float y0, float z0, float r1, float r2, float len, color col) {
  int segs = 28;
  fill(red(col), green(col), blue(col), 215);
  stroke(15, 23, 42);
  strokeWeight(1.5);
  beginShape(QUAD_STRIP);
  for (int i = 0; i <= segs; i++) {
    float a = TWO_PI * i / segs;
    vertex(x0, y0 + cos(a) * r1, z0 + sin(a) * r1);
    vertex(x0 + len, y0 + cos(a) * r2, z0 + sin(a) * r2);
  }
  endShape();
  beginShape();
  for (int i = 0; i < segs; i++) {
    float a = TWO_PI * i / segs;
    vertex(x0, y0 + cos(a) * r1, z0 + sin(a) * r1);
  }
  endShape(CLOSE);
  beginShape();
  for (int i = 0; i < segs; i++) {
    float a = TWO_PI * i / segs;
    vertex(x0 + len, y0 + cos(a) * r2, z0 + sin(a) * r2);
  }
  endShape(CLOSE);
}

void drawBISSymbol2D(float xStart, float yCenter, float z, boolean isFirstAngle) {
  float rBig = 14, rSmall = 7, len = 23;
  float fx = isFirstAngle ? xStart - 8 : xStart + 18;
  float cx = isFirstAngle ? xStart + 34 : xStart - 3;

  stroke(255);
  strokeWeight(2);
  noFill();
  beginShape();
  vertex(fx, yCenter - rBig, z);
  vertex(fx + len, yCenter - rSmall, z);
  vertex(fx + len, yCenter + rSmall, z);
  vertex(fx, yCenter + rBig, z);
  endShape(CLOSE);

  pushMatrix();
  translate(cx, yCenter, z);
  ellipse(0, 0, rBig * 2, rBig * 2);
  ellipse(0, 0, rSmall * 2, rSmall * 2);
  popMatrix();

  stroke(244, 63, 94);
  strokeWeight(1.2);
  float leftEnd = min(fx, cx - rBig) - 4;
  float rightEnd = max(fx + len, cx + rBig) + 4;
  drawDashedLine(leftEnd, yCenter, z, rightEnd, yCenter, z, 4, 3);
  drawDashedLine(cx, yCenter - rBig - 4, z, cx, yCenter + rBig + 4, z, 4, 3);
}

// ============================================================================
// STAGE 7: SEC 4.7(1 & 2) OBTAINING FRONT & TOP VIEWS (FIG. 6 & 7)
// 3D INVERTED-T (⊥) STEPPED BLOCK in 1st Angle Projection
// ============================================================================
void drawStage7_FrontAndTopViews() {
  float W = 82, H = 86, D = 82;
  float ang = unfold * HALF_PI;

  drawPlaneQuad(-W, -H, 0,  W, -H, 0,  W, 0, 0,  -W, 0, 0,
                color(254, 249, 195, 230), color(234, 179, 8));
  drawBadgeLabel3D("V.P.", W - 14, -H + 10, 2.5, color(254, 240, 138), 8.0);

  stroke(244, 63, 94);
  strokeWeight(3.6);
  line(-W - 12, 0, 0,  W + 12, 0, 0);
  drawBadgeLabel3D("X", -W - 20, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", W + 20, 0, 0, color(251, 113, 133), 9.5);

  // 3D Inverted-T (⊥) Block
  int objAlpha = int(lerp(255, 40, unfold));
  drawInvertedTBlock3D(objAlpha);

  // Front View (⊥) on V.P.
  drawInvertedTFrontView(1.5);
  drawBadgeLabel3D("FRONT VIEW (⊥)", -20, -82, 2.5, color(147, 197, 253), 7.6);

  if (showProjectors && unfold < 0.85) {
    color cVP = color(56, 189, 248, int(255 * (1.0 - unfold)));
    drawAnimatedProjector(-62, -12, 18, -62, -12, 0, cVP);
    drawAnimatedProjector(-62, -30, 18, -62, -30, 0, cVP);
    drawAnimatedProjector(-32, -74, 18, -32, -74, 0, cVP);
    drawAnimatedProjector(-8, -74, 18, -8, -74, 0, cVP);
    drawAnimatedProjector(22, -30, 18, 22, -30, 0, cVP);
    drawAnimatedProjector(22, -12, 18, 22, -12, 0, cVP);
  }

  pushMatrix();
  rotateX(-ang);
  drawPlaneQuad(-W, 0, 0,  W, 0, 0,  W, 0, D,  -W, 0, D,
                color(186, 230, 253, 230), color(2, 132, 199));
  drawBadgeLabel3D("H.P.", W - 14, -3, D - 10, color(125, 211, 252), 8.0);

  drawInvertedTTopView(-1.5);
  drawBadgeLabel3D("TOP VIEW", -20, -3, 74, color(110, 231, 183), 7.6);

  if (showProjectors && unfold < 0.25) {
    color cHP = color(74, 222, 128, int(255 * (1.0 - unfold * 4)));
    drawAnimatedProjector(-62, -12, 18, -62, 0, 18, cHP);
    drawAnimatedProjector(-62, -12, 66, -62, 0, 66, cHP);
    drawAnimatedProjector(22, -12, 18, 22, 0, 18, cHP);
    drawAnimatedProjector(22, -12, 66, 22, 0, 66, cHP);
  }
  popMatrix();

  if (showProjectors && unfold > 0.65) {
    stroke(244, 63, 94, int(255 * (unfold - 0.65) / 0.35));
    strokeWeight(1.3);
    for (float xv : new float[]{-62, -32, -8, 22}) {
      drawDashedLine(xv, -12, 1.8, xv, 18, 1.8, 3, 3);
    }
  }
}

// ============================================================================
// STAGE 8: SEC 4.7(3) COMPLETE 3-VIEW PROJECTION + A.V.P. UNFOLDING (FIG. 8)
// 3D INVERTED-T (⊥) STEPPED BLOCK with Front, Top & Left Side Views
// ============================================================================
void drawStage8_CompleteThreeViews() {
  float xLeft = -82, xHinge = 34, H = 86, D = 78, avpW = 78;
  float ang = unfold * HALF_PI;

  drawPlaneQuad(xLeft, -H, 0,  xHinge, -H, 0,  xHinge, 0, 0,  xLeft, 0, 0,
                color(254, 249, 195, 235), color(234, 179, 8));
  drawBadgeLabel3D("V.P.", xLeft + 14, -H + 10, 2.5, color(254, 240, 138), 8.0);

  stroke(244, 63, 94);
  strokeWeight(3.6);
  line(xLeft - 12, 0, 0,  xHinge + avpW + 8, 0, 0);
  drawBadgeLabel3D("X", xLeft - 20, 0, 0, color(251, 113, 133), 9.5);
  drawBadgeLabel3D("Y", xHinge + avpW + 15, 0, 0, color(251, 113, 133), 9.5);

  // 3D Inverted-T (⊥) Block
  int objAlpha = int(lerp(255, 38, unfold));
  drawInvertedTBlock3D(objAlpha);

  // Front View (⊥) on V.P.
  drawInvertedTFrontView(1.5);
  drawBadgeLabel3D("FRONT VIEW (⊥)", -20, -82, 2.5, color(147, 197, 253), 7.6);

  if (showProjectors && unfold < 0.85) {
    int a3d = int(255 * (1.0 - unfold));
    color cVP = color(56, 189, 248, a3d);
    drawAnimatedProjector(-62, -30, 18, -62, -30, 0, cVP);
    drawAnimatedProjector(-32, -74, 18, -32, -74, 0, cVP);
    drawAnimatedProjector(-8, -74, 18, -8, -74, 0, cVP);
    drawAnimatedProjector(22, -30, 18, 22, -30, 0, cVP);

    color cAVP = color(250, 204, 21, a3d);
    drawAnimatedProjector(-8, -74, 18, xHinge, -74, 18, cAVP);
    drawAnimatedProjector(-8, -74, 44, xHinge, -74, 44, cAVP);
    drawAnimatedProjector(22, -30, 66, xHinge, -30, 66, cAVP);
    drawAnimatedProjector(22, -12, 66, xHinge, -12, 66, cAVP);
  }

  pushMatrix();
  rotateX(-ang);
  drawPlaneQuad(xLeft, 0, 0,  xHinge, 0, 0,  xHinge, 0, D,  xLeft, 0, D,
                color(186, 230, 253, 235), color(2, 132, 199));
  drawBadgeLabel3D("H.P.", xHinge - 14, -3, D - 10, color(125, 211, 252), 8.0);

  drawInvertedTTopView(-1.5);
  drawBadgeLabel3D("TOP VIEW", -20, -3, 74, color(110, 231, 183), 7.6);

  if (showProjectors && unfold < 0.25) {
    color cHP = color(74, 222, 128, int(255 * (1.0 - unfold * 4)));
    drawAnimatedProjector(-62, -12, 66, -62, 0, 66, cHP);
    drawAnimatedProjector(-32, -12, 18, -32, 0, 18, cHP);
    drawAnimatedProjector(22, -12, 66, 22, 0, 66, cHP);
  }
  popMatrix();

  pushMatrix();
  translate(xHinge, 0, 0);
  rotateY(ang);
  drawPlaneQuad(0, -H, 0,  0, -H, avpW,  0, 0, avpW,  0, 0, 0,
                color(187, 247, 208, 235), color(22, 163, 74));
  drawBadgeLabel3D("A.V.P.", -2, -H + 10, avpW - 16, color(134, 239, 172), 8.0);

  drawInvertedTLeftSideView(-1.5);
  drawBadgeLabel3D("LEFT SIDE VIEW", -2, -82, 42, color(253, 224, 71), 7.2);
  popMatrix();

  if (showProjectors && unfold > 0.72) {
    int a2d = int(255 * (unfold - 0.72) / 0.28);
    stroke(244, 63, 94, a2d);
    strokeWeight(1.3);
    // Vertical alignment (Front View <-> Top View)
    for (float xv : new float[]{-62, -32, -8, 22}) {
      drawDashedLine(xv, -12, 1.8, xv, 18, 1.8, 3, 3);
    }
    // Horizontal alignment (Front View <-> Left Side View)
    for (float yv : new float[]{-74, -30, -12}) {
      drawDashedLine(22, yv, 1.8, xHinge + 18, yv, 1.8, 3, 3);
    }

    // 45° Miter Line & Transfer Projectors
    stroke(250, 204, 21, a2d);
    drawDashedLine(xHinge, 0, 1.8, xHinge + 72, 72, 1.8, 4, 3);
    for (float dVal : new float[]{18, 44, 66}) {
      drawDashedLine(22, dVal, 1.8, xHinge + dVal, dVal, 1.8, 3, 3);
      drawDashedLine(xHinge + dVal, dVal, 1.8, xHinge + dVal, -12, 1.8, 3, 3);
    }
  }
}

// ============================================================================
// SHARED 3D & 2D GEOMETRY FOR INVERTED-T (⊥) BLOCK (STAGES 7 & 8)
// ============================================================================
void drawInvertedTBlock3D(int alphaVal) {
  color c = color(192, 132, 252, alphaVal);
  // Wide horizontal bottom flange: x[-62..22], y[-30..-12], z[18..66]
  drawBoxPart(-62, -30, 18,  22, -12, 66, c);
  // Central vertical upright stem (forms Inverted-T ⊥ in 3D): x[-32..-8], y[-74..-30], z[18..44]
  drawBoxPart(-32, -74, 18,  -8, -30, 44, c);
}

void drawInvertedTFrontView(float z) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(96, 165, 250, 225);
  // Inverted-T (⊥) silhouette
  beginShape();
  vertex(-62, -12, z);
  vertex(22, -12, z);
  vertex(22, -30, z);
  vertex(-8, -30, z);
  vertex(-8, -74, z);
  vertex(-32, -74, z);
  vertex(-32, -30, z);
  vertex(-62, -30, z);
  endShape(CLOSE);
  line(-32, -30, z, -8, -30, z);
}

void drawInvertedTTopView(float y) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(52, 211, 153, 225);
  // Base flange rectangle
  beginShape();
  vertex(-62, y, 18);
  vertex(22, y, 18);
  vertex(22, y, 66);
  vertex(-62, y, 66);
  endShape(CLOSE);
  // Central vertical stem footprint
  beginShape();
  vertex(-32, y, 18);
  vertex(-8, y, 18);
  vertex(-8, y, 44);
  vertex(-32, y, 44);
  endShape(CLOSE);
}

void drawInvertedTLeftSideView(float x) {
  stroke(15, 23, 42);
  strokeWeight(2.2);
  fill(251, 191, 36, 225);
  beginShape();
  vertex(x, -12, 18);
  vertex(x, -12, 66);
  vertex(x, -30, 66);
  vertex(x, -30, 44);
  vertex(x, -74, 44);
  vertex(x, -74, 18);
  endShape(CLOSE);
  line(x, -30, 18, x, -30, 44);
}

// ============================================================================
// 3D GRAPHICS & ANIMATION HELPER FUNCTIONS
// ============================================================================
void drawBoxPart(float x1, float y1, float z1, float x2, float y2, float z2, color col) {
  pushMatrix();
  translate((x1 + x2) * 0.5, (y1 + y2) * 0.5, (z1 + z2) * 0.5);
  fill(col);
  stroke(15, 23, 42, alpha(col));
  strokeWeight(2.0);
  box(abs(x2 - x1), abs(y2 - y1), abs(z2 - z1));
  popMatrix();
}

void drawPlaneQuad(float x1, float y1, float z1, float x2, float y2, float z2,
                   float x3, float y3, float z3, float x4, float y4, float z4,
                   color fillCol, color borderCol) {
  fill(fillCol);
  stroke(borderCol);
  strokeWeight(2.2);
  beginShape(QUADS);
  vertex(x1, y1, z1);
  vertex(x2, y2, z2);
  vertex(x3, y3, z3);
  vertex(x4, y4, z4);
  endShape();
}

void drawDashedLine(float x1, float y1, float z1, float x2, float y2, float z2,
                    float dashLen, float gapLen) {
  float total = dist(x1, y1, z1, x2, y2, z2);
  if (total < 0.5) return;
  float step = dashLen + gapLen;
  for (float d = 0; d < total; d += step) {
    float t1 = d / total;
    float t2 = min(d + dashLen, total) / total;
    line(lerp(x1, x2, t1), lerp(y1, y2, t1), lerp(z1, z2, t1),
         lerp(x1, x2, t2), lerp(y1, y2, t2), lerp(z1, z2, t2));
  }
}

void drawAnimatedProjector(float x1, float y1, float z1, float x2, float y2, float z2, color c) {
  stroke(c);
  strokeWeight(1.5);
  drawDashedLine(x1, y1, z1, x2, y2, z2, 4, 3);
  drawPulseDot(lerp(x1, x2, projPulse), lerp(y1, y2, projPulse), lerp(z1, z2, projPulse), c);
}

void drawPulseDot(float x, float y, float z, color c) {
  pushMatrix();
  translate(x, y, z);
  noStroke();
  fill(c);
  sphere(2.0);
  popMatrix();
}

void drawArrow3D(float x1, float y1, float z1, float x2, float y2, float z2, color c) {
  stroke(c);
  strokeWeight(2.4);
  line(x1, y1, z1, x2, y2, z2);
  PVector dir = new PVector(x2 - x1, y2 - y1, z2 - z1);
  if (dir.mag() < 1) return;
  dir.normalize();
  PVector up = abs(dir.y) < 0.9 ? new PVector(0, 1, 0) : new PVector(1, 0, 0);
  PVector side = dir.cross(up).normalize();
  float headLen = 7.5, headW = 3.8;
  PVector base = PVector.sub(new PVector(x2, y2, z2), PVector.mult(dir, headLen));
  PVector pA = PVector.add(base, PVector.mult(side, headW));
  PVector pB = PVector.sub(base, PVector.mult(side, headW));
  line(x2, y2, z2, pA.x, pA.y, pA.z);
  line(x2, y2, z2, pB.x, pB.y, pB.z);
}

void drawBadgeLabel3D(String txt, float x, float y, float z, color c, float sz) {
  pushMatrix();
  translate(x, y, z);
  rotateY(-rotY);
  rotateX(-rotX);
  textSize(sz);
  String[] lines = split(txt, '\n');
  float maxW = 0;
  for (int i = 0; i < lines.length; i++) {
    maxW = max(maxW, textWidth(lines[i]));
  }
  float boxW = maxW + sz * 0.9;
  float boxH = lines.length * sz * 1.28 + sz * 0.35;
  noStroke();
  fill(15, 23, 42, 195);
  rectMode(CENTER);
  rect(0, 0, boxW, boxH, 3);
  rectMode(CORNER);
  fill(c);
  textAlign(CENTER, CENTER);
  text(txt, 0, -0.5);
  popMatrix();
}

boolean hasUnfoldFeature(int s) {
  return (s == 4 || s == 5 || s == 7 || s == 8);
}

// ============================================================================
// 2D ANDROID SAFE-AREA TOUCH HUD & STAGE SELECTOR BAR
// ============================================================================
void drawHUD() {
  camera();
  hint(DISABLE_DEPTH_TEST);
  noLights();

  float pad = min(width, height) * 0.022;
  float topSafe = max(height * 0.025, 22);
  float bottomSafe = max(height * 0.058, 54);
  float titleSize = constrain(min(width, height) * 0.035, 14, 24);
  float bodySize = constrain(min(width, height) * 0.024, 11, 17);

  // 1. Top Explanation Card
  float cardH = bodySize * 4.5 + pad * 1.4;
  fill(30, 41, 59, 232);
  stroke(71, 85, 105);
  strokeWeight(1.5);
  rect(pad, topSafe, width - pad * 2, cardH, 12);

  fill(56, 189, 248);
  textAlign(LEFT, TOP);
  textSize(titleSize);
  text("STAGE " + stage + "/" + TOTAL_STAGES + ": " + getStageTitle(stage), pad * 1.7, topSafe + pad * 0.8);

  fill(226, 232, 240);
  textSize(bodySize);
  text(getStageExplanation(stage), pad * 1.7, topSafe + pad * 1.0 + titleSize * 1.25,
       width - pad * 3.4, cardH - titleSize * 1.2);

  // 2. Direct Stage Selector Bar (1 to 8) right below Top Card
  pillBarX = pad;
  pillBarY = topSafe + cardH + pad * 0.65;
  pillBarW = width - pad * 2;
  pillBarH = constrain(min(width, height) * 0.052, 28, 42);
  float cellW = pillBarW / float(TOTAL_STAGES);
  for (int i = 1; i <= TOTAL_STAGES; i++) {
    float cx = pillBarX + (i - 1) * cellW;
    boolean active = (i == stage);
    fill(active ? color(2, 132, 199) : color(30, 41, 59, 220));
    stroke(active ? color(125, 211, 252) : color(71, 85, 105));
    strokeWeight(1.3);
    rect(cx + 2, pillBarY, cellW - 4, pillBarH, 8);
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(bodySize * 0.95);
    text(str(i), cx + cellW * 0.5, pillBarY + pillBarH * 0.5);
  }

  // 3. Right Side Zoom & Reset Controls
  btnZoomSize = constrain(min(width, height) * 0.072, 34, 52);
  btnZoomInX = width - pad - btnZoomSize;
  btnZoomInY = pillBarY + pillBarH + pad * 0.9;
  btnZoomOutX = btnZoomInX;
  btnZoomOutY = btnZoomInY + btnZoomSize + pad * 0.55;
  btnResetX = btnZoomInX;
  btnResetY = btnZoomOutY + btnZoomSize + pad * 0.55;

  drawButton(btnZoomInX, btnZoomInY, btnZoomSize, btnZoomSize, "+", color(51, 65, 85), bodySize * 1.3, false);
  drawButton(btnZoomOutX, btnZoomOutY, btnZoomSize, btnZoomSize, "-", color(51, 65, 85), bodySize * 1.3, false);
  drawButton(btnResetX, btnResetY, btnZoomSize, btnZoomSize, "3D", color(3, 105, 161), bodySize * 0.95, false);

  // 4. Bottom Navigation Bar (Positioned Safely Above Android System Gesture Zone)
  float navH = constrain(min(width, height) * 0.082, 42, 60);
  float navY = height - bottomSafe - navH;
  btnPrevW = width * 0.25;
  btnNextW = width * 0.25;
  btnPrevX = pad;
  btnPrevY = navY;
  btnNextX = width - pad - btnNextW;
  btnNextY = navY;

  drawButton(btnPrevX, btnPrevY, btnPrevW, navH, "< PREV",
             color(51, 65, 85), bodySize * 1.05, pressedBtnId == 1);
  drawButton(btnNextX, btnNextY, btnNextW, navH, "NEXT >",
             color(2, 132, 199), bodySize * 1.05, pressedBtnId == 2);

  // Center Toggle: Projectors ON/OFF
  btnProjW = width - btnPrevW - btnNextW - pad * 4;
  btnProjX = btnPrevX + btnPrevW + pad;
  btnProjY = navY;
  drawButton(btnProjX, btnProjY, btnProjW, navH,
             "Projectors: " + (showProjectors ? "ON" : "OFF"),
             showProjectors ? color(21, 128, 61) : color(71, 85, 105),
             bodySize * 0.92, pressedBtnId == 3);

  // 5. Unfold 90° Slider & Auto-Play Button (Stages 4, 5, 7, 8)
  if (hasUnfoldFeature(stage)) {
    float rowH = navH * 0.85;
    float rowY = navY - pad - rowH;
    btnAutoW = width * 0.28;
    btnAutoX = width - pad - btnAutoW;
    btnAutoY = rowY;
    drawButton(btnAutoX, btnAutoY, btnAutoW, rowH,
               autoUnfold ? "Stop Auto" : "Auto 90°",
               autoUnfold ? color(190, 18, 60) : color(180, 83, 9),
               bodySize * 0.92, false);

    sliderX = pad;
    sliderY = rowY;
    sliderW = width - btnAutoW - pad * 3;
    sliderH = rowH;

    fill(30, 41, 59, 230);
    stroke(100, 116, 139);
    rect(sliderX, sliderY, sliderW, sliderH, 10);

    fill(14, 165, 233, 190);
    noStroke();
    rect(sliderX + 3, sliderY + 3, (sliderW - 6) * unfold, sliderH - 6, 8);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(bodySize * 0.92);
    text("Drag to Unfold Planes: " + int(unfold * 90) + "°",
         sliderX + sliderW * 0.5, sliderY + sliderH * 0.5);
  }

  hint(ENABLE_DEPTH_TEST);
}

void drawButton(float x, float y, float w, float h, String label, color bg, float tSize, boolean isPressed) {
  fill(isPressed ? color(125, 211, 252) : bg);
  stroke(isPressed ? color(255) : color(148, 163, 184));
  strokeWeight(isPressed ? 2.5 : 1.5);
  rect(x, y, w, h, 10);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(tSize);
  text(label, x + w * 0.5, y + h * 0.5);
}

String getStageTitle(int s) {
  switch (s) {
    case 1: return "4.1 Basics of Orthographic Projection";
    case 2: return "4.2 Principal Planes (V.P., H.P., A.V.P.)";
    case 3: return "4.3 The Four Quadrants";
    case 4: return "4.4(a) First Angle Projection (3D Inverted-L)";
    case 5: return "4.4(b) Third Angle Projection (3D Inverted-L)";
    case 6: return "4.5 BIS Projection Symbols";
    case 7: return "4.7 Front & Top Views (3D Inverted-T ⊥)";
    case 8: return "4.7 Complete 3-View Projection (3D Inverted-T ⊥)";
    default: return "";
  }
}

String getStageExplanation(int s) {
  switch (s) {
    case 1:
      return "Parallel rays of sight hit the 3D object. Animated dashed projectors meet V.P. at 90° to form the Front View. Tap NEXT > or 1–8 above.";
    case 2:
      return "V.P. (Vertical Plane) and H.P. (Horizontal Plane) meet at 90° along Reference Line X-Y. A.V.P. is perpendicular to both V.P. and H.P.";
    case 3:
      return "Extending V.P. and H.P. creates 4 Quadrants. Observer always views from in front of V.P. and above H.P. (1st: Above HP, In front of VP).";
    case 4:
      return "1st Angle (1st Quadrant): 3D Inverted-L block sits in front of opaque V.P. Unfold 90°: Top View goes BELOW Front View; Left Side View RIGHT.";
    case 5:
      return "3rd Angle (3rd Quadrant): 3D Inverted-L block sits behind transparent V.P. & below H.P. Unfold 90°: Top View goes ABOVE Front View; Left Side View LEFT.";
    case 6:
      return "BIS Symbols use a horizontal cone frustum. Left: 1st Angle (frustum left, circles right). Right: 3rd Angle (circles left, frustum right).";
    case 7:
      return "3D Inverted-T (⊥) Block: Front View (⊥) projects onto V.P. and Top View onto H.P., then H.P. unfolds 90° downward around Reference Line X-Y.";
    case 8:
      return "Complete 3-View System (3D Inverted-T ⊥): H.P. unfolds 90° down and A.V.P. unfolds 90° right, aligning Left Side View via 45° miter lines.";
    default:
      return "";
  }
}

// ============================================================================
// ANDROID-RELIABLE TOUCH & POINTER INPUT HANDLING
// ============================================================================
float getTouchX() {
  if (touches != null && touches.length > 0) return touches[0].x;
  return mouseX;
}

float getTouchY() {
  if (touches != null && touches.length > 0) return touches[0].y;
  return mouseY;
}

boolean hit(float px, float py, float x, float y, float w, float h) {
  return (px >= x - 4 && px <= x + w + 4 && py >= y - 4 && py <= y + h + 4);
}

void switchToStage(int newStage) {
  stage = newStage;
  unfold = 0.0;
  targetUnfold = 0.0;
  autoUnfold = false;
  dragMode = 0;
  rotX = -0.40;
  rotY = (stage == 5) ? 0.54 : 0.48;
}

void mousePressed() {
  float tx = getTouchX();
  float ty = getTouchY();
  prevTouchX = tx;
  prevTouchY = ty;

  // Check Stage Number Pill Bar (1..8)
  if (hit(tx, ty, pillBarX, pillBarY, pillBarW, pillBarH)) {
    float cellW = pillBarW / float(TOTAL_STAGES);
    int picked = constrain(int((tx - pillBarX) / cellW) + 1, 1, TOTAL_STAGES);
    switchToStage(picked);
    return;
  }

  // Check < PREV Button
  if (hit(tx, ty, btnPrevX, btnPrevY, btnPrevW, btnPrevH)) {
    pressedBtnId = 1;
    pressFeedbackFrames = 8;
    switchToStage((stage == 1) ? TOTAL_STAGES : stage - 1);
    return;
  }

  // Check NEXT > Button
  if (hit(tx, ty, btnNextX, btnNextY, btnNextW, btnNextH)) {
    pressedBtnId = 2;
    pressFeedbackFrames = 8;
    switchToStage((stage == TOTAL_STAGES) ? 1 : stage + 1);
    return;
  }

  // Check Projectors Toggle
  if (hit(tx, ty, btnProjX, btnProjY, btnProjW, btnProjH)) {
    pressedBtnId = 3;
    pressFeedbackFrames = 8;
    showProjectors = !showProjectors;
    return;
  }

  // Check Zoom & 3D Reset
  if (hit(tx, ty, btnZoomInX, btnZoomInY, btnZoomSize, btnZoomSize)) {
    zoom = constrain(zoom + 0.15, 0.5, 2.2);
    return;
  }
  if (hit(tx, ty, btnZoomOutX, btnZoomOutY, btnZoomSize, btnZoomSize)) {
    zoom = constrain(zoom - 0.15, 0.5, 2.2);
    return;
  }
  if (hit(tx, ty, btnResetX, btnResetY, btnZoomSize, btnZoomSize)) {
    rotX = -0.40;
    rotY = (stage == 5) ? 0.54 : 0.48;
    zoom = 1.0;
    return;
  }

  // Check Unfold Auto & Slider
  if (hasUnfoldFeature(stage)) {
    if (hit(tx, ty, btnAutoX, btnAutoY, btnAutoW, btnAutoH)) {
      autoUnfold = !autoUnfold;
      if (autoUnfold) autoTimer = acos(1.0 - 2.0 * constrain(unfold, 0, 1));
      return;
    }
    if (hit(tx, ty, sliderX, sliderY, sliderW, sliderH)) {
      dragMode = 2;
      autoUnfold = false;
      targetUnfold = constrain((tx - sliderX) / sliderW, 0, 1);
      return;
    }
  }

  dragMode = 1;
}

void mouseDragged() {
  float tx = getTouchX();
  float ty = getTouchY();
  if (dragMode == 1) {
    rotY += (tx - prevTouchX) * 0.01;
    rotX = constrain(rotX + (ty - prevTouchY) * 0.01, -HALF_PI + 0.05, HALF_PI - 0.05);
  } else if (dragMode == 2 && hasUnfoldFeature(stage)) {
    targetUnfold = constrain((tx - sliderX) / sliderW, 0, 1);
  }
  prevTouchX = tx;
  prevTouchY = ty;
}

void mouseReleased() {
  dragMode = 0;
}
