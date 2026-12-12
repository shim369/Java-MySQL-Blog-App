/* Java//MySQL Blog — Three.js scenes for the top page
   1) #heroCanvas : 3D の雨とネオンの粒子(マウスとスクロールでカメラが動く)
   2) #gridCanvas : フッターのネオン地形グリッド(奥から流れてくる)
   ビルド: cd frontend && npm install && npm run build:three (出力先: src/main/webapp/js/three-scene.min.js) */
import {
  WebGLRenderer, Scene, PerspectiveCamera, BufferGeometry, BufferAttribute,
  LineSegments, Points, Mesh, PlaneGeometry, ShaderMaterial, AdditiveBlending,
  Color, Vector2,
} from "three";

const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
const PINK = new Color("#ff2d95");
const CYAN = new Color("#2ef2ff");

/* shared pointer (-1..1) */
const pointer = new Vector2();
window.addEventListener("pointermove", (e) => {
  pointer.set((e.clientX / innerWidth) * 2 - 1, -((e.clientY / innerHeight) * 2 - 1));
}, { passive: true });

function makeRenderer(canvas) {
  const renderer = new WebGLRenderer({ canvas, antialias: true, alpha: true, powerPreference: "high-performance" });
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 1.6));
  renderer.setClearColor(0x000000, 0);
  return renderer;
}

/* Runs `frame(t)` only while the canvas is on screen; one still frame if motion is reduced. */
function runWhileVisible(canvas, renderer, camera, frame) {
  const t0 = performance.now();
  const elapsed = () => (performance.now() - t0) / 1000;
  let visible = true;
  let raf = 0;
  const resize = () => {
    const w = canvas.clientWidth, h = canvas.clientHeight;
    if (!w || !h) return;
    renderer.setSize(w, h, false);
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
  };
  new ResizeObserver(resize).observe(canvas);
  resize();
  const loop = () => {
    raf = 0;
    if (!visible) return;
    frame(elapsed());
    if (!reduceMotion) raf = requestAnimationFrame(loop);
  };
  new IntersectionObserver(([entry]) => {
    visible = entry.isIntersecting;
    if (visible && !raf) raf = requestAnimationFrame(loop);
  }).observe(canvas);
  if (reduceMotion) frame(6.0);
}

