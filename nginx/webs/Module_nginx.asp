<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta HTTP-EQUIV="Pragma" CONTENT="no-cache"/>
<meta HTTP-EQUIV="Expires" CONTENT="-1"/>
<link rel="shortcut icon" href="/res/icon-nginx.png"/>
<link rel="icon" href="/res/icon-nginx.png"/>
<title>软件中心 - Nginx</title>
<link rel="stylesheet" type="text/css" href="index_style.css" />
<link rel="stylesheet" type="text/css" href="form_style.css" />
<link rel="stylesheet" type="text/css" href="usp_style.css" />
<link rel="stylesheet" type="text/css" href="css/element.css" />
<link rel="stylesheet" type="text/css" href="/res/softcenter.css" />
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<script type="text/javascript" src="/res/softcenter.js"></script>
<script type="text/javascript" src="/help.js"></script>
<style type="text/css">
/* ==================== Theme Variables (Aligned with Module_lucky.asp) ==================== */
#app {
	--ls-radius: 8px;
	--ls-radius-sm: 5px;
	--ls-radius-pill: 999px;
	--ls-panel-bg: transparent;
	--ls-accent: #4cb5ff;
	--ls-accent-strong: #1b6f8a;
	--ls-accent-secondary: #4cb5ff;
	--ls-accent-soft: rgba(37, 128, 232, 0.18);
	--ls-accent-border: rgba(76, 181, 255, 0.45);
	--ls-link: #86d0ff;
	--ls-btn-bg: #1b6f8a;
	--ls-btn-border: #2992b3;
	--ls-btn-hover: #2383a1;
	--ls-btn-text: #ffffff;
	--ls-surface: rgba(0, 0, 0, 0.22);
	--ls-surface-alt: rgba(0, 0, 0, 0.28);
	--ls-border: rgba(255, 255, 255, 0.14);
	--ls-text: #f0f4f8;
	--ls-muted: #c5d3da;
	--ls-subtext: #b7c6cf;
	--ls-input-bg: rgba(15, 22, 26, 0.68);
	--ls-input-border: rgba(255, 255, 255, 0.2);
	--ls-input-text: #f8fafc;
	--ls-ok: #77e7a9;
	--ls-ok-soft: rgba(34, 197, 94, 0.16);
	--ls-warn: #ffd38a;
	--ls-warn-soft: rgba(240, 173, 78, 0.15);
	--ls-err: #ef4444;
	--ls-err-soft: rgba(239, 68, 68, 0.16);
	--ls-shadow: 0 2px 10px rgba(0, 0, 0, 0.18);
	--ls-tool-fill: #92d6ff;
	--ls-modal-bg: #263238;
	--ls-code-bg: #14191d;
	--ls-code-text: #d6e4ee;
	--ls-tool-ink: #0d2a3a;
	--ls-hero-bg: #20333f;
	--ls-halo: 77,189,255;
	--ls-switch-on: #1f8ab0;
	--ls-switch-track: #225c71;
	--ls-switch-edge: #63b4d4;
	--ls-switch-knob: #a8ddf6;
}

/* ROG Theme */
#app[skin="ROG"] {
	--ls-radius: 0px;
	--ls-radius-sm: 2px;
	--ls-radius-pill: 2px;
	--ls-panel-bg: rgba(18, 18, 22, 0.90);
	--ls-accent: #ff3535;
	--ls-accent-strong: #cf0a2c;
	--ls-accent-secondary: #00d68f;
	--ls-accent-soft: rgba(255, 53, 53, 0.12);
	--ls-accent-border: rgba(255, 53, 53, 0.48);
	--ls-link: #ff959f;
	--ls-btn-bg: #9e1b24;
	--ls-btn-border: #cf2a36;
	--ls-btn-hover: #b9202b;
	--ls-btn-text: #ffffff;
	--ls-switch-on: #cf0a2c;
	--ls-surface: rgba(255, 255, 255, 0.06);
	--ls-surface-alt: rgba(0, 0, 0, 0.36);
	--ls-border: rgba(255, 255, 255, 0.12);
	--ls-text: #f2f2f2;
	--ls-muted: #c1c1c9;
	--ls-subtext: #a1a2ae;
	--ls-input-bg: rgba(12, 12, 15, 0.85);
	--ls-input-border: rgba(255, 255, 255, 0.18);
	--ls-input-text: #ffffff;
	--ls-ok: #52dfae;
	--ls-ok-soft: rgba(0, 214, 143, 0.15);
	--ls-shadow: 0 2px 12px rgba(0, 0, 0, 0.35);
	--ls-tool-fill: #bd2335;
	--ls-modal-bg: #18181c;
	--ls-code-bg: #111114;
	--ls-code-text: #ebebeb;
	--ls-tool-ink: #fff;
	--ls-hero-bg: #19181e;
	--ls-halo: 255,62,78;
	--ls-switch-track: #592530;
	--ls-switch-edge: #b5505d;
	--ls-switch-knob: #ffbfc3;
}

/* TS 天选 / TX Theme */
#app[skin="TS"],
#app[skin="TX"] {
	--ls-radius: 4px;
	--ls-radius-sm: 3px;
	--ls-radius-pill: 999px;
	--ls-panel-bg: rgba(11, 17, 20, 0.91);
	--ls-accent: #2ed9c3;
	--ls-accent-strong: #158f80;
	--ls-accent-secondary: #27eed5;
	--ls-accent-soft: rgba(46, 217, 195, 0.14);
	--ls-accent-border: rgba(46, 217, 195, 0.45);
	--ls-link: #62e4d5;
	--ls-btn-bg: #158f80;
	--ls-btn-border: #2ed9c3;
	--ls-btn-hover: #1ba897;
	--ls-btn-text: #ffffff;
	--ls-switch-on: #2ed9c3;
	--ls-surface: rgba(0, 0, 0, 0.32);
	--ls-surface-alt: rgba(0, 0, 0, 0.44);
	--ls-border: rgba(46, 217, 195, 0.24);
	--ls-text: #eef6f7;
	--ls-muted: #b0c7ca;
	--ls-subtext: #9aafaf;
	--ls-input-bg: rgba(10, 14, 18, 0.82);
	--ls-input-border: rgba(46, 217, 195, 0.30);
	--ls-input-text: #f5fbfb;
	--ls-ok: #56e4b4;
	--ls-ok-soft: rgba(46, 217, 195, 0.16);
	--ls-shadow: 0 2px 12px rgba(0, 0, 0, 0.30);
	--ls-tool-fill: #5fe3ce;
	--ls-modal-bg: #131a20;
	--ls-code-bg: #0c1115;
	--ls-code-text: #e0f5f2;
	--ls-tool-ink: #092e2a;
	--ls-hero-bg: #0f2022;
	--ls-halo: 48,219,198;
	--ls-switch-track: #134e4a;
	--ls-switch-edge: #3c9488;
	--ls-switch-knob: #8feade;
}

/* TUF Theme */
#app[skin="TUF"] {
	--ls-radius: 0px;
	--ls-radius-sm: 2px;
	--ls-radius-pill: 2px;
	--ls-panel-bg: rgba(22, 22, 24, 0.92);
	--ls-accent: #ff9e1b;
	--ls-accent-strong: #d0982c;
	--ls-accent-secondary: #00d5ff;
	--ls-accent-soft: rgba(255, 158, 27, 0.14);
	--ls-accent-border: rgba(255, 158, 27, 0.50);
	--ls-link: #ffbf64;
	--ls-btn-bg: #a87616;
	--ls-btn-border: #ff9e1b;
	--ls-btn-hover: #be861b;
	--ls-btn-text: #ffffff;
	--ls-switch-on: #ff9e1b;
	--ls-surface: rgba(84, 86, 90, 0.22);
	--ls-surface-alt: rgba(28, 28, 29, 0.86);
	--ls-border: rgba(255, 255, 255, 0.12);
	--ls-text: #ebebeb;
	--ls-muted: #c6c6cb;
	--ls-subtext: #aaa9ad;
	--ls-input-bg: rgba(18, 18, 20, 0.90);
	--ls-input-border: rgba(255, 255, 255, 0.18);
	--ls-input-text: #ffffff;
	--ls-ok: #6edfc2;
	--ls-ok-soft: rgba(0, 213, 255, 0.14);
	--ls-shadow: 0 2px 12px rgba(0, 0, 0, 0.36);
	--ls-tool-fill: #ffc265;
	--ls-modal-bg: #1c1c1d;
	--ls-code-bg: #141416;
	--ls-code-text: #ebebeb;
	--ls-tool-ink: #271c0c;
	--ls-hero-bg: #1a1918;
	--ls-halo: 255,165,58;
	--ls-switch-track: #594121;
	--ls-switch-edge: #a88147;
	--ls-switch-knob: #ffd08a;
}

