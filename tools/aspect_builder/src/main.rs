use std::env;
use std::ffi::OsStr;
use std::fs;
use std::io;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};

const HEIGHT: i32 = 216;
const MENU_BASE_WIDTH: i32 = 384;
const PROJECT_FILE: &str = "castlevania_mx_source_code_26.06.10.yyp";

#[derive(Clone, Copy)]
struct Variant {
    label: &'static str,
    width: i32,
}

const VARIANTS: &[Variant] = &[
    Variant {
        label: "20x9",
        width: 480,
    },
    Variant {
        label: "16x9",
        width: 384,
    },
    Variant {
        label: "4x3",
        width: 288,
    },
    Variant {
        label: "3x2",
        width: 324,
    },
    Variant {
        label: "1x1",
        width: 216,
    },
];

fn main() -> io::Result<()> {
    let repo = find_repo_root()?;
    let args: Vec<String> = env::args().collect();
    let build = !args.iter().any(|a| a == "--patch-only");
    let only: Option<String> = args
        .iter()
        .position(|a| a == "--only")
        .and_then(|i| args.get(i + 1).cloned());

    let build_root = env::var("CVMX_ASPECT_WORKDIR")
        .map(PathBuf::from)
        .unwrap_or_else(|_| repo.parent().unwrap_or(&repo).join("aspect_variants"));
    let output_dir = env::var("CVMX_OUTPUT_DIR")
        .map(PathBuf::from)
        .unwrap_or_else(|_| PathBuf::from("/home/eran/Roms/androidgames"));

    fs::create_dir_all(&build_root)?;
    fs::create_dir_all(&output_dir)?;

    for variant in VARIANTS
        .iter()
        .copied()
        .filter(|v| only.as_deref().map_or(true, |o| o == v.label))
    {
        let workdir = build_root.join(format!("project_{}", variant.label));
        if workdir.exists() {
            fs::remove_dir_all(&workdir)?;
        }
        copy_tree(&repo, &workdir)?;
        patch_variant(&workdir, variant)?;
        verify_variant_source(&workdir, variant)?;

        if build {
            build_variant(&workdir, &build_root, &output_dir, variant)?;
            verify_apk(&output_dir.join(format!("castlevania_mx.{}.apk", variant.label)))?;
        }
    }

    Ok(())
}

fn find_repo_root() -> io::Result<PathBuf> {
    let output = Command::new("git")
        .args(["rev-parse", "--show-toplevel"])
        .output()?;
    if !output.status.success() {
        return Err(io::Error::new(
            io::ErrorKind::Other,
            "not inside a git repo",
        ));
    }
    Ok(PathBuf::from(
        String::from_utf8_lossy(&output.stdout).trim(),
    ))
}

fn copy_tree(src: &Path, dst: &Path) -> io::Result<()> {
    fs::create_dir_all(dst)?;
    for entry in fs::read_dir(src)? {
        let entry = entry?;
        let path = entry.path();
        let name = entry.file_name();
        if should_skip(&path, &name) {
            continue;
        }
        let to = dst.join(&name);
        let ty = entry.file_type()?;
        if ty.is_dir() {
            copy_tree(&path, &to)?;
        } else if ty.is_file() {
            fs::copy(&path, &to)?;
        }
    }
    Ok(())
}

fn should_skip(path: &Path, name: &OsStr) -> bool {
    let s = name.to_string_lossy();
    if matches!(s.as_ref(), ".git" | ".gmbuild" | "target") {
        return true;
    }
    if s.starts_with(".gmbuild_") {
        return true;
    }
    if matches!(
        path.extension().and_then(OsStr::to_str),
        Some("apk" | "aab" | "log")
    ) {
        return true;
    }
    false
}

fn read(path: impl AsRef<Path>) -> io::Result<String> {
    fs::read_to_string(path)
}

fn write(path: impl AsRef<Path>, text: String) -> io::Result<()> {
    fs::write(path, text)
}

#[derive(Clone, Copy)]
struct NonStageView {
    view_w: i32,
    view_h: i32,
    xview: i32,
    yview: i32,
}