/* ------------------------------------------------------------------ */
/* 1) hero: rain + floating neon particles                             */
/* ------------------------------------------------------------------ */
function heroScene(canvas) {
  const renderer = makeRenderer(canvas);
  const scene = new Scene();
  const camera = new PerspectiveCamera(55, 1, 0.1, 100);
  camera.position.set(0, 0, 12);

  const small = innerWidth < 820;

  // --- rain: each drop is one line segment animated on the GPU
  const DROPS = small ? 700 : 1600;
  const pos = new Float32Array(DROPS * 2 * 3);
  const end = new Float32Array(DROPS * 2);
  const speed = new Float32Array(DROPS * 2);
  for (let i = 0; i < DROPS; i++) {
    const x = (Math.random() - 0.5) * 44;
    const y = (Math.random() - 0.5) * 40;
    const z = -Math.random() * 30 + 6;
    const s = 9 + Math.random() * 9;
    for (let k = 0; k < 2; k++) {
      const j = i * 2 + k;
      pos.set([x, y, z], j * 3);
      end[j] = k;
      speed[j] = s;
    }
  }
  const rainGeo = new BufferGeometry();
  rainGeo.setAttribute("position", new BufferAttribute(pos, 3));
  rainGeo.setAttribute("aEnd", new BufferAttribute(end, 1));
  rainGeo.setAttribute("aSpeed", new BufferAttribute(speed, 1));
  const rainMat = new ShaderMaterial({
    transparent: true, depthWrite: false, blending: AdditiveBlending,
    uniforms: { uTime: { value: 0 }, uColor: { value: new Color("#bfefff") } },
    vertexShader: /* glsl */`
      attribute float aEnd; attribute float aSpeed;
      uniform float uTime; varying float vA;
      void main() {
        vec3 p = position;
        p.y = mod(p.y - uTime * aSpeed + 20.0, 40.0) - 20.0;
        p += aEnd * vec3(0.18, 0.95, 0.0);          // tail of the streak, slight wind
        vec4 mv = modelViewMatrix * vec4(p, 1.0);
        vA = (1.0 - aEnd) * clamp(1.0 - (-mv.z - 4.0) / 34.0, 0.15, 1.0);
        gl_Position = projectionMatrix * mv;
      }`,
    fragmentShader: /* glsl */`
      uniform vec3 uColor; varying float vA;
      void main() { gl_FragColor = vec4(uColor, vA * 0.42); }`,
  });
  scene.add(new LineSegments(rainGeo, rainMat));

  // --- neon particles (pink / cyan bokeh drifting upward)
  const N = small ? 140 : 320;
  const ppos = new Float32Array(N * 3);
  const pcol = new Float32Array(N * 3);
  const psize = new Float32Array(N);
  const pphase = new Float32Array(N);
  for (let i = 0; i < N; i++) {
    ppos.set([(Math.random() - 0.5) * 36, (Math.random() - 0.5) * 24, -Math.random() * 22 + 4], i * 3);
    const c = Math.random() < 0.55 ? PINK : CYAN;
    pcol.set([c.r, c.g, c.b], i * 3);
    psize[i] = 0.6 + Math.random() * 2.4;
    pphase[i] = Math.random() * Math.PI * 2;
  }
  const pGeo = new BufferGeometry();
  pGeo.setAttribute("position", new BufferAttribute(ppos, 3));
  pGeo.setAttribute("aColor", new BufferAttribute(pcol, 3));
  pGeo.setAttribute("aSize", new BufferAttribute(psize, 1));
  pGeo.setAttribute("aPhase", new BufferAttribute(pphase, 1));
  const pMat = new ShaderMaterial({
    transparent: true, depthWrite: false, blending: AdditiveBlending,
    uniforms: { uTime: { value: 0 }, uPR: { value: renderer.getPixelRatio() } },
    vertexShader: /* glsl */`
      attribute vec3 aColor; attribute float aSize; attribute float aPhase;
      uniform float uTime; uniform float uPR;
      varying vec3 vColor; varying float vTw;
      void main() {
        vec3 p = position;
        p.y = mod(p.y + uTime * (0.25 + aSize * 0.06) + 12.0, 24.0) - 12.0;
        p.x += sin(uTime * 0.35 + aPhase) * 0.6;
        vec4 mv = modelViewMatrix * vec4(p, 1.0);
        gl_PointSize = aSize * uPR * (110.0 / -mv.z);
        vColor = aColor;
        vTw = 0.55 + 0.45 * sin(uTime * 1.7 + aPhase * 3.0);
        gl_Position = projectionMatrix * mv;
      }`,
    fragmentShader: /* glsl */`
      varying vec3 vColor; varying float vTw;
      void main() {
        float d = length(gl_PointCoord - 0.5);
        float a = smoothstep(0.5, 0.0, d);
        a = a * a;
        gl_FragColor = vec4(vColor, a * vTw * 0.9);
      }`,
  });
  scene.add(new Points(pGeo, pMat));

  const hero = canvas.closest(".hero");
  runWhileVisible(canvas, renderer, camera, (t) => {
    rainMat.uniforms.uTime.value = t;
    pMat.uniforms.uTime.value = t;
    // scrolling sinks the camera into the rain; the pointer sways it
    const prog = hero ? Math.min(scrollY / hero.offsetHeight, 1) : 0;
    camera.position.x += (pointer.x * 1.4 - camera.position.x) * 0.04;
    camera.position.y += (pointer.y * 0.8 - prog * 4 - camera.position.y) * 0.06;
    camera.rotation.z = -0.04 + pointer.x * 0.015;
    camera.lookAt(camera.position.x * 0.3, camera.position.y * 0.5, -10);
    renderer.render(scene, camera);
  });
}