/* UI4 Light Theme */
#app.ls-ui-light {
	--ls-panel-bg: transparent;
	--ls-accent: #006ce1;
	--ls-accent-strong: #0058b8;
	--ls-accent-secondary: #006ce1;
	--ls-accent-soft: rgba(0, 108, 225, 0.10);
	--ls-accent-border: rgba(0, 108, 225, 0.36);
	--ls-link: #0757a6;
	--ls-btn-bg: #006ce1;
	--ls-btn-border: #0058b8;
	--ls-btn-hover: #0058b8;
	--ls-btn-text: #ffffff;
	--ls-switch-on: #006ce1;
	--ls-surface: rgba(255, 255, 255, 0.96);
	--ls-surface-alt: #f5f7fa;
	--ls-border: #dcdcdc;
	--ls-text: #1e293b;
	--ls-muted: #526273;
	--ls-subtext: #526273;
	--ls-input-bg: #ffffff;
	--ls-input-border: #cbd5e1;
	--ls-input-text: #0f172a;
	--ls-ok: #137344;
	--ls-ok-soft: rgba(22, 163, 74, 0.12);
	--ls-shadow: 0 2px 10px rgba(15, 23, 42, 0.06);
	--ls-tool-fill: #0062ca;
	--ls-modal-bg: #ffffff;
	--ls-code-bg: #f8fafc;
	--ls-code-text: #0f172a;
	--ls-tool-ink: #fff;
	--ls-hero-bg: #fbfdff;
	--ls-halo: 0,108,225;
	--ls-switch-track: #246aa6;
	--ls-switch-edge: #1261a5;
	--ls-switch-knob: #fff;
}

/* Outer FormTitle & page background per skin */
#app[skin="ROG"] { background-color: #0b070e; }
#app[skin="TUF"] { background-color: #0e0e10; }
#app[skin="TS"], #app[skin="TX"] { background-color: #060c10; }

#app[skin="ROG"] #FormTitle > tbody > tr > td,
#app[skin="ROG"] #FormTitle > tr > td {
	background: var(--ls-panel-bg) !important;
	border: 1px solid rgba(255, 255, 255, 0.08);
}
#app[skin="TUF"] #FormTitle > tbody > tr > td,
#app[skin="TUF"] #FormTitle > tr > td {
	background: var(--ls-panel-bg) !important;
	border: 1px solid rgba(255, 158, 27, 0.22);
}
#app[skin="TS"] #FormTitle > tbody > tr > td,
#app[skin="TS"] #FormTitle > tr > td,
#app[skin="TX"] #FormTitle > tbody > tr > td,
#app[skin="TX"] #FormTitle > tr > td {
	background: var(--ls-panel-bg) !important;
	border: 1px solid rgba(46, 217, 195, 0.24);
}

/* ==================== Scoped Base ==================== */
.ls-wrap,
.ls-wrap * {
	box-sizing: border-box;
}
.ls-wrap {
	padding: 14px 16px 18px;
	color: var(--ls-text);
	font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC", "Microsoft YaHei", sans-serif;
	font-size: 13px;
	line-height: 1.5;
	text-align: left;
}
.ls-wrap b, .ls-wrap strong {
	color: var(--ls-text);
	font-weight: 600;
}
.ls-wrap a {
	color: var(--ls-link);
	text-decoration: none;
}
.ls-wrap a:hover {
	text-decoration: underline;
}
.ls-wrap a.ls-btn:hover {
	text-decoration: none;
}
.ls-wrap code {
	color: var(--ls-accent);
	font: 12px Consolas, monospace;
}
.ls-wrap em {
	font-style: normal;
	color: var(--ls-accent);
}

.ls-hidden { display: none !important; }

/* ==================== Header ==================== */
.ls-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	padding-bottom: 12px;
}
.ls-title-group {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	gap: 7px;
}
.ls-title {
	font-size: 19px;
	font-weight: 700;
	letter-spacing: 0.2px;
	line-height: 1.2;
	color: var(--ls-text);
}
.ls-meta-row {
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	gap: 0;
}
.ls-meta-row .ls-badge {
	background: transparent !important;
	color: var(--ls-subtext) !important;
	border: none;
	border-radius: 0;
	padding: 0;
	font-size: 11.5px;
	font-weight: 500;
	line-height: 14px;
}
.ls-meta-row .ls-badge + .ls-badge {
	margin-left: 9px;
	padding-left: 9px;
	border-left: 1px solid var(--ls-border);
}
.ls-badge {
	display: inline-flex;
	align-items: center;
	padding: 2px 8px;
	border-radius: var(--ls-radius-pill);
	font-size: 11px;
	font-weight: 600;
	border: 1px solid var(--ls-accent-border);
	background: var(--ls-accent-soft) !important;
	color: var(--ls-accent) !important;
	white-space: nowrap;
}
.ls-badge-neutral {
	border-color: var(--ls-border);
	background: var(--ls-surface-alt) !important;
	color: var(--ls-muted) !important;
}
.ls-badge-link {
	color: var(--ls-link) !important;
	text-decoration: none;
}
.ls-meta-row .ls-badge-link {
	color: var(--ls-link) !important;
}
.ls-badge-link:hover { text-decoration: underline; }

/* ==================== Cards ==================== */
.ls-card {
	background: var(--ls-surface);
	border: 1px solid var(--ls-border);
	border-radius: var(--ls-radius);
	padding: 14px 16px;
	margin-bottom: 12px;
	box-shadow: var(--ls-shadow);
}