fn nonstage_view(v: Variant) -> NonStageView {
    if v.width >= MENU_BASE_WIDTH {
        NonStageView {
            view_w: v.width,
            view_h: HEIGHT,
            xview: (MENU_BASE_WIDTH - v.width) / 2,
            yview: 0,
        }
    } else {
        // Narrower-than-16:9 app surfaces cannot show the original 384x216
        // menu/cinematic canvas by shifting horizontally; that crops content.
        // Keep the full 384px content width and make the camera taller to match
        // the target aspect, then render it into the narrower port.
        let view_h = MENU_BASE_WIDTH * HEIGHT / v.width;
        NonStageView {
            view_w: MENU_BASE_WIDTH,
            view_h,
            xview: 0,
            yview: (HEIGHT - view_h) / 2,
        }
    }
}

fn replace_once(text: String, old: &str, new: &str, context: &str) -> io::Result<String> {
    let count = text.matches(old).count();
    if count != 1 {
        return Err(io::Error::new(
            io::ErrorKind::Other,
            format!("expected one match for {context}, found {count}"),
        ));
    }
    Ok(text.replacen(old, new, 1))
}

fn patch_variant(root: &Path, v: Variant) -> io::Result<()> {
    let menu = nonstage_view(v);

    let other = root.join("objects/objMain/Other_4.gml");
    let text = read(&other)?;
    let old = "// 20:9 build with 16:9 menus/cinematics: keep the application surface 480x216,\n\
// but use 384-wide UI/cameras outside actual stage rooms so side bars remain.\n\
if (surface_exists(application_surface)) {\n\
\tsurface_resize(application_surface, 480, 216);\n\
}\n\
display_set_gui_size(480, 216);\n\
var __mx_room_name = room_get_name(room);\n\
if (string_starts_with(__mx_room_name, \"rmStage\") && rmStage_NULL != room) {\n\
\tscope.mx_ui_video_width_min = 480;\n\
\tscope.mx_ui_video_height_min = 216;\n\
} else {\n\
\tscope.mx_ui_video_width_min = 384;\n\
\tscope.mx_ui_video_height_min = 216;\n\
}\n";
    let new = format!(
        "// Generated aspect build: {label}, {width}x{height}.\n\
// Actual stage rooms use the target width; non-gameplay rooms keep 384-wide UI logic.\n\
if (surface_exists(application_surface)) {{\n\
\tsurface_resize(application_surface, {width}, {height});\n\
}}\n\
display_set_gui_size({width}, {height});\n\
var __mx_room_name = room_get_name(room);\n\
if (string_starts_with(__mx_room_name, \"rmStage\") && rmStage_NULL != room) {{\n\
\tscope.mx_ui_video_width_min = {width};\n\
\tscope.mx_ui_video_height_min = {height};\n\
}} else {{\n\
\tscope.mx_ui_video_width_min = 384;\n\
\tscope.mx_ui_video_height_min = {height};\n\
}}\n",
        label = v.label,
        width = v.width,
        height = HEIGHT
    );
    write(
        &other,
        replace_once(text, old, &new, "objMain room-start aspect block")?,
    )?;

    let step = root.join("objects/objMain/Step_0.gml");
    let text = read(&step)?;
    let old = "// 20:9 Android build: the application surface may not exist yet on Room Start,\r\n\
// so enforce the 480x216 canvas every frame before any STOPPED/menu early-return.\r\n\
if (surface_exists(application_surface)) {\r\n\
\tif (surface_get_width(application_surface) != 480 || surface_get_height(application_surface) != 216) {\r\n\
\t\tsurface_resize(application_surface, 480, 216);\r\n\
\t}\r\n\
}\r\n\
display_set_gui_size(480, 216);\r\n";
    let new = format!("// Generated aspect build: keep the Android surface at {width}x{height}.\r\n\
// The application surface may not exist yet on Room Start, so enforce it every frame.\r\n\
if (surface_exists(application_surface)) {{\r\n\
\tif (surface_get_width(application_surface) != {width} || surface_get_height(application_surface) != {height}) {{\r\n\
\t\tsurface_resize(application_surface, {width}, {height});\r\n\
\t}}\r\n\
}}\r\n\
display_set_gui_size({width}, {height});\r\n", width=v.width, height=HEIGHT);
    write(
        &step,
        replace_once(text, old, &new, "objMain step aspect block")?,
    )?;

    let spawn = root.join("objects/objSpawnPlayer/Create_0.gml");
    let text = read(&spawn)?;
    let old = "#region CAMERA\n\
// 20:9 build with 16:9 menus/cinematics: actual stage rooms use 480x216;\n\
// cinematic/menu rooms that spawn the player use a 480-wide camera looking from x=-48 so 384-wide content is centered without moving the render port.\n\
if (surface_exists(application_surface)) {\n\
\tsurface_resize(application_surface, 480, 216);\n\
}\n\
display_set_gui_size(480, 216);\n\
var camera_view_w = 480;\n\
var camera_view_h = 216;\n\
var camera_port_x = 0;\n\
var camera_view_x = -48;\n\
var __mx_actual_stage = string_starts_with(room_get_name(room), \"rmStage\") && rmStage_NULL != room;\n\
if (__mx_actual_stage) {\n\
\tcamera_view_x = 0;\n\
}\n\
scope.mx_ui_video_width_min = (__mx_actual_stage ? 480 : 384);\n\
scope.mx_ui_video_height_min = camera_view_h;";
    let new = format!("#region CAMERA\n\
// Generated aspect build: {label}, {width}x{height}.\n\
// Non-stage rooms preserve the original 384x216 content. Wide variants center it with xview; narrow variants use a taller camera and scale it into the narrower port.\n\
if (surface_exists(application_surface)) {{\n\
\tsurface_resize(application_surface, {width}, {height});\n\
}}\n\
display_set_gui_size({width}, {height});\n\
var camera_view_w = {menu_view_w};\n\
var camera_view_h = {menu_view_h};\n\
var camera_port_w = {width};\n\
var camera_port_h = {height};\n\
var camera_port_x = 0;\n\
var camera_view_x = {menu_xview};\n\
var camera_view_y = {menu_yview};\n\
var __mx_actual_stage = string_starts_with(room_get_name(room), \"rmStage\") && rmStage_NULL != room;\n\
if (__mx_actual_stage) {{\n\
\tcamera_view_w = {width};\n\
\tcamera_view_h = {height};\n\
\tcamera_view_x = 0;\n\
\tcamera_view_y = 0;\n\
}}\n\
scope.mx_ui_video_width_min = (__mx_actual_stage ? {width} : 384);\n\
scope.mx_ui_video_height_min = (__mx_actual_stage ? {height} : 216);", label=v.label, width=v.width, height=HEIGHT, menu_view_w=menu.view_w, menu_view_h=menu.view_h, menu_xview=menu.xview, menu_yview=menu.yview);
    let text = replace_once(text, old, &new, "objSpawnPlayer camera block")?;
    let text = text.replace("view_set_wport(view_camera, camera_view_w);", "view_set_wport(view_camera, camera_port_w);");
    let text = text.replace("view_set_hport(view_camera, camera_view_h);", "view_set_hport(view_camera, camera_port_h);");
    let text = text.replace("camera_set_view_pos(view_camera, camera_view_x, 0);", "camera_set_view_pos(view_camera, camera_view_x, camera_view_y);");
    write(&spawn, text)?;

    patch_rooms(root, v, menu)?;
    Ok(())
}