/* ------------------------------------------------------------------ */
/* 2) footer: neon terrain grid flowing toward the viewer              */
/* ------------------------------------------------------------------ */
function gridScene(canvas) {
  const renderer = makeRenderer(canvas);
  const scene = new Scene();
  const camera = new PerspectiveCamera(60, 1, 0.1, 200);
  camera.position.set(0, 7.5, 34);
  camera.lookAt(0, 1.5, 0);

  const geo = new PlaneGeometry(140, 90, 140, 90);
  const mat = new ShaderMaterial({
    transparent: true, depthWrite: false, extensions: { derivatives: true },
    uniforms: { uTime: { value: 0 }, uPink: { value: PINK }, uCyan: { value: CYAN } },
    vertexShader: /* glsl */`
      uniform float uTime; varying vec2 vG; varying float vH; varying float vDist;
      float terrain(vec2 q) {
        float side = smoothstep(5.0, 30.0, abs(q.x));
        float h = sin(q.x * 0.21 + q.y * 0.27) * 1.7 + sin(q.x * 0.09 - q.y * 0.15) * 2.6
                + sin(q.y * 0.5 + q.x * 0.4) * 0.6 + 3.2;
        return side * h * (0.75 + side * 0.55);
      }
      void main() {
        vec2 q = vec2(position.x, position.y + uTime * 4.0);   // move the field toward the camera
        float h = terrain(q);
        vec3 p = vec3(position.x, position.y, h);
        vG = q; vH = h;
        vec4 mv = modelViewMatrix * vec4(p, 1.0);
        vDist = -mv.z;
        gl_Position = projectionMatrix * mv;
      }`,
    fragmentShader: /* glsl */`
      uniform vec3 uPink; uniform vec3 uCyan;
      varying vec2 vG; varying float vH; varying float vDist;
      void main() {
        vec2 g = vG / 2.5;
        vec2 w = abs(fract(g - 0.5) - 0.5) / fwidth(g);
        float line = 1.0 - min(min(w.x, w.y), 1.0);
        vec3 col = mix(uCyan, uPink, smoothstep(0.5, 7.0, vH));
        float fade = smoothstep(105.0, 30.0, vDist) * smoothstep(2.0, 12.0, vDist);
        float a = line * fade;
        gl_FragColor = vec4(col * (0.75 + line * 0.6), a);
      }`,
  });
  const terrain = new Mesh(geo, mat);
  terrain.rotation.x = -Math.PI / 2;
  scene.add(terrain);

  runWhileVisible(canvas, renderer, camera, (t) => {
    mat.uniforms.uTime.value = t;
    camera.position.x += (pointer.x * 3 - camera.position.x) * 0.03;
    camera.lookAt(camera.position.x * 0.4, 1.5, 0);
    renderer.render(scene, camera);
  });
}

/* ------------------------------------------------------------------ */
function supportsWebGL() {
  try {
    const c = document.createElement("canvas");
    return !!(c.getContext("webgl2") || c.getContext("webgl"));
  } catch { return false; }
}

function init() {
  const hero = document.getElementById("heroCanvas");
  const grid = document.getElementById("gridCanvas");
  if (!supportsWebGL()) {
    [hero, grid].forEach((c) => c && c.remove());
    document.documentElement.classList.add("no-webgl");
    return;
  }
  try { if (hero) heroScene(hero); } catch (e) { console.warn("hero scene disabled", e); hero && hero.remove(); }
  try { if (grid) gridScene(grid); } catch (e) { console.warn("grid scene disabled", e); grid && grid.remove(); }
  document.documentElement.classList.add("webgl-ready");
}

if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
else init();