/* ROG corner brackets */
#app[skin="ROG"] .ls-card {
	background:
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left top no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left top no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right top no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right top no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left bottom no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) left bottom no-repeat,
		linear-gradient(to left, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right bottom no-repeat,
		linear-gradient(to bottom, rgba(255,255,255,0.75), rgba(255,255,255,0.75)) right bottom no-repeat,
		var(--ls-surface);
	background-size: 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 100% 100%;
	border-color: rgba(255, 255, 255, 0.08);
}
#app[skin="ROG"] .ls-card-hero {
	background:
		linear-gradient(to left, #ff3535, #ff3535) left top no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) left top no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) right top no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) right top no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) left bottom no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) left bottom no-repeat,
		linear-gradient(to left, #ff3535, #ff3535) right bottom no-repeat,
		linear-gradient(to bottom, #ff3535, #ff3535) right bottom no-repeat,
		var(--ls-surface);
	background-size: 1px 7px, 7px 1px, 1px 7px, 7px 1px, 1px 7px, 7px 1px, 1px 7px, 7px 1px, 100% 100%;
	border-color: rgba(255, 53, 53, 0.24);
}
#app[skin="TUF"] .ls-card {
	background:
		linear-gradient(to left, #ff9e1b, #ff9e1b) left top no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) left top no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) right top no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) right top no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) left bottom no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) left bottom no-repeat,
		linear-gradient(to left, #ff9e1b, #ff9e1b) right bottom no-repeat,
		linear-gradient(to bottom, #ff9e1b, #ff9e1b) right bottom no-repeat,
		var(--ls-surface);
	background-size: 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 1px 6px, 6px 1px, 100% 100%;
	border-color: rgba(255, 255, 255, 0.10);
}
#app[skin="TUF"] .ls-card-hero { border-color: rgba(255, 158, 27, 0.36); }
#app[skin="TS"] .ls-card-hero,
#app[skin="TX"] .ls-card-hero {
	border-color: rgba(46, 217, 195, 0.42);
	box-shadow: inset 0 2px 0 0 #2ed9c3, var(--ls-shadow);
}

.ls-tab-head {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 6px 14px;
	border-bottom: 1px solid var(--ls-border);
	margin: -4px 0 11px;
}
.ls-tabs {
	display: flex;
	align-items: center;
	gap: 16px;
	max-width: 100%;
	flex-wrap: wrap;
}
.ls-tab {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 7px;
	padding: 6px 5px 11px;
	margin: 0 0 -1px;
	border: 0;
	border-bottom: 2px solid transparent;
	background: transparent;
	color: var(--ls-subtext) !important;
	font-family: inherit;
	font-size: 14px;
	font-weight: 600;
	line-height: 20px;
	white-space: nowrap;
	cursor: pointer;
	transition: color .15s ease, border-color .15s ease;
}
.ls-tab .ls-icon { width: 16px; height: 16px; }
.ls-tab:hover { color: var(--ls-text) !important; border-bottom-color: var(--ls-accent-border); }
.ls-tab[aria-selected="true"] {
	color: var(--ls-text) !important;
	border-bottom-color: var(--ls-accent);
	font-weight: 700;
}
.ls-tab[aria-selected="true"] .ls-icon { color: var(--ls-link); }

/* ==================== Status Hero ==================== */
.ls-card-hero {
	position: relative;
	isolation: isolate;
	padding: 17px 18px 14px;
}
.ls-card-hero:before {
	content: "";
	position: absolute;
	inset: 1px;
	z-index: -1;
	border-radius: inherit;
	pointer-events: none;
	background: radial-gradient(ellipse at 29% -14%, rgba(var(--ls-halo), .14), transparent 65%),
		linear-gradient(115deg, rgba(var(--ls-halo), .035), transparent 70%), var(--ls-hero-bg);
}
.ls-mesh {
	display: none;
	position: absolute;
	z-index: -1;
	top: 1px;
	left: 45%;
	width: 33%;
	height: 91px;
	pointer-events: none;
	color: var(--ls-accent);
	opacity: .8;
}
.ls-mesh-signal { opacity: 0; }
.ls-mesh-glow { opacity: .15; }
.ls-mesh-node { opacity: .55; }

@media (min-width: 760px) {
	.ls-card-hero.is-running .ls-mesh { display: block; }
}
@media (min-width: 760px) and (prefers-reduced-motion: no-preference) {
	.ls-mesh-glow {
		transform-origin: 125px 48px;
		animation: ls-hub-pulse 3.6s ease-in-out infinite;
	}
	.ls-mesh-orbit {
		transform-origin: 125px 48px;
		animation: ls-orbit-spin 26s linear infinite;
	}
	.ls-mesh-node { animation: ls-node-twinkle 3.4s ease-in-out infinite; }
	.ls-mesh-signal { animation: ls-flow-mid 5s linear infinite; }
	.ls-mesh-signal.f-a { animation-name: ls-flow-diag-a; animation-delay: -1.7s; }
	.ls-mesh-signal.f-b { animation-name: ls-flow-diag-b; animation-delay: -3.3s; }
}
@keyframes ls-hub-pulse {
	0%, 100% { opacity: .10; transform: scale(.85); }
	50% { opacity: .30; transform: scale(1.35); }
}
@keyframes ls-orbit-spin {
	to { transform: rotate(360deg); }
}
@keyframes ls-node-twinkle {
	0%, 100% { opacity: .35; }
	50% { opacity: .95; }
}
@keyframes ls-flow-mid {
	0% { opacity: 0; transform: translate(12px,46px); }
	10% { opacity: .9; }
	50% { opacity: 1; transform: translate(125px,48px); }
	90% { opacity: .9; }
	100% { opacity: 0; transform: translate(238px,50px); }
}
@keyframes ls-flow-diag-a {
	0% { opacity: 0; transform: translate(45px,18px); }
	10% { opacity: .9; }
	50% { opacity: 1; transform: translate(125px,48px); }
	90% { opacity: .9; }
	100% { opacity: 0; transform: translate(210px,76px); }
}
@keyframes ls-flow-diag-b {
	0% { opacity: 0; transform: translate(205px,22px); }
	10% { opacity: .9; }
	50% { opacity: 1; transform: translate(125px,48px); }
	90% { opacity: .9; }
	100% { opacity: 0; transform: translate(40px,74px); }
}

.ls-icon {
	width: 14px;
	height: 14px;
	flex: none;
	vertical-align: middle;
	pointer-events: none;
}
.ls-status-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	flex-wrap: wrap;
}
.ls-status-main {
	display: flex;
	align-items: center;
	gap: 16px;
	min-width: 0;
	flex-wrap: wrap;
}
.ls-status-pill {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	line-height: 1.4;
	padding: 3px 9px;
	border-radius: 999px;
	background: var(--ls-surface-alt);
	border: 1px solid var(--ls-border);
	font-size: 12px;
	font-weight: 600;
	color: var(--ls-muted);
	white-space: nowrap;
}
.ls-status-pill.is-running {
	background: var(--ls-ok-soft);
	border-color: rgba(34, 197, 94, 0.24);
	color: var(--ls-ok);
}
.ls-status-pill.is-warn {
	background: var(--ls-warn-soft);
	border-color: rgba(245, 158, 11, 0.28);
	color: var(--ls-warn);
}
.ls-status-pill.is-error {
	background: var(--ls-err-soft);
	border-color: rgba(239, 68, 68, 0.28);
	color: var(--ls-err);
}
.ls-status-pill.is-pending {
	color: var(--ls-link);
}
.ls-dot {
	width: 7px;
	height: 7px;
	border-radius: 50%;
	background: #64748b !important;
	flex-shrink: 0;
	transition: all 0.25s ease;
}
.ls-dot.running { background: var(--ls-ok) !important; }
.ls-dot.warn { background: var(--ls-warn) !important; }
.ls-dot.error { background: var(--ls-err) !important; }

/* ==================== Master Switch ==================== */
.ls-master-switch {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	padding: 5px 0 5px 8px;
	cursor: pointer;
	user-select: none;
}
.ls-master-switch-label {
	font-size: 13px;
	font-weight: 600;
	color: var(--ls-text);
}

/* Modern Pill Switch */
.ls-switch {
	position: relative;
	display: inline-block;
	width: 42px;
	height: 22px;
	flex-shrink: 0;
}
.ls-switch input {
	opacity: 0;
	width: 0;
	height: 0;
	position: absolute;
}
.ls-slider {
	position: absolute;
	cursor: pointer;
	top: 0; left: 0; right: 0; bottom: 0;
	background: rgba(148, 163, 184, 0.38) !important;
	border: 1px solid rgba(148, 163, 184, 0.45);
	border-radius: 999px;
	transition: 0.2s ease;
}
.ls-slider:before {
	position: absolute;
	content: "";
	height: 16px; width: 16px;
	left: 2px; bottom: 2px;
	background: #ffffff;
	border-radius: 50%;
	transition: 0.2s ease;
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.35);
}
.ls-switch input:checked + .ls-slider {
	background: var(--ls-switch-on) !important;
	border-color: var(--ls-accent);
}
.ls-switch input:checked + .ls-slider:before {
	transform: translateX(20px);
}
.ls-wrap button:focus-visible,
.ls-wrap a:focus-visible,
.ls-switch input:focus-visible + .ls-slider {
	outline: 2px solid var(--ls-link);
	outline-offset: 3px;
}
.ls-switch-sm { width: 36px; height: 20px; }
.ls-switch-sm .ls-slider:before { width: 14px; height: 14px; left: 2px; bottom: 2px; }
.ls-switch-sm input:checked + .ls-slider:before { transform: translateX(16px); }

/* ==================== Buttons ==================== */
.ls-quick-actions {
	display: flex;
	align-items: center;
	gap: 10px;
	flex-wrap: wrap;
}
.ls-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 5px;
	padding: 6px 12px;
	border-radius: var(--ls-radius-sm);
	border: 1px solid var(--ls-border);
	background: rgba(255, 255, 255, 0.07);
	color: var(--ls-text) !important;
	font-size: 12px;
	font-weight: 500;
	cursor: pointer;
	text-decoration: none;
	transition: all 0.18s ease;
	line-height: 1.3;
	white-space: nowrap;
}
#app.ls-ui-light .ls-btn { background: rgba(15, 23, 42, 0.05); }
.ls-btn:hover {
	border-color: var(--ls-accent-border);
	background: var(--ls-accent-soft);
	color: var(--ls-link) !important;
	text-decoration: none;
}
.ls-btn:disabled {
	opacity: 0.48;
	cursor: not-allowed;
	transform: none !important;
}
.ls-btn-primary {
	border: 1px solid var(--ls-btn-border);
	background: var(--ls-btn-bg);
	color: var(--ls-btn-text) !important;
	font-weight: 600;
	padding: 6px 14px;
	font-size: 12.5px;
}
.ls-btn-primary:hover {
	border-color: var(--ls-accent);
	background: var(--ls-btn-hover);
	color: var(--ls-btn-text) !important;
}
.ls-btn-back {
	height: 32px;
	padding: 3px 8px;
	gap: 7px;
	background: transparent;
	color: var(--ls-muted) !important;
}
.ls-back-icon {
	width: 16px;
	height: 16px;
	color: var(--ls-link);
	flex-shrink: 0;
	transition: transform 0.18s ease;
}
.ls-btn-back:hover .ls-back-icon {
	transform: translateX(-2px);
}
.ls-btn-sm { padding: 4px 10px; font-size: 12px; min-height: 29px; }
.ls-quick-actions .ls-btn-tool {
	gap: 8px;
	min-height: 36px;
	padding: 7px 15px;
	font-size: 13px;
	font-weight: 600;
	line-height: 18px;
	border-color: rgba(var(--ls-halo), .56);
	background: rgba(var(--ls-halo), .10);
}
.ls-btn-tool .ls-icon {
	width: 17px;
	height: 17px;
	color: var(--ls-link);
}
#dgnav {
	background: var(--ls-tool-fill);
	border-color: var(--ls-tool-fill);
	color: var(--ls-tool-ink) !important;
}
#dgnav .ls-icon { color: inherit; }
#dgnav:hover {
	background: var(--ls-tool-fill);
	border-color: var(--ls-accent);
	color: var(--ls-tool-ink) !important;
	filter: brightness(1.12);
}
#dgnav:active { transform: translateY(1px); }
.ls-btn-quiet {
	border-color: transparent;
	background: transparent;
	min-height: 30px;
	padding: 4px 6px;
	color: var(--ls-muted) !important;
}
.ls-btn-quiet:enabled:hover {
	background: var(--ls-accent-soft);
	border-color: var(--ls-border);
	color: var(--ls-text) !important;
}

