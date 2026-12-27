pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import Quickshell
import "../../components"
import "../../components/custom"
import "../../settings"
import "../popup"

Item {
    id: _

    property real edge: (Settings.edge)
    property real radius: (Settings.radius > 0 ? Settings.radius + Settings.space: 0)
    property real surfaceOpacity: (Settings.opacity)
    property color surfaceColor: (Settings.colors.surface)
    property color outlineColor: (Settings.colors.outline)
    readonly property Region region: Region {

        width: ShellState.keyboardFocus ? _.width: 0
        height: ShellState.keyboardFocus ? _.height: 0

        regions: _.children.map(p => p?.region).filter(Boolean)
    }

    Behavior on surfaceOpacity { CustomNumberAnimation {} }
    Behavior on radius { CustomNumberAnimation { onRunningChanged: ExclusiveZones.set(); } }
    Behavior on edge { CustomNumberAnimation { onRunningChanged: ExclusiveZones.set(); } }

    component ScreenEdge:
    Panel {
        anchors.margins: -_.radius
        implicitWidth: _.edge > 0 ? _.edge - this.anchors.margins: 0
        implicitHeight: _.edge > 0 ? _.edge - this.anchors.margins: 0
        Behavior on width {}
        Behavior on height {}
    }

    anchors.fill: parent

    // for ExclusiveZones
    ScreenEdge { customX: parent.width / 2; anchors.top: parent.top; }
    ScreenEdge { customY: parent.height / 2; anchors.left: parent.left; }
    ScreenEdge { customY: parent.height / 2; anchors.right: parent.right; }
    ScreenEdge { customX: parent.width / 2; anchors.bottom: parent.bottom; }

    // for true screenEdge
    ScreenEdge { anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right; }
    ScreenEdge { anchors.top: parent.top; anchors.left: parent.left; anchors.bottom: parent.bottom; }
    ScreenEdge { anchors.top: parent.top; anchors.right: parent.right; anchors.bottom: parent.bottom; }
    ScreenEdge { anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom; }

    Popup {}

    Item {

        z: -1

        MouseArea { implicitWidth: _.width; implicitHeight: _.height; onClicked: ShellState.close(); }

        Shape {

            implicitWidth: _.width
            implicitHeight: _.height

            preferredRendererType: Shape.CurveRenderer

            ShapePath {

                fillColor: Qt.rgba(_.surfaceColor.r, _.surfaceColor.g, _.surfaceColor.b, _.surfaceOpacity)

                strokeColor: _.outlineColor
                strokeWidth: 1

                joinStyle: ShapePath.MiterJoin

                PathSvg { path: _.buildSvg(_.children); }
            }
        }
    }

    function buildSvg(rects: list<Item>): string
    {
        const grid = this.buildGrid(rects);
        if (!grid) return "";
        return this.toSvgRounded(this.simplify(this.linkLoops(this.collectEdges(grid)), grid), _.radius);
    }
    function buildGrid(rects: list<Item>): var
    {
        const xsRaw = [], ysRaw = [];
        const valid = [];
        for (const r of rects)
        {
            if (r.width <= 0 || r.height <= 0) continue;
            valid.push(r);
            xsRaw.push(r.x, r.x + r.width);
            ysRaw.push(r.y, r.y + r.height);
        }
        if (valid.length === 0) return null;

        const uniq = a => [...new Set(a)].sort((p, q) => p - q);
        const xs = uniq(xsRaw), ys = uniq(ysRaw);

        const filled = [];
        for (let i = 0; i < ys.length - 1; i++)
        {
            filled.push(new Array(xs.length - 1).fill(false));
        }

        const xIndex = new Map(xs.map((x, i) => [x, i]));
        const yIndex = new Map(ys.map((y, i) => [y, i]));
        for (const r of valid)
        {
            const c0 = xIndex.get(r.x);
            const c1 = xIndex.get(r.x + r.width);
            const r0 = yIndex.get(r.y);
            const r1 = yIndex.get(r.y + r.height);
            for (let row = r0; row < r1; row++)
            {
                for (let col = c0; col < c1; col++)
                {
                    filled[row][col] = true;
                }
            }
        }
        return { xs, ys, filled }
    }
    function collectEdges(grid: var): list<var>
    {
        if (!grid) return [];
        const filled = grid.filled;
        const edges = [];

        const isFilled = (c, r) => r >= 0 && r < filled.length && c >= 0 && c < filled[0].length && filled[r][c];
        const add = (c1, r1, c2, r2) => edges.push({ from: [c1, r1], to: [c2, r2] });

        for (let r = 0; r < filled.length; r++)
        {
            for (let c = 0; c < filled[0].length; c++)
            {
                if (!filled[r][c]) continue;
                if (!isFilled(c, r - 1)) add(c, r, c + 1, r);
                if (!isFilled(c + 1, r)) add(c + 1, r, c + 1, r + 1);
                if (!isFilled(c, r + 1)) add(c + 1, r + 1, c, r + 1);
                if (!isFilled(c - 1, r)) add(c, r + 1, c, r);
            }
        }
        return edges
    }
    function linkLoops(edges: list<var>): var
    {
        const key = p => p[0] + ", " + p[1]

        const outs = new Map();
        for (const e of edges)
        {
            const k = key(e.from);
            if (!outs.has(k)) outs.set(k, []);
            outs.get(k).push(e);
        }

        const dir = e => [e.to[0] - e.from[0], e.to[1] - e.from[1]];
        const cross = (a, b) => a[0] * b[1] - a[1] * b[0];

        const pickNext = cur => {
        const cands = outs.get(key(cur.to));
        if (!cands) return null;
        if (cands.length === 1) return cands[0];
        return cands.find(e => cross(dir(cur), dir(e)) > 0) || cands[0]; }

        const used = new Set();
        const loops = [];
        for (const start of edges)
        {
            if (used.has(start)) continue;
            const loop = [];
            let cur = start;
            while (cur && !used.has(cur)) {
            used.add(cur);
            loop.push(cur.from);
            cur = pickNext(cur); }
            if (loop.length >= 4) loops.push(loop);
        }
        return loops;
    }
    function simplify(loops: list<var>, grid: var): list<var>
    {
        const xs = grid.xs, ys = grid.ys;
        const result = [];
        for (const loop of loops)
        {
            const n = loop.length;
            const pts = [];
            for (let i = 0; i < n; i++)
            {
                const p = loop[(i + n - 1) % n], c = loop[i], q = loop[(i + 1) % n];
                const d1 = [c[0] - p[0], c[1] - p[1]];
                const d2 = [q[0] - c[0], q[1] - c[1]];
                const cr = d1[0] * d2[1] - d1[1] * d2[0];
                if (cr === 0) continue;
                pts.push({ x: xs[c[0]], y: ys[c[1]], convex: cr > 0, });
            }
            if (pts.length >= 4) result.push(pts);
        }
        return result;
    }
    function toSvg(corners: list<var>): string
    {
        return corners.map(pts => "M " + pts.map(p => p.x + " " + p.y).join(" L ") + " Z").join(" ");
    }
    function toSvgRounded(corners: list<var>, radius: real): string
    {
        const f = v => Math.round(v * 100) / 100;
        const parts = [];

        for (const pts of corners) {
            const n = pts.length;
            const segs = [];

            for (let i = 0; i < n; i++)
            {
                const p = pts[(i + n - 1) % n], c = pts[i], q = pts[(i + 1) % n];
                const lenIn = Math.abs(c.x - p.x) + Math.abs(c.y - p.y);
                const lenOut = Math.abs(q.x - c.x) + Math.abs(q.y - c.y);
                const r = Math.min(radius, lenIn / 2, lenOut / 2);

                const din = [Math.sign(c.x - p.x), Math.sign(c.y - p.y)];
                const dout = [Math.sign(q.x - c.x), Math.sign(q.y - c.y)];

                segs.push({
                a: [c.x - din[0] * r, c.y - din[1] * r],
                b: [c.x + dout[0] * r, c.y + dout[1] * r],
                r,
                sweep: c.convex ? 1 : 0, });
            }

            let d = "M " + f(segs[0].a[0]) + " " + f(segs[0].a[1]);
            for (let i = 0; i < n; i++)
            {
                const s = segs[i];
                if (i > 0) d += " L " + f(s.a[0]) + " " + f(s.a[1]);
                d += s.r > 0 ?
                " A " + f(s.r) + " " + f(s.r) + " 0 0 " + s.sweep + " " + f(s.b[0]) + " " + f(s.b[1]):
                " L " + f(s.b[0]) + " " + f(s.b[1]);
            }
            parts.push(d + " Z");
        }
        return parts.join(" ");
    }
}