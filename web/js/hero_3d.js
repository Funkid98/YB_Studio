/**
 * Youssef Borcheni Portfolio — Interactive 3D WebGL Hero Scene (Three.js)
 *
 * - Full-bleed responsive sizing via ResizeObserver + window resize
 * - Continuous smooth 3D orbital spin around the metallic centerpiece
 * - Hover any 3D floating screen -> highlights in DaVinci playhead red (#FF4D42),
 *   scales up, slows orbit, and PLAYS the real video live via VideoTexture!
 * - Move cursor away -> pauses video immediately (max 1 video playing at once)
 * - Works over Flutter CanvasKit via direct setPointer(nx, ny) raycasting
 */
(function () {
  window.YoussefHero3D = (function () {
    const instances = new Map();

    function supportsWebGL() {
      try {
        const canvas = document.createElement('canvas');
        return !!(
          window.WebGLRenderingContext &&
          (canvas.getContext('webgl') || canvas.getContext('experimental-webgl'))
        );
      } catch (e) {
        return false;
      }
    }

    function prefersReducedMotion() {
      return (
        window.matchMedia &&
        window.matchMedia('(prefers-reduced-motion: reduce)').matches
      );
    }

    function createLabelTexture(title, code, accent) {
      const c = document.createElement('canvas');
      c.width = 512;
      c.height = 128;
      const ctx = c.getContext('2d');
      ctx.clearRect(0, 0, c.width, c.height);

      ctx.fillStyle = 'rgba(20, 20, 23, 0.82)';
      ctx.fillRect(10, 14, c.width - 20, c.height - 28);

      ctx.strokeStyle = accent ? 'rgba(255,77,66,0.92)' : 'rgba(240,240,242,0.35)';
      ctx.lineWidth = 2.5;
      ctx.strokeRect(10, 14, c.width - 20, c.height - 28);

      ctx.fillStyle = accent ? '#FF4D42' : '#F0F0F2';
      ctx.font = '700 30px "Space Grotesk", "Inter", sans-serif';
      ctx.fillText(title, 28, 62);

      ctx.fillStyle = 'rgba(242,240,234,0.75)';
      ctx.font = '500 18px "JetBrains Mono", monospace';
      ctx.fillText(code, 28, 94);

      const tex = new THREE.CanvasTexture(c);
      tex.needsUpdate = true;
      return tex;
    }

    function mount(containerId, options) {
      options = options || {};
      const container = document.getElementById(containerId);
      if (!container) return false;
      if (instances.has(containerId)) return true;

      if (typeof THREE === 'undefined' || !supportsWebGL()) {
        console.warn('[YoussefHero3D] WebGL or Three.js unavailable — using fallback.');
        return false;
      }

      const isCompact = options.compact === true || window.innerWidth < 768;
      const reduced = prefersReducedMotion();

      const scene = new THREE.Scene();
      scene.fog = new THREE.FogExp2(0x141417, isCompact ? 0.042 : 0.024);

      function getSize() {
        const rect = container.getBoundingClientRect();
        const w = rect.width >= 100 ? rect.width : window.innerWidth;
        const h = rect.height >= 100 ? rect.height : window.innerHeight;
        return { w: Math.max(1, Math.floor(w)), h: Math.max(1, Math.floor(h)) };
      }

      const initSize = getSize();
      const camera = new THREE.PerspectiveCamera(42, initSize.w / initSize.h, 0.1, 100);
      const baseCamX = isCompact ? 0.0 : -0.35;
      const baseCamZ = isCompact ? 13.0 : 11.2;
      camera.position.set(baseCamX, 0.15, baseCamZ);

      const renderer = new THREE.WebGLRenderer({
        antialias: true,
        alpha: true,
        powerPreference: 'high-performance',
      });
      renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, isCompact ? 1.5 : 2));
      renderer.setSize(initSize.w, initSize.h, false);
      renderer.setClearColor(0x141417, 0);
      renderer.toneMapping = THREE.ACESFilmicToneMapping;
      renderer.toneMappingExposure = 1.22;

      const canvas = renderer.domElement;
      canvas.style.position = 'absolute';
      canvas.style.inset = '0';
      canvas.style.width = '100%';
      canvas.style.height = '100%';
      canvas.style.display = 'block';
      canvas.style.pointerEvents = 'none';

      container.style.position = 'absolute';
      container.style.inset = '0';
      container.style.width = '100%';
      container.style.height = '100%';
      container.style.overflow = 'hidden';
      container.innerHTML = '';
      container.appendChild(canvas);

      // Atmospheric studio lighting
      const ambient = new THREE.AmbientLight(0xf0f0f2, 0.58);
      scene.add(ambient);

      const keyLight = new THREE.DirectionalLight(0xffffff, 1.55);
      keyLight.position.set(5, 7, 10);
      scene.add(keyLight);

      const limeRim = new THREE.PointLight(0xff4d42, isCompact ? 3.2 : 4.5, 28);
      limeRim.position.set(2.5, 1.8, 5.5);
      scene.add(limeRim);

      const coolFill = new THREE.PointLight(0x38bdf8, 2.4, 26);
      coolFill.position.set(6.5, -2.5, 3.5);
      scene.add(coolFill);

      // Right-shifted showcase cluster
      const clusterX = isCompact ? 0.0 : 2.35;
      const world = new THREE.Group();
      world.position.set(clusterX, 0.0, 0.0);
      scene.add(world);

      // ─── 1. Abstract Metallic Cinema Aperture Rings & Sculpture ───
      const chromeMat = new THREE.MeshStandardMaterial({
        color: 0xd8d8d4,
        metalness: 0.92,
        roughness: 0.16,
      });
      const darkMetalMat = new THREE.MeshStandardMaterial({
        color: 0x22222a,
        metalness: 0.85,
        roughness: 0.3,
      });
      const limeWireMat = new THREE.MeshBasicMaterial({
        color: 0xff4d42,
        wireframe: true,
        transparent: true,
        opacity: 0.28,
      });

      const outerRing = new THREE.Mesh(
        new THREE.TorusGeometry(isCompact ? 3.1 : 3.95, 0.038, 16, 128),
        chromeMat
      );
      outerRing.position.set(0.0, 0.0, -1.5);
      outerRing.rotation.set(0.45, -0.25, 0.18);
      world.add(outerRing);

      const innerRing = new THREE.Mesh(
        new THREE.TorusGeometry(isCompact ? 2.1 : 2.6, 0.08, 20, 96),
        darkMetalMat
      );
      innerRing.position.set(0.0, 0.0, -1.2);
      innerRing.rotation.set(-0.28, 0.48, -0.08);
      world.add(innerRing);

      const sculptureGroup = new THREE.Group();
      sculptureGroup.position.set(0, 0.15, -0.2);
      const knot = new THREE.Mesh(
        new THREE.TorusKnotGeometry(0.84, 0.19, 120, 18, 2, 3),
        chromeMat
      );
      sculptureGroup.add(knot);
      const knotCage = new THREE.Mesh(
        new THREE.IcosahedronGeometry(1.42, 1),
        limeWireMat
      );
      sculptureGroup.add(knotCage);
      world.add(sculptureGroup);

      // ─── 2. Spinning 3D Orbital Carousel of Live-Playable Video Screens ───
      const loader = new THREE.TextureLoader();
      const carousel = new THREE.Group();
      world.add(carousel);

      const screenConfigs = isCompact
        ? [
          {
            thumb: 'assets/thumbnails/alphaz.jpg',
            video: 'assets/videos/alphaz.mp4',
            w: 1.9,
            h: 3.1,
            angle: 0.2,
            radius: 2.35,
            yOffset: 0.2,
            phase: 0.0,
            accent: true,
          },
          {
            thumb: 'assets/thumbnails/fastcut.jpg',
            video: 'assets/videos/fastcut.mp4',
            w: 2.5,
            h: 1.42,
            angle: Math.PI + 0.2,
            radius: 2.35,
            yOffset: -0.45,
            phase: 1.8,
            accent: false,
          },
        ]
        : [
          {
            thumb: 'assets/thumbnails/alphaz.jpg',
            video: 'assets/videos/alphaz.mp4',
            w: 1.98,
            h: 3.22,
            angle: 0.0,
            radius: 3.15,
            yOffset: 0.28,
            phase: 0.0,
            accent: true,
          },
          {
            thumb: 'assets/thumbnails/akatsuki.jpg',
            video: 'assets/videos/akatsuki.mp4',
            w: 1.78,
            h: 2.9,
            angle: (Math.PI * 2) / 5,
            radius: 3.25,
            yOffset: -0.15,
            phase: 1.3,
            accent: false,
          },
          {
            thumb: 'assets/thumbnails/fastcut.jpg',
            video: 'assets/videos/fastcut.mp4',
            w: 2.85,
            h: 1.62,
            angle: ((Math.PI * 2) / 5) * 2,
            radius: 3.35,
            yOffset: -0.52,
            phase: 2.5,
            accent: false,
          },
          {
            thumb: 'assets/thumbnails/color_after.jpg',
            video: 'assets/videos/color_grading.mp4',
            w: 1.68,
            h: 2.74,
            angle: ((Math.PI * 2) / 5) * 3,
            radius: 3.15,
            yOffset: 0.42,
            phase: 3.7,
            accent: false,
          },
          {
            thumb: 'assets/thumbnails/gym.jpg',
            video: 'assets/videos/gym.mp4',
            w: 1.68,
            h: 2.74,
            angle: ((Math.PI * 2) / 5) * 4,
            radius: 3.2,
            yOffset: -0.25,
            phase: 4.9,
            accent: false,
          },
        ];

      const interactiveMeshes = [];
      const screens = [];
      const videoElements = [];

      screenConfigs.forEach(function (cfg) {
        const group = new THREE.Group();
        const x = Math.sin(cfg.angle) * cfg.radius;
        const z = Math.cos(cfg.angle) * cfg.radius;
        group.position.set(x, cfg.yOffset, z);
        // Face outward from carousel center
        group.rotation.y = cfg.angle;

        // Dark beveled monitor frame
        const frameGeo = new THREE.BoxGeometry(cfg.w + 0.14, cfg.h + 0.14, 0.09);
        const frameMesh = new THREE.Mesh(frameGeo, darkMetalMat);
        frameMesh.position.z = -0.05;
        group.add(frameMesh);

        // Edge highlight outline (lights up DaVinci playhead red on hover!)
        const edges = new THREE.EdgesGeometry(frameGeo);
        const edgeMat = new THREE.LineBasicMaterial({
          color: cfg.accent ? 0xff4d42 : 0x6f6f7a,
          transparent: true,
          opacity: cfg.accent ? 0.9 : 0.55,
        });
        const edgeLines = new THREE.LineSegments(edges, edgeMat);
        edgeLines.position.z = -0.05;
        group.add(edgeLines);

        // Static thumbnail texture (shown immediately on load & when not hovered)
        const thumbTex = loader.load(cfg.thumb);
        thumbTex.anisotropy = 4;

        // Double-sided so back of spinning card still looks clean
        const screenMat = new THREE.MeshBasicMaterial({
          map: thumbTex,
          color: 0xf4f4f0,
          side: THREE.DoubleSide,
        });
        const screenMesh = new THREE.Mesh(
          new THREE.PlaneGeometry(cfg.w, cfg.h),
          screenMat
        );
        screenMesh.userData.screenGroup = group;
        group.add(screenMesh);
        interactiveMeshes.push(screenMesh);

        // Lazy HTML5 <video> element for hover playback (only loads metadata until hovered)
        const videoEl = document.createElement('video');
        videoEl.src = cfg.video;
        videoEl.muted = true;
        videoEl.loop = true;
        videoEl.playsInline = true;
        videoEl.crossOrigin = 'anonymous';
        videoEl.preload = 'metadata';
        videoEl.setAttribute('controlsList', 'nodownload noplaybackrate');
        videoEl.setAttribute('disablePictureInPicture', 'true');
        videoEl.setAttribute('disableRemotePlayback', 'true');
        videoEl.addEventListener('contextmenu', function (e) { e.preventDefault(); });
        videoEl.addEventListener('dragstart', function (e) { e.preventDefault(); });
        videoElements.push(videoEl);

        const videoTex = new THREE.VideoTexture(videoEl);
        videoTex.minFilter = THREE.LinearFilter;
        videoTex.magFilter = THREE.LinearFilter;

        // Subtle "LIVE" playhead red indicator bar on top-left corner (glows bright on hover)
        const recDotMat = new THREE.MeshBasicMaterial({
          color: 0xff4d42,
          transparent: true,
          opacity: cfg.accent ? 0.95 : 0.0,
        });
        const recBar = new THREE.Mesh(
          new THREE.PlaneGeometry(0.46, 0.075),
          recDotMat
        );
        recBar.position.set(-cfg.w / 2 + 0.3, cfg.h / 2 + 0.16, 0.03);
        group.add(recBar);

        group.userData = {
          baseAngle: cfg.angle,
          baseY: cfg.yOffset,
          radius: cfg.radius,
          phase: cfg.phase,
          accent: cfg.accent,
          edgeMat: edgeMat,
          recDotMat: recDotMat,
          screenMat: screenMat,
          thumbTex: thumbTex,
          videoTex: videoTex,
          videoEl: videoEl,
          isPlaying: false,
          targetScale: 1.0,
          currentScale: 1.0,
        };
        screens.push(group);
        carousel.add(group);
      });

      // ─── 3. Floating Typography Callout Cards ───
      const floatingLabels = [];
      if (!isCompact) {
        const badges = [
          { title: 'HOVER TO PLAY', code: '3D REEL // LIVE PREVIEW', pos: [0.35, 2.75, 0.9], rot: [0.02, -0.18, 0.02], accent: true },
          { title: 'COLOR LAB', code: 'LOG -> REC.709 / FILM', pos: [-0.85, -2.65, 1.1], rot: [-0.04, 0.14, -0.02], accent: false },
        ];
        badges.forEach(function (b, idx) {
          const tex = createLabelTexture(b.title, b.code, b.accent);
          const mesh = new THREE.Mesh(
            new THREE.PlaneGeometry(2.55, 0.64),
            new THREE.MeshBasicMaterial({ map: tex, transparent: true, side: THREE.DoubleSide })
          );
          mesh.position.set(b.pos[0], b.pos[1], b.pos[2]);
          mesh.rotation.set(b.rot[0], b.rot[1], b.rot[2]);
          mesh.userData = { baseY: b.pos[1], phase: idx * 2.1 + 0.9 };
          floatingLabels.push(mesh);
          world.add(mesh);
        });
      }

      // ─── 4. Atmospheric Particle Field ───
      const particleCount = isCompact ? 140 : 340;
      const pPos = new Float32Array(particleCount * 3);
      for (let i = 0; i < particleCount; i++) {
        pPos[i * 3] = (Math.random() - 0.5) * 20;
        pPos[i * 3 + 1] = (Math.random() - 0.5) * 14;
        pPos[i * 3 + 2] = (Math.random() - 0.5) * 12 - 1;
      }
      const pGeo = new THREE.BufferGeometry();
      pGeo.setAttribute('position', new THREE.BufferAttribute(pPos, 3));
      const pMat = new THREE.PointsMaterial({
        color: 0xff4d42,
        size: isCompact ? 0.048 : 0.042,
        transparent: true,
        opacity: 0.45,
      });
      const particles = new THREE.Points(pGeo, pMat);
      world.add(particles);

      const grid = new THREE.GridHelper(32, 32, 0x383844, 0x22222a);
      grid.position.y = -4.2;
      grid.material.transparent = true;
      grid.material.opacity = 0.38;
      world.add(grid);

      // ─── Hover / Raycasting State ───
      const raycaster = new THREE.Raycaster();
      const pointerNDC = new THREE.Vector2(-99, -99); // off-screen initially

      const state = {
        targetX: 0,
        targetY: 0,
        currentX: 0,
        currentY: 0,
        scrollProgress: 0,
        orbitAngle: 0,
        orbitSpeed: reduced ? 0.0 : 0.24,
        hoveredGroup: null,
        rafId: null,
        disposed: false,
      };

      function stopScreen(group) {
        if (!group) return;
        const u = group.userData;
        if (u.isPlaying) {
          try {
            u.videoEl.pause();
          } catch (_) { }
          u.isPlaying = false;
        }
        u.screenMat.map = u.thumbTex;
        u.screenMat.needsUpdate = true;
        u.edgeMat.color.setHex(u.accent ? 0xff4d42 : 0x6f6f7a);
        u.edgeMat.opacity = u.accent ? 0.9 : 0.55;
        u.recDotMat.opacity = u.accent ? 0.95 : 0.0;
        u.targetScale = 1.0;
      }

      function playScreen(group) {
        if (!group) return;
        const u = group.userData;
        u.edgeMat.color.setHex(0xff4d42);
        u.edgeMat.opacity = 1.0;
        u.recDotMat.opacity = 1.0;
        u.targetScale = 1.12;
        if (!u.isPlaying) {
          const p = u.videoEl.play();
          u.isPlaying = true;
          if (p && typeof p.then === 'function') {
            p.then(function () {
              if (state.hoveredGroup === group) {
                u.screenMat.map = u.videoTex;
                u.screenMat.needsUpdate = true;
              }
            }).catch(function () {
              // Autoplay blocked or not ready — keep crisp thumbnail gracefully
            });
          } else {
            u.screenMat.map = u.videoTex;
            u.screenMat.needsUpdate = true;
          }
        }
      }

      function updateHoverFromPointer() {
        if (pointerNDC.x < -1.1 || pointerNDC.x > 1.1 || pointerNDC.y < -1.1 || pointerNDC.y > 1.1) {
          if (state.hoveredGroup) {
            stopScreen(state.hoveredGroup);
            state.hoveredGroup = null;
          }
          return;
        }

        raycaster.setFromCamera(pointerNDC, camera);
        const hits = raycaster.intersectObjects(interactiveMeshes, false);
        const hitGroup = hits.length > 0 ? hits[0].object.userData.screenGroup : null;

        if (hitGroup !== state.hoveredGroup) {
          if (state.hoveredGroup) stopScreen(state.hoveredGroup);
          state.hoveredGroup = hitGroup;
          if (state.hoveredGroup) playScreen(state.hoveredGroup);
        }
      }

      function setPointerInternal(nx, ny) {
        state.targetX = Math.max(-1, Math.min(1, nx));
        state.targetY = Math.max(-1, Math.min(1, ny));
        // Convert to Three.js NDC: x in [-1, 1], y in [1, -1] (inverted vertically)
        pointerNDC.set(state.targetX, -state.targetY);
      }

      function onMouseMove(e) {
        const w = window.innerWidth || 1;
        const h = window.innerHeight || 1;
        setPointerInternal((e.clientX / w) * 2 - 1, (e.clientY / h) * 2 - 1);
      }

      function onMouseLeave() {
        pointerNDC.set(-99, -99);
        if (state.hoveredGroup) {
          stopScreen(state.hoveredGroup);
          state.hoveredGroup = null;
        }
      }

      function onResize() {
        if (state.disposed || !container) return;
        const s = getSize();
        camera.aspect = s.w / s.h;
        camera.updateProjectionMatrix();
        renderer.setSize(s.w, s.h, false);
      }

      window.addEventListener('mousemove', onMouseMove, { passive: true });
      window.addEventListener('mouseleave', onMouseLeave, { passive: true });
      window.addEventListener('resize', onResize, { passive: true });

      let resizeObserver = null;
      if (typeof ResizeObserver !== 'undefined') {
        resizeObserver = new ResizeObserver(onResize);
        resizeObserver.observe(container);
      }

      const clock = new THREE.Clock();
      let lastTime = 0;

      function animate() {
        if (state.disposed) return;
        state.rafId = requestAnimationFrame(animate);

        const t = reduced ? 0 : clock.getElapsedTime();
        const dt = Math.min(0.05, Math.max(0.001, t - lastTime));
        lastTime = t;

        // Smooth mouse damping
        state.currentX += (state.targetX - state.currentX) * 0.08;
        state.currentY += (state.targetY - state.currentY) * 0.08;

        const mx = state.currentX;
        const my = state.currentY;
        const scrollOffset = state.scrollProgress * 2.1;

        // Continuous spin — pauses/slows smoothly while you hover a video so you can watch it!
        const targetSpeed = reduced ? 0.0 : (state.hoveredGroup ? 0.0 : 0.24);
        state.orbitSpeed += (targetSpeed - state.orbitSpeed) * 0.08;
        state.orbitAngle += state.orbitSpeed * dt;
        carousel.rotation.y = state.orbitAngle + mx * 0.28;
        carousel.rotation.x = my * 0.08;

        // Camera parallax
        camera.position.x = baseCamX + mx * 0.9;
        camera.position.y = -my * 0.58 + 0.15 - scrollOffset * 0.35;
        camera.position.z = baseCamZ + scrollOffset * 0.85;
        camera.lookAt(clusterX * 0.28 + mx * 0.35, -my * 0.18, 0.0);

        // Dynamic lime rim light follows cursor
        limeRim.position.x = clusterX + mx * 4.5;
        limeRim.position.y = -my * 3.2 + 0.8;

        // Metallic sculpture & rings spin smoothly
        sculptureGroup.rotation.x = t * 0.22 + my * 0.4;
        sculptureGroup.rotation.y = t * 0.3 + mx * 0.5;
        knotCage.rotation.y = -t * 0.38 - mx * 0.35;
        outerRing.rotation.z = t * 0.09;
        outerRing.rotation.x = 0.45 + my * 0.18;
        innerRing.rotation.y = -t * 0.14 + mx * 0.28;

        // Update raycast hover every frame so spinning cards entering under cursor also play!
        updateHoverFromPointer();

        // Smooth float + gentle self-spin + hover scale on every video screen
        for (let i = 0; i < screens.length; i++) {
          const s = screens[i];
          const u = s.userData;
          u.currentScale += (u.targetScale - u.currentScale) * 0.12;
          s.scale.setScalar(u.currentScale);
          s.position.y = u.baseY + Math.sin(t * 0.82 + u.phase) * 0.18;
          if (!u.isPlaying) {
            // Subtle breathing tilt on spinning cards
            s.rotation.x = Math.sin(t * 0.55 + u.phase) * 0.06;
          } else {
            s.rotation.x *= 0.85;
          }
        }

        for (let i = 0; i < floatingLabels.length; i++) {
          const lbl = floatingLabels[i];
          lbl.position.y = lbl.userData.baseY + Math.sin(t * 0.72 + lbl.userData.phase) * 0.12;
        }

        particles.rotation.y = t * 0.032 + mx * 0.08;
        particles.rotation.x = my * 0.06;

        renderer.render(scene, camera);
      }

      animate();

      setTimeout(onResize, 120);
      setTimeout(onResize, 500);

      instances.set(containerId, {
        state: state,
        dispose: function () {
          state.disposed = true;
          if (state.rafId) cancelAnimationFrame(state.rafId);
          window.removeEventListener('mousemove', onMouseMove);
          window.removeEventListener('mouseleave', onMouseLeave);
          window.removeEventListener('resize', onResize);
          if (resizeObserver) resizeObserver.disconnect();
          videoElements.forEach(function (v) {
            try {
              v.pause();
              v.src = '';
              v.load();
            } catch (_) { }
          });
          renderer.dispose();
          if (canvas.parentNode) canvas.parentNode.removeChild(canvas);
        },
        setScroll: function (progress) {
          state.scrollProgress = Math.max(0, Math.min(1, progress || 0));
        },
        setPointer: function (nx, ny) {
          setPointerInternal(nx || 0, ny || 0);
        },
      });

      return true;
    }

    function setScroll(containerId, progress) {
      const inst = instances.get(containerId);
      if (inst) inst.setScroll(progress);
    }

    function setPointer(containerId, nx, ny) {
      const inst = instances.get(containerId);
      if (inst) inst.setPointer(nx, ny);
    }

    function dispose(containerId) {
      const inst = instances.get(containerId);
      if (inst) {
        inst.dispose();
        instances.delete(containerId);
      }
    }

    return {
      mount: mount,
      setScroll: setScroll,
      setPointer: setPointer,
      dispose: dispose,
      supportsWebGL: supportsWebGL,
    };
  })();
})();