/* ==================== Settings ==================== */
.ls-setting-list { display: flex; flex-direction: column; }
.ls-setting-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	min-height: 50px;
	gap: 12px;
	border-bottom: 1px solid rgba(255, 255, 255, 0.10);
}
#app.ls-ui-light .ls-setting-row { border-bottom-color: var(--ls-border); }
.ls-setting-row:first-child { margin-top: -5px; }
.ls-setting-row:last-child { border-bottom: none; margin-bottom: -6px; }
.ls-setting-info { min-width: 0; }
.ls-setting-title {
	font-size: 14px;
	font-weight: 600;
	color: var(--ls-text);
}
.ls-setting-desc {
	font-size: 12px;
	color: var(--ls-subtext);
	margin-top: 2px;
}
.ls-setting-ctrl {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 14px;
	flex-shrink: 0;
}
.ls-config-actions {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 8px;
	flex-wrap: wrap;
}
.ls-input {
	height: 30px;
	padding: 4px 10px;
	border-radius: var(--ls-radius-sm);
	border: 1px solid var(--ls-input-border);
	background: var(--ls-input-bg);
	color: var(--ls-input-text);
	font-family: inherit;
	font-size: 12.5px;
	outline: none;
	transition: border-color .15s ease;
}
.ls-input:focus { border-color: var(--ls-accent); }
#nginx_custom_cmd { width: 320px; max-width: 52vw; }

/* Reset checkbox block */
.ls-reset-list {
	display: flex;
	flex-direction: column;
	gap: 10px;
	margin: 8px 0 12px;
}
.ls-reset-item {
	display: flex;
	align-items: center;
	gap: 10px;
	font-size: 13px;
	color: var(--ls-muted);
}
.ls-reset-item input[type="checkbox"] {
	accent-color: var(--ls-accent);
	width: 14px;
	height: 14px;
	cursor: pointer;
}

/* Help callout */
.ls-help-callout {
	margin-top: 10px;
	padding: 10px 14px;
	border-radius: var(--ls-radius-sm);
	background: var(--ls-accent-soft);
	border: 1px solid var(--ls-accent-border);
	font-size: 12px;
	line-height: 1.7;
	color: var(--ls-muted);
}
.ls-help-callout strong { color: var(--ls-text); }
.ls-help-callout li { margin-left: -20px; list-style: disc; }
.ls-help-callout em { color: var(--ls-accent); font-style: normal; }

/* Guard / disabled wrapper */
.ls-wrap .ks_btn { display: none; }
.ls-wrap .FormTable { display: none; }

/* ==================== Modal (复刻 Lucky 日志弹窗) ==================== */
.ls-modal-mask {
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	z-index: 9999;
	background: rgba(5, 10, 14, 0.72);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 16px;
}
.ls-modal {
	width: 720px;
	max-width: 96vw;
	max-height: 88vh;
	display: flex;
	flex-direction: column;
	background: var(--ls-modal-bg);
	border: 1px solid var(--ls-accent-border);
	border-radius: var(--ls-radius);
	box-shadow: 0 18px 48px rgba(0, 0, 0, 0.55);
	color: var(--ls-text);
	overflow: hidden;
}
#app[skin="ROG"] .ls-modal { border-image: linear-gradient(88.88deg, #0a5edb 20%, #db0a2c 86%) 1; }
#app[skin="TUF"] .ls-modal { border-color: #ff9e1b; }
#app[skin="TS"] .ls-modal, #app[skin="TX"] .ls-modal { border-color: #2ed9c3; }

.ls-modal-head {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 10px;
	padding: 12px 16px;
	border-bottom: 1px solid var(--ls-border);
	background: var(--ls-surface-alt);
}
.ls-modal-title {
	font-size: 14px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 8px;
}
.ls-modal-close {
	width: 28px;
	height: 28px;
	border-radius: 6px;
	border: 1px solid var(--ls-border);
	background: transparent;
	color: var(--ls-muted);
	font-size: 16px;
	line-height: 1;
	cursor: pointer;
}
.ls-modal-close:hover {
	color: var(--ls-text);
	border-color: var(--ls-accent-border);
}
.ls-modal-body {
	padding: 14px 16px;
	display: flex;
	flex-direction: column;
	gap: 8px;
	flex: 1;
	min-height: 0;
}
.ls-modal-note {
	font-size: 12px;
	color: var(--ls-muted);
}
.ls-modal-textarea {
	width: 100%;
	height: 360px;
	max-height: 58vh;
	padding: 10px 12px;
	border-radius: var(--ls-radius-sm);
	border: 1px solid var(--ls-input-border);
	background: var(--ls-code-bg);
	color: var(--ls-code-text);
	font-family: "JetBrains Mono", Consolas, "Lucida Console", monospace;
	font-size: 11.5px;
	line-height: 1.5;
	resize: none;
	outline: none;
	white-space: pre-wrap;
	word-break: break-word;
	overflow: auto;
}
.ls-modal-foot {
	display: flex;
	align-items: center;
	justify-content: flex-end;
	gap: 8px;
	padding: 10px 16px;
	border-top: 1px solid var(--ls-border);
	background: var(--ls-surface-alt);
	flex-wrap: wrap;
}

.FormTitle em { color: var(--ls-accent); font-style: normal; }
.FormTable th { width: 30%; }