fn patch_rooms(root: &Path, v: Variant, menu: NonStageView) -> io::Result<()> {
    for entry in fs::read_dir(root.join("rooms"))? {
        let entry = entry?;
        if !entry.file_type()?.is_dir() {
            continue;
        }
        let name = entry.file_name().to_string_lossy().into_owned();
        let yy = entry.path().join(format!("{name}.yy"));
        if !yy.exists() {
            continue;
        }
        let actual_stage = name.starts_with("rmStage") && name != "rmStage_NULL";
        let (view_w, view_h, xview, yview) = if actual_stage {
            (v.width, HEIGHT, 0, 0)
        } else {
            (menu.view_w, menu.view_h, menu.xview, menu.yview)
        };
        let first_view = format!("{{\"hborder\":32,\"hport\":{port_h},\"hspeed\":-1,\"hview\":{view_h},\"inherit\":false,\"objectId\":null,\"vborder\":32,\"visible\":true,\"vspeed\":-1,\"wport\":{port_w},\"wview\":{view_w},\"xport\":0,\"xview\":{xview},\"yport\":0,\"yview\":{yview},}}", port_h=HEIGHT, port_w=v.width, view_h=view_h, view_w=view_w, xview=xview, yview=yview);
        let text = read(&yy)?;
        let start = text.find("\"views\":[").ok_or_else(|| {
            io::Error::new(
                io::ErrorKind::Other,
                format!("{} has no views", yy.display()),
            )
        })?;
        let after = &text[start..];
        let brace_start_rel = after.find('{').ok_or_else(|| {
            io::Error::new(
                io::ErrorKind::Other,
                format!("{} has no first view", yy.display()),
            )
        })?;
        let brace_start = start + brace_start_rel;
        let brace_end_rel = text[brace_start..].find("},").ok_or_else(|| {
            io::Error::new(
                io::ErrorKind::Other,
                format!("{} has malformed first view", yy.display()),
            )
        })?;
        let brace_end = brace_start + brace_end_rel + 1;
        let mut out = String::new();
        out.push_str(&text[..brace_start]);
        out.push_str(&first_view);
        out.push_str(&text[brace_end..]);
        out = out.replace("\"enableViews\":false", "\"enableViews\":true");
        write(&yy, out)?;
    }
    Ok(())
}

