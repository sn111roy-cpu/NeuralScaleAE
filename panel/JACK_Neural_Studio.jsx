/*
  JACK Neural Studio — After Effects 2026 ScriptUI panel
  Brand: JACK / red-orange gradient
  Requires JACK Neural OpenGPU and/or the user-supplied DLSS 5 Visual Enhancer.
*/
(function JACKNeuralStudio(thisObj) {
    function selectedLayer() {
        if (!app.project || !app.project.activeItem || !(app.project.activeItem instanceof CompItem)) {
            alert("JACK: Open a composition first.");
            return null;
        }
        var s = app.project.activeItem.selectedLayers;
        if (!s || s.length < 1) {
            alert("JACK: Select one video/layer first.");
            return null;
        }
        return s[0];
    }

    function addEffect(layer, names) {
        var fx = layer.property("ADBE Effect Parade");
        var i, e;
        for (i = 0; i < names.length; i++) {
            try {
                e = fx.addProperty(names[i]);
                if (e) return e;
            } catch (err) {}
        }
        return null;
    }

    function prop(effect, name) {
        try { return effect.property(name); } catch (e) { return null; }
    }

    function setVal(effect, name, value) {
        var p = prop(effect, name);
        if (p) {
            try { p.setValue(value); return true; } catch (e) {}
        }
        return false;
    }

    function applyOpen(mode, preset, scale, strength, sourceFps) {
        var layer = selectedLayer();
        if (!layer) return;
        app.beginUndoGroup("JACK Neural Studio");
        var e = addEffect(layer, ["JACK.NeuralOpenGPU", "JACK Neural OpenGPU"]);
        if (!e) {
            app.endUndoGroup();
            alert("JACK Neural OpenGPU effect not found. Install the JACK plugin folder first.");
            return;
        }
        if (preset) setVal(e, "Preset", preset);
        if (mode) setVal(e, "Mode", mode);
        if (scale) setVal(e, "Scale", scale);
        if (strength !== undefined && strength !== null) setVal(e, "AI Strength", strength);
        if (sourceFps) setVal(e, "Source FPS", sourceFps);
        app.endUndoGroup();
    }

    function applyDLSS5() {
        var layer = selectedLayer();
        if (!layer) return;
        app.beginUndoGroup("JACK DLSS 5 Neural Rendering");
        var e = addEffect(layer, ["Merserk DLSS 5 Visual Enhancer", "DLSS 5 Visual Enhancer"]);
        app.endUndoGroup();
        if (!e) alert("DLSS 5 Visual Enhancer was not found. Keep the supplied DLSS5 runtime files inside the JACK plugin folder.");
    }

    function applyUltimate() {
        var layer = selectedLayer();
        if (!layer) return;
        app.beginUndoGroup("JACK Ultimate Enhance");

        var dlss = addEffect(layer, ["Merserk DLSS 5 Visual Enhancer", "DLSS 5 Visual Enhancer"]);
        var ai = addEffect(layer, ["JACK.NeuralOpenGPU", "JACK Neural OpenGPU"]);

        if (ai) {
            setVal(ai, "Preset", 2);              // Realistic
            setVal(ai, "Mode", 5);                // Smart Color Grade
            setVal(ai, "Smart Grade Strength", 42);
            setVal(ai, "Contrast", 104);
            setVal(ai, "Saturation", 102);
        }

        app.endUndoGroup();

        if (!dlss && !ai) alert("JACK effects were not found. Run the installer first.");
        else if (!dlss) alert("JACK OpenGPU applied. DLSS 5 backend was not found, so only the open-GPU stage was added.");
    }

    function makeButton(parent, title, handler) {
        var b = parent.add("button", undefined, title);
        b.preferredSize = [170, 34];
        b.onClick = handler;
        return b;
    }

    function buildUI(thisObj) {
        var w = (thisObj instanceof Panel) ? thisObj : new Window("palette", "JACK Neural Studio", undefined, {resizeable:true});
        w.orientation = "column";
        w.alignChildren = ["fill", "top"];
        w.spacing = 8;
        w.margins = 8;

        var header = w.add("panel", undefined, "");
        header.preferredSize = [390, 88];
        header.minimumSize.height = 88;

        header.onDraw = function() {
            var g = this.graphics;
            var width = this.size.width;
            var height = this.size.height;
            var bg = g.newBrush(g.BrushType.SOLID_COLOR, [0.055,0.055,0.060,1]);
            g.rectPath(0, 0, width, height);
            g.fillPath(bg);

            var steps = 64;
            var i, t, r, gr, b, brush;
            var stripeH = 8;
            for (i = 0; i < steps; i++) {
                t = i / (steps - 1);
                r = 0.95 + (1.00 - 0.95) * t;
                gr = 0.05 + (0.48 - 0.05) * t;
                b = 0.01;
                brush = g.newBrush(g.BrushType.SOLID_COLOR, [r, gr, b, 1]);
                g.rectPath(i * width / steps, height - stripeH, Math.ceil(width / steps) + 1, stripeH);
                g.fillPath(brush);
            }
        };

        header.orientation = "column";
        header.alignChildren = ["center","center"];
        header.spacing = 2;

        var logo = header.add("group");
        logo.orientation = "row";
        logo.spacing = 0;
        var logoLetters = ["J","A","C","K"];
        var logoColors = [
            [1.00,0.08,0.02,1],
            [1.00,0.20,0.02,1],
            [1.00,0.36,0.02,1],
            [1.00,0.52,0.02,1]
        ];
        var li, lt;
        for (li = 0; li < logoLetters.length; li++) {
            lt = logo.add("statictext", undefined, logoLetters[li]);
            lt.graphics.font = ScriptUI.newFont("Arial", "BOLD", 30);
            lt.graphics.foregroundColor = lt.graphics.newPen(lt.graphics.PenType.SOLID_COLOR, logoColors[li], 1);
        }

        var sub = header.add("statictext", undefined, "NEURAL STUDIO  |  DLSS 5  |  AI 4K  |  FRAME AI");
        sub.alignment = ["center","bottom"];
        sub.graphics.font = ScriptUI.newFont("Arial", "BOLD", 11);
        sub.graphics.foregroundColor = sub.graphics.newPen(sub.graphics.PenType.SOLID_COLOR, [1,0.92,0.82,1], 1);

        var hero = w.add("group");
        hero.orientation = "row";
        hero.alignChildren = ["fill","center"];
        makeButton(hero, "JACK ULTIMATE", applyUltimate);
        makeButton(hero, "DLSS 5 NEURAL", applyDLSS5);

        var tabs = w.add("panel", undefined, "AI Enhancement");
        tabs.orientation = "column";
        tabs.alignChildren = ["fill","top"];
        tabs.margins = 10;

        var r1 = tabs.add("group"); r1.orientation = "row";
        makeButton(r1, "AI 4K UPSCALE", function(){ applyOpen(1, 6, 3, 58, null); });
        makeButton(r1, "FAST UPSCALE", function(){ applyOpen(2, 2, 3, 50, null); });

        var r2 = tabs.add("group"); r2.orientation = "row";
        makeButton(r2, "FRAME AI 30→60", function(){
            if (app.project && app.project.activeItem && app.project.activeItem instanceof CompItem) {
                app.project.activeItem.frameRate = 60;
            }
            applyOpen(3, 2, null, 55, 30);
        });
        makeButton(r2, "NEURAL AA", function(){ applyOpen(4, 2, null, 50, null); });

        var r3 = tabs.add("group"); r3.orientation = "row";
        makeButton(r3, "AI DENOISE", function(){ applyOpen(7, 2, null, 28, null); });
        makeButton(r3, "AI DEBLUR", function(){ applyOpen(8, 5, null, 62, null); });

        var looks = w.add("panel", undefined, "JACK Looks");
        looks.orientation = "column";
        looks.alignChildren = ["fill","top"];
        looks.margins = 10;

        var r4 = looks.add("group"); r4.orientation = "row";
        makeButton(r4, "REALISTIC", function(){ applyOpen(5, 2, null, 55, null); });
        makeButton(r4, "CINEMATIC", function(){ applyOpen(5, 3, null, 50, null); });

        var r5 = looks.add("group"); r5.orientation = "row";
        makeButton(r5, "SKIN DETAIL", function(){ applyOpen(6, 4, 3, 42, null); });
        makeButton(r5, "ENVIRONMENT", function(){ applyOpen(6, 5, 3, 68, null); });

        var footer = w.add("statictext", undefined, "JACK • Built for fast paid editing workflows");
        footer.alignment = ["center","bottom"];
        footer.graphics.foregroundColor = footer.graphics.newPen(footer.graphics.PenType.SOLID_COLOR, [1,0.45,0.12,1], 1);

        w.onResizing = w.onResize = function(){ this.layout.resize(); };
        w.layout.layout(true);
        return w;
    }

    var ui = buildUI(thisObj);
    if (ui instanceof Window) {
        ui.center();
        ui.show();
    }
})(this);