/* Responsive */
@media (max-width: 780px) {
	.ls-card { padding: 12px; }
	.ls-header { flex-direction: column; align-items: flex-start; }
	.ls-setting-row { flex-direction: column; align-items: flex-start; min-height: auto; padding: 8px 0; }
	.ls-setting-ctrl { justify-content: flex-start; }
	.ls-config-actions { justify-content: flex-start; }
	#nginx_custom_cmd { width: 100%; max-width: 100%; }
}
</style>
<script type="text/javascript">
var dbus = {};
var refresh_flag;
var count_down;
var current_conf_target = "nginx";
var params_check = ['nginx_php_enable', 'nginx_watchdog', 'nginx_firewall'];
var params_input = ['nginx_custom_cmd'];

String.prototype.myReplace = function(f, e){
	var reg = new RegExp(f, "g");
	return this.replace(reg, e);
}

function init() {
	show_menu(menu_hook);
	register_event();
	get_dbus_data();
	check_status();
	setTimeout(applyThemeContrast, 60);
}

// 浅色皮肤检测：根据页面背景亮度自动切换 ls-ui-light 变量组
function parseRgb(str) {
	if (!str) return null;
	var m = str.match(/rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)(?:\s*,\s*([\d.]+))?\s*\)/i);
	if (!m) return null;
	var a = (typeof m[4] === "undefined") ? 1 : parseFloat(m[4]);
	if (a === 0) return null;
	return [parseInt(m[1], 10), parseInt(m[2], 10), parseInt(m[3], 10)];
}

function applyThemeContrast() {
	try {
		var app = document.getElementById("app");
		if (!app) return;
		if (window.parent && window.parent.webWrapper) {
			app.classList.add("ls-ui-light");
			return;
		}
		var target = document.querySelector("#FormTitle td") || document.body;
		var bg = window.getComputedStyle(target).backgroundColor;
		var rgb = parseRgb(bg) || parseRgb(window.getComputedStyle(document.body).backgroundColor);
		if (rgb) {
			var lum = 0.299 * rgb[0] + 0.587 * rgb[1] + 0.114 * rgb[2];
			if (lum > 155) {
				app.classList.add("ls-ui-light");
			} else {
				app.classList.remove("ls-ui-light");
			}
		}
	} catch (e) {}
}

function get_dbus_data(){
	$.ajax({
		type: "GET",
		url: "/_api/nginx_",
		dataType: "json",
		async: false,
		success: function(data) {
			dbus = (data.result && data.result[0]) ? data.result[0] : {};
			conf2obj();
			render_ports();
			show_hide_element();
		}
	});
}

function conf2obj(){
	for (var i = 0; i < params_check.length; i++) {
		if (params_check[i] == "nginx_php_enable") {
			E(params_check[i]).checked = (dbus[params_check[i]] === undefined) ? true : (dbus[params_check[i]] == "1");
		} else if (dbus[params_check[i]] !== undefined) {
			E(params_check[i]).checked = dbus[params_check[i]] == "1";
		}
	}
	E("nginx_custom_cmd").value = dbus["nginx_custom_cmd"] || "";
	E("nginx_master_enable").checked = (dbus["nginx_enable"] == "1");
	if (dbus["nginx_version"]) {
		E("nginx_version").innerHTML = "&nbsp;v" + dbus["nginx_version"];
	}
	var core = dbus["nginx_core"] || "";
	if (!core && (dbus["nginx_htpcore"] || dbus["nginx_phpcore"])) {
		core = (dbus["nginx_htpcore"] || "") + "<br>" + (dbus["nginx_phpcore"] || "");
	}
	E("nginx_core").innerHTML = core || "*";
}

function render_ports(){
	var el = E("nginx_port");
	if (!el) return;
	var raw = dbus["nginx_port"] || "";
	var ports = raw.split(",").filter(function(p){ return p.trim() !== ""; });
	var lan_ip = '<% nvram_get("lan_ipaddr"); %>';
	var phpOn = E("nginx_php_enable") ? E("nginx_php_enable").checked : true;
	var suffix = phpOn ? "php/index.php" : "";
	var dg = E("dgnav");
	if (!ports.length) {
		el.innerHTML = "无";
		if (dg) dg.href = "#";
		return;
	}
	var html = [];
	for (var i = 0; i < ports.length; i++) {
		var p = ports[i].trim();
		html.push('<a href="http://' + lan_ip + ':' + p + '/' + suffix + '" target="_blank" title="IPv4访问测试"><em>' + p + '</em></a>');
	}
	el.innerHTML = html.join("&nbsp;&nbsp;");
	if (dg) dg.href = "http://" + lan_ip + ":" + ports[0].trim() + "/" + suffix;
}

function show_hide_element(){
	var enabled = E("nginx_master_enable").checked;
	if (enabled) {
		if (E("ls_hero")) E("ls_hero").classList.add("is-running");
		E("ly_binary").style.display = "";
		E("ly_port").style.display = "";
		E("ly_pannel").style.display = "";
		if (E("ly_apply_2")) E("ly_apply_2").style.display = "";
	} else {
		if (E("ls_hero")) E("ls_hero").classList.remove("is-running");
		E("ly_binary").style.display = "none";
		E("ly_port").style.display = "none";
		E("ly_pannel").style.display = "none";
		if (E("ly_apply_2")) E("ly_apply_2").style.display = "none";
	}
}

function menu_hook(title, tab) {
	tabtitle[tabtitle.length - 1] = new Array("", "nginx");
	tablink[tablink.length - 1] = new Array("", "Module_nginx.asp");
}

function bindNginxTabs(){
	var tabs = document.querySelectorAll('#ls_settings_tabs [role="tab"]');
	if (!tabs.length) return;
	function selectTab(tab) {
		for (var i = 0; i < tabs.length; i++) {
			var item = tabs[i];
			var active = item === tab;
			item.setAttribute("aria-selected", String(active));
			item.tabIndex = active ? 0 : -1;
			var panelId = item.getAttribute("aria-controls");
			var panel = document.getElementById(panelId);
			if (panel) panel.classList.toggle("ls-hidden", !active);
		}
	}
	for (var i = 0; i < tabs.length; i++) {
		(function(t){ t.addEventListener("click", function(){ selectTab(t); }); })(tabs[i]);
	}
}

function register_event(){
	// 插件总开关
	$("#nginx_master_enable").on("change", function(){
		show_hide_element();
		save(0);
	});
	$("#nginx_php_enable").on("change", function(){
		render_ports();
	});
	bindNginxTabs();
	// 点击遮罩关闭日志弹窗
	$("#LoadingBar").on("click", function(e){
		if (e.target === this) count_down = -1;
	});
}

function check_status(){
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "nginx_config.sh", "params": ['status'], "fields": ""};
	$.ajax({
		type: "POST",
		url: "/_api/",
		async: true,
		data: JSON.stringify(postData),
		success: function (response) {
			var text = response.result || "";
			var pillText = E("ls_status_pill_text");
			if (pillText) pillText.innerHTML = text;
			var pill = E("ls_status_pill");
			var dot = E("ls_status_dot");
			if (pill) pill.classList.remove("is-running", "is-warn", "is-error", "is-pending");
			if (dot) dot.classList.remove("running", "warn", "error", "pending");
			if (/未运行|失败|已停止/.test(text)) {
				if (pill) pill.classList.add("is-error");
				if (dot) dot.classList.add("error");
			} else if (/未启用/.test(text)) {
				if (pill) pill.classList.add("is-warn");
				if (dot) dot.classList.add("warn");
			} else if (/运行正常|运行中/.test(text)) {
				if (pill) pill.classList.add("is-running");
				if (dot) dot.classList.add("running");
			} else {
				if (pill) pill.classList.add("is-pending");
				if (dot) dot.classList.add("pending");
			}
			setTimeout("check_status();", 10000);
		},
		error: function(){
			var pill = E("ls_status_pill");
			var dot = E("ls_status_dot");
			if (pill) pill.classList.remove("is-running", "is-warn", "is-error", "is-pending");
			if (dot) dot.classList.remove("running", "warn", "error", "pending");
			if (pill) pill.classList.add("is-error");
			if (dot) dot.classList.add("error");
			var pillText = E("ls_status_pill_text");
			if (pillText) pillText.innerHTML = "获取运行状态失败";
			setTimeout("check_status();", 5000);
		}
	});
}