fn verify_variant_source(root: &Path, v: Variant) -> io::Result<()> {
    let menu = nonstage_view(v);
    let mut stage = 0;
    let mut nonstage = 0;
    let mut bad = Vec::new();
    for entry in fs::read_dir(root.join("rooms"))? {
        let entry = entry?;
        if !entry.file_type()?.is_dir() {
            continue;
        }
        let name = entry.file_name().to_string_lossy().into_owned();
        let yy = entry.path().join(format!("{name}.yy"));
        let s = read(&yy)?;
        let actual_stage = name.starts_with("rmStage") && name != "rmStage_NULL";
        let expected = if actual_stage {
            format!(
                "\"hport\":{},\"hspeed\":-1,\"hview\":{},\"inherit\":false",
                HEIGHT, HEIGHT
            )
        } else {
            format!(
                "\"hport\":{},\"hspeed\":-1,\"hview\":{},\"inherit\":false",
                HEIGHT, menu.view_h
            )
        };
        let expected2 = if actual_stage {
            format!(
                "\"wport\":{},\"wview\":{},\"xport\":0,\"xview\":0,\"yport\":0,\"yview\":0",
                v.width, v.width
            )
        } else {
            format!(
                "\"wport\":{},\"wview\":{},\"xport\":0,\"xview\":{},\"yport\":0,\"yview\":{}",
                v.width, menu.view_w, menu.xview, menu.yview
            )
        };
        if s.contains(&expected) && s.contains(&expected2) && s.contains("\"enableViews\":true") {
            if actual_stage {
                stage += 1;
            } else {
                nonstage += 1;
            }
        } else {
            bad.push(name);
        }
    }
    println!(
        "{} source: {} stage rooms, {} non-stage rooms, bad={:?}",
        v.label, stage, nonstage, bad
    );
    if stage != 19 || nonstage != 24 || !bad.is_empty() {
        return Err(io::Error::new(
            io::ErrorKind::Other,
            format!("source verification failed for {}", v.label),
        ));
    }
    Ok(())
}