function save(mode){
	var new_dbus = {};
	if (mode == 2) {
		new_dbus["nginx_enable"] = "2";
	} else {
		new_dbus["nginx_enable"] = E("nginx_master_enable").checked ? "1" : "0";
	}
	new_dbus["nginx_php_enable"] = E("nginx_php_enable").checked ? "1" : "0";
	new_dbus["nginx_watchdog"] = E("nginx_master_enable").checked && E("nginx_watchdog").checked ? "1" : "0";
	new_dbus["nginx_firewall"] = E("nginx_master_enable").checked && E("nginx_firewall").checked ? "1" : "0";
	new_dbus["nginx_custom_cmd"] = E("nginx_custom_cmd").value;
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "nginx_config.sh", "params": ["web_submit"], "fields": new_dbus};
	$.ajax({
		type: "POST",
		url: "/_api/",
		data: JSON.stringify(postData),
		dataType: "json",
		success: function(response) {
			if (response.result == id) {
				get_log(2);
			}
		}
	});
}

function get_log(flag){
	showALLoadingBar();
	$.ajax({
		url: '/_temp/nginx_log.txt',
		type: 'GET',
		cache: false,
		dataType: 'text',
		success: function(response) {
			var retArea = E("log_content");
			if (response.search("DD01N05S") != -1) {
				retArea.value = response.myReplace("DD01N05S", " ");
				retArea.scrollTop = retArea.scrollHeight;
				if (flag == 1) {
					count_down = -1;
					refresh_flag = 0;
				} else {
					count_down = 6;
					refresh_flag = 1;
				}
				count_down_close();
				return false;
			}
			setTimeout("get_log(" + flag + ");", 500);
			retArea.value = response.myReplace("DD01N05S", " ");
			retArea.scrollTop = retArea.scrollHeight;
		},
		error: function(xhr) {
			E("loading_block_title").innerHTML = "暂无日志信息 ...";
			E("log_content").value = "日志文件为空，请关闭本窗口！";
			return false;
		}
	});
}

function showALLoadingBar(){
	document.scrollingElement.scrollTop = 0;
	E("loading_block_title").innerHTML = "Nginx 日志信息";
	E("LoadingBar").classList.remove("ls-hidden");
}

function hideALLoadingBar(){
	E("LoadingBar").classList.add("ls-hidden");
	if (refresh_flag == "1") {
		refreshpage();
	}
}

function copyTextarea(id){
	var el = document.getElementById(id);
	if (!el) return;
	if (navigator.clipboard && navigator.clipboard.writeText) {
		navigator.clipboard.writeText(el.value);
	} else {
		el.select();
		document.execCommand("copy");
	}
}

function count_down_close() {
	if (count_down == "0") {
		hideALLoadingBar();
	}
	if (count_down < 0) {
		E("ok_button1").innerHTML = "关闭";
		return false;
	}
	E("ok_button1").innerHTML = "自动关闭（" + count_down + "）";
	--count_down;
	setTimeout("count_down_close();", 1000);
}

function reload_Soft_Center() {
	location.href = "/Module_Softcenter.asp";
}

// ==================== 配置在线编辑 ====================
function open_conf_editor(target){
	current_conf_target = target;
	E("config_modal_title").innerHTML = (target == "php") ? "编辑 PHP-FPM 配置" : "编辑 Nginx 配置";
	E("config_modal_path").innerHTML = (target == "php") ? "/opt/etc/php8-fpm.ini" : "/opt/etc/nginx/nginx.conf";
	E("config_editor").value = "正在读取配置...";
	E("ConfigModal").classList.remove("ls-hidden");
	load_conf_content(target);
}

function close_conf_editor(){
	E("ConfigModal").classList.add("ls-hidden");
}

function load_conf_content(target){
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "nginx_config.sh", "params": ["readconf"], "fields": {"nginx_conf_target": target}};
	$.ajax({
		type: "POST",
		url: "/_api/",
		cache: false,
		data: JSON.stringify(postData),
		dataType: "json",
		success: function(response) {
			$.ajax({
				url: "/_temp/nginx_view.txt?t=" + (new Date().getTime()),
				type: "GET",
				cache: false,
				dataType: "text",
				success: function(text) {
					E("config_editor").value = text;
				},
				error: function() {
					E("config_editor").value = "读取配置失败";
				}
			});
		},
		error: function() {
			E("config_editor").value = "读取配置失败";
		}
	});
}

function b64EncodeUnicode(str){
	return btoa(unescape(encodeURIComponent(str)));
}

function save_conf_content(){
	var content = E("config_editor").value;
	if (!content || !content.replace(/\s/g, "")) {
		alert("配置内容不能为空！");
		return false;
	}
	var target = current_conf_target;
	var fields = {"nginx_conf_target": target};
	var b64 = b64EncodeUnicode(content);
	var n = 5000;
	var count = 0;
	for (var i = 0; i < b64.length; i += n) {
		fields["nginx_edit_content_" + count] = b64.slice(i, i + n);
		count++;
	}
	fields["nginx_edit_count"] = String(count);
	close_conf_editor();
	var id = parseInt(Math.random() * 100000000);
	var postData = {"id": id, "method": "nginx_config.sh", "params": ["saveconf"], "fields": fields};
	$.ajax({
		type: "POST",
		url: "/_api/",
		cache: false,
		data: JSON.stringify(postData),
		dataType: "json",
		success: function(response) {
			if (response.result == id) {
				get_log(2);
			}
		}
	});
}

function trigger_file_input(id){
	var el = E(id);
	if (!el) return;
	el.value = "";
	el.click();
}

// ==================== 上传覆盖配置 / HTML ====================
function upload_conf_file(target, input){
	var file = input.files && input.files[0];
	if (!file) return;
	var path = (target == "php") ? "/opt/etc/php8-fpm.ini" : "/opt/etc/nginx/nginx.conf";
	if (!window.confirm("确定使用 " + file.name + " 覆盖 " + path + " 吗？")) {
		input.value = "";
		return;
	}
	var formData = new FormData();
	formData.append("nginx_upload_conf", file);
	$.ajax({
		url: "/_upload",
		type: "POST",
		cache: false,
		data: formData,
		processData: false,
		contentType: false,
		complete: function(res) {
			input.value = "";
			if (res.status == 200) {
				var id = parseInt(Math.random() * 100000000);
				var postData = {"id": id, "method": "nginx_config.sh", "params": ["uploadconf"], "fields": {"nginx_conf_target": target}};
				$.ajax({
					type: "POST",
					url: "/_api/",
					data: JSON.stringify(postData),
					dataType: "json",
					success: function(r) {
						if (r.result == id) get_log(2);
					}
				});
			} else {
				alert("上传失败，请重试！");
			}
		}
	});
}