fn build_variant(
    workdir: &Path,
    build_root: &Path,
    output_dir: &Path,
    v: Variant,
) -> io::Result<()> {
    let runtime = PathBuf::from(env::var("GAMEMAKER_RUNTIME").unwrap_or_else(|_| {
        "/home/eran/.local/share/GameMakerStudio2-Beta/Cache/runtimes/runtime-2024.1400.4.968"
            .to_string()
    }));
    let igor = runtime.join("bin/igor/linux/x64/Igor");
    let user = env::var("GAMEMAKER_USER").unwrap_or_else(|_| {
        "/home/eran/.config/GameMakerStudio2-Beta/eboodnero_4998381".to_string()
    });
    let prefabs = env::var("GAMEMAKER_PREFABS")
        .unwrap_or_else(|_| "/home/eran/.local/share/GameMakerStudio2-Beta/Prefabs".to_string());
    let cache = build_root.join(format!(".gmbuild_{}/cache", v.label));
    let temp = build_root.join(format!(".gmbuild_{}/temp", v.label));
    if cache.exists() {
        fs::remove_dir_all(&cache)?;
    }
    if temp.exists() {
        fs::remove_dir_all(&temp)?;
    }
    fs::create_dir_all(&cache)?;
    fs::create_dir_all(&temp)?;

    let out_apk = output_dir.join(format!("castlevania_mx.{}.apk", v.label));
    println!("building {} -> {}", v.label, out_apk.display());
    let log = output_dir.join(format!("castlevania_mx.{}.build.log", v.label));
    let output = Command::new(&igor)
        .current_dir(workdir)
        .env("JAVA_HOME", "/opt/android-studio/jbr")
        .env("ANDROID_HOME", "/home/eran/AndroidSDK")
        .env("ANDROID_SDK_ROOT", "/home/eran/AndroidSDK")
        .arg(format!(
            "--project={}",
            workdir.join(PROJECT_FILE).display()
        ))
        .arg(format!("--runtimePath={}", runtime.display()))
        .arg(format!("--user={}", user))
        .arg(format!("--prefabs={}", prefabs))
        .arg(format!("--cache={}", cache.display()))
        .arg(format!("--temp={}", temp.display()))
        .arg("--runtime=VM")
        .arg("--config=Default")
        .arg(format!("--of={}", out_apk.display()))
        .arg("android")
        .arg("Package")
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .output()?;
    let mut combined = Vec::new();
    combined.extend_from_slice(&output.stdout);
    combined.extend_from_slice(&output.stderr);
    fs::write(&log, &combined)?;
    let text = String::from_utf8_lossy(&combined);
    if !text.contains("BUILD SUCCESSFUL") {
        return Err(io::Error::new(
            io::ErrorKind::Other,
            format!("Igor build failed for {}; see {}", v.label, log.display()),
        ));
    }
    let generated = find_release_apk(&cache)?;
    fs::copy(generated, &out_apk)?;
    Ok(())
}

fn find_release_apk(cache: &Path) -> io::Result<PathBuf> {
    let mut stack = vec![cache.to_path_buf()];
    while let Some(dir) = stack.pop() {
        for entry in fs::read_dir(dir)? {
            let entry = entry?;
            let p = entry.path();
            if entry.file_type()?.is_dir() {
                stack.push(p);
            } else if p.extension().and_then(OsStr::to_str) == Some("apk")
                && p.to_string_lossy().contains("/release/")
            {
                return Ok(p);
            }
        }
    }
    Err(io::Error::new(
        io::ErrorKind::NotFound,
        format!("no release apk under {}", cache.display()),
    ))
}

fn verify_apk(apk: &Path) -> io::Result<()> {
    run_ok("zipalign", &["-c", "-p", "4", apk.to_str().unwrap()])?;
    run_ok("apksigner", &["verify", "--verbose", apk.to_str().unwrap()])?;
    run_ok("aapt", &["dump", "badging", apk.to_str().unwrap()])?;
    let sha = Command::new("sha256sum").arg(apk).output()?;
    println!("{}", String::from_utf8_lossy(&sha.stdout).trim());
    Ok(())
}

fn run_ok(cmd: &str, args: &[&str]) -> io::Result<()> {
    let status = Command::new(cmd).args(args).status()?;
    if status.success() {
        Ok(())
    } else {
        Err(io::Error::new(
            io::ErrorKind::Other,
            format!("{cmd} failed"),
        ))
    }
}