function upload_www_archive(input){
	var file = input.files && input.files[0];
	if (!file) return;
	var name = file.name.toLowerCase();
	var ext = "";
	if (/\.tar\.gz$/.test(name) || /\.tgz$/.test(name)) {
		ext = ".tar.gz";
	} else if (/\.zip$/.test(name)) {
		ext = ".zip";
	} else if (/\.tar$/.test(name)) {
		ext = ".tar";
	} else {
		alert("仅支持 .tar.gz / .tgz / .zip / .tar 压缩包！");
		input.value = "";
		return;
	}
	if (!window.confirm("上传解压后将清空并覆盖 /opt/etc/www/ 原文件内容，确定继续吗？")) {
		input.value = "";
		return;
	}
	var formData = new FormData();
	formData.append("nginx_upload_www" + ext, file);
	$.ajax({
		url: "/_upload",
		type: "POST",
		cache: false,
		data: formData,
		processData: false,
		contentType: false,
		complete: function(res) {
			input.value = "";
			if (res.status == 200) {
				var id = parseInt(Math.random() * 100000000);
				var postData = {"id": id, "method": "nginx_config.sh", "params": ["uploadwww"], "fields": {}};
				$.ajax({
					type: "POST",
					url: "/_api/",
					data: JSON.stringify(postData),
					dataType: "json",
					success: function(r) {
						if (r.result == id) get_log(2);
					}
				});
			} else {
				alert("上传失败，请重试！");
			}
		}
	});
}
</script>
</head>
<body id="app" skin='<% nvram_get("sc_skin"); %>' onload="init();">
	<div id="TopBanner"></div>
	<div id="Loading" class="popup_bg"></div>

	<!-- Log Modal -->
	<div id="LoadingBar" class="ls-modal-mask ls-hidden">
		<div class="ls-modal">
			<div class="ls-modal-head">
				<div class="ls-modal-title">
					<span id="loading_block_title">Nginx 日志信息</span>
					<span class="ls-badge ls-badge-neutral">查看中</span>
				</div>
				<button type="button" class="ls-modal-close" onclick="hideALLoadingBar();" title="关闭">&times;</button>
			</div>
			<div class="ls-modal-body">
				<div class="ls-modal-note">请等待日志显示完毕，在此期间请不要刷新本页面。</div>
				<textarea id="log_content" class="ls-modal-textarea" readonly="readonly" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false"></textarea>
			</div>
			<div class="ls-modal-foot">
				<button type="button" class="ls-btn ls-btn-sm" onclick="get_log(1);">刷新日志</button>
				<button type="button" class="ls-btn ls-btn-sm" onclick="copyTextarea('log_content');">复制日志</button>
				<button type="button" id="ok_button1" class="ls-btn ls-btn-primary ls-btn-sm" onclick="hideALLoadingBar();">关闭</button>
			</div>
		</div>
	</div>

	<!-- Config Editor Modal -->
	<div id="ConfigModal" class="ls-modal-mask ls-hidden">
		<div class="ls-modal">
			<div class="ls-modal-head">
				<div class="ls-modal-title">
					<span id="config_modal_title">编辑配置</span>
					<span class="ls-badge ls-badge-neutral" id="config_modal_path"></span>
				</div>
				<button type="button" class="ls-modal-close" onclick="close_conf_editor();" title="关闭">&times;</button>
			</div>
			<div class="ls-modal-body">
				<div class="ls-modal-note">保存后若服务正在运行将自动重启以应用新配置，请确认配置内容语法正确。</div>
				<textarea id="config_editor" class="ls-modal-textarea" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false"></textarea>
			</div>
			<div class="ls-modal-foot">
				<button type="button" class="ls-btn ls-btn-sm" onclick="load_conf_content(current_conf_target);">重新加载</button>
				<button type="button" class="ls-btn ls-btn-primary ls-btn-sm" onclick="save_conf_content();">保存配置</button>
				<button type="button" class="ls-btn ls-btn-sm" onclick="close_conf_editor();">取消</button>
			</div>
		</div>
	</div>

	<table class="content" align="center" cellpadding="0" cellspacing="0">
		<tr>
			<td width="17">&nbsp;</td>
			<td valign="top" width="202">
				<div id="mainMenu"></div>
				<div id="subMenu"></div>
			</td>
			<td valign="top">
				<div id="tabMenu" class="submenuBlock"></div>
				<table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
					<tr>
						<td align="left" valign="top">
							<table width="760px" border="0" cellpadding="0" cellspacing="0" bordercolor="#6b8fa3" class="FormTitle" id="FormTitle">
								<tr>
									<td bgcolor="#4D595D" colspan="3" valign="top">
										<div class="ls-wrap">

										<!-- Header -->
										<div class="ls-header">
											<div class="ls-title-group">
												<span class="ls-title">Nginx Web 服务</span>
												<div class="ls-meta-row">
													<span class="ls-badge">插件版本<span id="nginx_version"></span></span>
													<a class="ls-badge ls-badge-link" href="https://github.com/vj23456/MerlinNginx/blob/main/Changelog.txt" target="_blank" rel="noopener noreferrer">更新日志 ↗</a>
												</div>
												<div class="ls-meta-row">
													<span class="ls-badge ls-badge-neutral">高性能 HTTP / 反向代理 / PHP 动态网页服务</span>
												</div>
											</div>
											<div style="flex-shrink:0;">
												<button type="button" class="ls-btn ls-btn-back" onclick="reload_Soft_Center();">
													<svg class="ls-back-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
														<polyline points="9 14 4 9 9 4"></polyline>
														<path d="M20 20v-7a4 4 0 0 0-4-4H4"></path>
													</svg>
													<span>返回软件中心</span>
												</button>
											</div>
										</div>

										<!-- Hero Card: Status + Master Switch + Quick Actions -->
										<div id="ls_hero" class="ls-card ls-card-hero">
											<svg class="ls-mesh" viewBox="0 0 250 96" fill="none" aria-hidden="true" focusable="false">
												<defs>
													<linearGradient id="ls_link_fade">
														<stop stop-color="currentColor" stop-opacity=".08"/>
														<stop offset=".5" stop-color="currentColor" stop-opacity=".55"/>
														<stop offset="1" stop-color="currentColor" stop-opacity=".08"/>
													</linearGradient>
												</defs>
												<ellipse class="ls-mesh-orbit" cx="125" cy="48" rx="104" ry="40" stroke="currentColor" stroke-opacity=".18" stroke-dasharray="2 5"/>
												<path stroke="url(#ls_link_fade)" stroke-width="1.1" d="M125 48 45 18M125 48 205 22M125 48 40 74M125 48 210 76M125 48 12 46M125 48 238 50"/>
												<g fill="currentColor">
													<circle class="ls-mesh-node" cx="45" cy="18" r="2.4"/>
													<circle class="ls-mesh-node" cx="205" cy="22" r="2.4" style="animation-delay:-.7s"/>
													<circle class="ls-mesh-node" cx="40" cy="74" r="2.2" style="animation-delay:-1.4s"/>
													<circle class="ls-mesh-node" cx="210" cy="76" r="2.2" style="animation-delay:-2.1s"/>
													<circle class="ls-mesh-node" cx="12" cy="46" r="2" style="animation-delay:-1s"/>
													<circle class="ls-mesh-node" cx="238" cy="50" r="2" style="animation-delay:-2.6s"/>
													<circle class="ls-mesh-glow" cx="125" cy="48" r="11"/>
													<circle cx="125" cy="48" r="7" fill="none" stroke="currentColor" stroke-width="1.3" opacity=".9"/>
													<circle cx="125" cy="48" r="2.8"/>
													<g class="ls-mesh-signal">
														<circle r="4.5" opacity=".22"/><circle r="2" fill="var(--ls-accent)"/>
													</g>
													<g class="ls-mesh-signal f-a">
														<circle r="4" opacity=".22"/><circle r="1.8" fill="var(--ls-accent)"/>
													</g>
													<g class="ls-mesh-signal f-b">
														<circle r="4" opacity=".22"/><circle r="1.8" fill="var(--ls-accent)"/>
													</g>
												</g>
											</svg>
											<div class="ls-status-top">
												<div class="ls-status-main" role="status" aria-live="polite">
													<span class="ls-status-pill" id="ls_status_pill">
														<span id="ls_status_dot" class="ls-dot"></span>
														<span id="ls_status_pill_text">检测中</span>
													</span>
												</div>
												<label class="ls-master-switch" for="nginx_master_enable">
													<span class="ls-master-switch-label">启用 Nginx</span>
													<span class="ls-switch">
														<input id="nginx_master_enable" type="checkbox" aria-label="启用 Nginx 插件总开关" />
														<span class="ls-slider"></span>
													</span>
												</label>
											</div>

											<div style="display:flex; flex-wrap:wrap; gap:18px; margin-top:10px; font-size:12px; color:var(--ls-muted);" id="ly_binary">
												<span><strong style="color:var(--ls-text);">内核版本：</strong><span id="nginx_core">检测中</span></span>
											</div>
											<div style="display:flex; flex-wrap:wrap; gap:18px; margin-top:6px; font-size:12px; color:var(--ls-muted);" id="ly_port">
												<span><strong style="color:var(--ls-text);">监听端口：</strong><span id="nginx_port">无</span></span>
											</div>

											<div class="ls-status-top" style="margin-top:12px; padding-top:10px; border-top:1px solid var(--ls-border);">
												<div class="ls-quick-actions">
													<span id="ly_pannel">
														<a type="button" id="dgnav" class="ls-btn ls-btn-sm ls-btn-tool" href="#" target="_blank">
															<svg class="ls-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3a15 15 0 0 1 0 18M12 3a15 15 0 0 0 0 18"/></svg>
															<span id="dgnav_text">访问测试页</span>
														</a>
													</span>
												</div>
												<div class="ls-quick-actions">
													<a class="ls-btn ls-btn-sm ls-btn-quiet" href="https://nginx.org/" target="_blank" rel="noopener noreferrer">Nginx 官网 ↗</a>
													<a class="ls-btn ls-btn-sm ls-btn-quiet" href="https://www.php.net/" target="_blank" rel="noopener noreferrer">PHP 官网 ↗</a>
													<button type="button" class="ls-btn ls-btn-sm ls-btn-quiet" onclick="get_log(1);">
														<svg class="ls-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9zM14 3v6h6M8 13h8m-8 4h5"/></svg>
														插件日志
													</button>
													<button type="button" id="ly_apply_2" class="ls-btn ls-btn-sm" onclick="save(2)" title="重启 Nginx 插件" style="display:none;">
														<svg class="ls-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4.5 9A8 8 0 1 1 4 15M4 3v6h6"/></svg>
														重启插件
													</button>
												</div>
											</div>
										</div>

										<!-- Settings / Config Tabs -->
										<div id="ls_tabs_card" class="ls-card">
											<div class="ls-tab-head">
												<div id="ls_settings_tabs" class="ls-tabs" role="tablist" aria-label="Nginx 功能">
													<button type="button" class="ls-tab" id="ls_setting_tab" role="tab" aria-controls="ls_setting_panel" aria-selected="true">
														<svg class="ls-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true">
															<path d="M3 6h3m5 0h10M3 18h10m5 0h3M3 12h8m5 0h5"/>
															<circle cx="8.5" cy="6" r="2.5"/><circle cx="13.5" cy="12" r="2.5"/><circle cx="15.5" cy="18" r="2.5"/>
														</svg>
														基础设置
													</button>
													<button type="button" class="ls-tab" id="ls_config_tab" role="tab" aria-controls="ls_config_panel" aria-selected="false" tabindex="-1">
														<svg class="ls-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" focusable="false" aria-hidden="true">
															<path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
															<path d="M12 11v5m-2.5-2.5h5"/>
														</svg>
														配置管理
													</button>
												</div>
											</div>

											<!-- Tab 1: Settings -->
											<div id="ls_setting_panel" class="ls-setting-list" role="tabpanel" aria-labelledby="ls_setting_tab">
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">启用 PHP 组件</div>
														<div class="ls-setting-desc">关闭后仅运行 Nginx 静态服务，不启动 PHP-FPM 进程</div>
													</div>
													<div class="ls-setting-ctrl">
														<label class="ls-switch ls-switch-sm" for="nginx_php_enable" title="开启或关闭 PHP 组件">
															<input id="nginx_php_enable" type="checkbox" aria-label="启用 PHP 组件" />
															<span class="ls-slider"></span>
														</label>
													</div>
												</div>
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">实时进程守护</div>
														<div class="ls-setting-desc">开启后定时检测进程，异常退出时自动重新拉起服务</div>
													</div>
													<div class="ls-setting-ctrl">
														<label class="ls-switch ls-switch-sm" for="nginx_watchdog" title="开启或关闭 Nginx 实时进程守护">
															<input id="nginx_watchdog" type="checkbox" aria-label="Nginx 实时进程守护" />
															<span class="ls-slider"></span>
														</label>
													</div>
												</div>
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">外部访问<em>（谨慎）</em></div>
														<div class="ls-setting-desc">允许外部网络访问服务监听端口，开启前请确认安全风险</div>
													</div>
													<div class="ls-setting-ctrl">
														<label class="ls-switch ls-switch-sm" for="nginx_firewall" title="允许外部访问可能会导致被黑客攻击">
															<input id="nginx_firewall" type="checkbox" aria-label="Nginx 外部访问" />
															<span class="ls-slider"></span>
														</label>
													</div>
												</div>
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">启动后执行命令</div>
														<div class="ls-setting-desc">服务启动成功后自动执行该命令，留空则不执行</div>
													</div>
													<div class="ls-setting-ctrl">
														<input type="text" id="nginx_custom_cmd" class="ls-input" placeholder="例如：echo started >> /tmp/nginx_cmd.log" autocomplete="off" spellcheck="false" />
													</div>
												</div>
												<div style="display:flex; justify-content:flex-end; margin-top:14px;">
													<button type="button" class="ls-btn ls-btn-primary ls-btn-sm" onclick="save(0);">保存设置</button>
												</div>
											</div>

											<!-- Tab 2: Config -->
											<div id="ls_config_panel" class="ls-setting-list ls-hidden" role="tabpanel" aria-labelledby="ls_config_tab">
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">Nginx 配置</div>
														<div class="ls-setting-desc">路径：<code>/opt/etc/nginx/nginx.conf</code></div>
													</div>
													<div class="ls-setting-ctrl ls-config-actions">
														<button type="button" class="ls-btn ls-btn-sm" onclick="open_conf_editor('nginx');">编辑</button>
														<button type="button" class="ls-btn ls-btn-sm" onclick="trigger_file_input('nginx_conf_file');">上传覆盖</button>
														<input type="file" id="nginx_conf_file" class="ls-hidden" onchange="upload_conf_file('nginx', this);" />
													</div>
												</div>
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">PHP 配置</div>
														<div class="ls-setting-desc">路径：<code>/opt/etc/php8-fpm.ini</code></div>
													</div>
													<div class="ls-setting-ctrl ls-config-actions">
														<button type="button" class="ls-btn ls-btn-sm" onclick="open_conf_editor('php');">编辑</button>
														<button type="button" class="ls-btn ls-btn-sm" onclick="trigger_file_input('php_conf_file');">上传覆盖</button>
														<input type="file" id="php_conf_file" class="ls-hidden" onchange="upload_conf_file('php', this);" />
													</div>
												</div>
												<div class="ls-setting-row">
													<div class="ls-setting-info">
														<div class="ls-setting-title">HTML 站点目录</div>
														<div class="ls-setting-desc">路径：<code>/opt/etc/www/</code>，支持上传 .tar.gz / .tgz / .zip / .tar 压缩包，解压后自动覆盖目录内容</div>
													</div>
													<div class="ls-setting-ctrl ls-config-actions">
														<button type="button" class="ls-btn ls-btn-sm" onclick="trigger_file_input('www_archive_file');">上传压缩包</button>
														<input type="file" id="www_archive_file" class="ls-hidden" accept=".tar.gz,.tgz,.zip,.tar" onchange="upload_www_archive(this);" />
													</div>
												</div>
												<div class="ls-help-callout">
													<strong>说明：</strong>
													<ul style="margin:6px 0 0 0;">
														<li>在线编辑或上传配置覆盖后，若服务正在运行将自动重启以应用新配置。</li>
														<li>上传 HTML 压缩包会<em>清空并覆盖</em> <code>/opt/etc/www/</code> 原有内容，操作前请做好备份。</li>
														<li>配置文件会自动保留一份 <code>.bak</code> 备份。</li>
													</ul>
												</div>
											</div>
										</div>

										<!-- Safety Notes -->
										<div class="ls-help-callout">
											<strong>安全提示：</strong>
											<ul style="margin:6px 0 0 0;">
												<li>若无必要请务必 <em>不要开启</em> 外部访问，开启后请确认防火墙与服务配置安全。</li>
												<li>自定义启动命令会在 <em>root 权限</em> 下执行，请谨慎填写。</li>
												<li>修改配置文件前请确认语法正确，错误配置可能导致服务无法启动。</li>
											</ul>
										</div>

										</div>
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</td>
			<td width="10" align="center" valign="top"></td>
		</tr>
	</table>
	<div id="footer"></div>
</body>
</html>
