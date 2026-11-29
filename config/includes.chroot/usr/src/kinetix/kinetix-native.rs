use std::env;
use std::fs;
use std::path::PathBuf;
use std::process::{Command, ExitCode};
use std::time::{SystemTime, UNIX_EPOCH};
fn read_trim(path: &str) -> String { fs::read_to_string(path).unwrap_or_default().trim().to_string() }
fn os_name() -> String {
    for line in read_trim("/etc/os-release").lines() {
        if let Some(v) = line.strip_prefix("PRETTY_NAME=") { return v.trim_matches('"').to_string(); }
    }
    "Unknown Linux distribution".into()
}
fn cpu_name() -> String {
    for line in read_trim("/proc/cpuinfo").lines() {
        if line.starts_with("model name") || line.starts_with("Hardware") || line.starts_with("Processor") {
            if let Some((_, value)) = line.split_once(':') { return value.trim().to_string(); }
        }
    }
    "Not reported by kernel".into()
}
fn memory() -> String {
    let data = read_trim("/proc/meminfo");
    let mut total = 0u64; let mut available = 0u64;
    for line in data.lines() {
        let mut p = line.split_whitespace();
        match p.next().unwrap_or("") {
            "MemTotal:" => total = p.next().unwrap_or("0").parse().unwrap_or(0),
            "MemAvailable:" => available = p.next().unwrap_or("0").parse().unwrap_or(0),
            _ => {}
        }
    }
    if total == 0 { return "Unavailable".into(); }
    format!("{:.1} GiB total, {:.1} GiB available", total as f64 / 1_048_576.0, available as f64 / 1_048_576.0)
}
fn command_output(program: &str, args: &[&str]) -> String {
    match Command::new(program).args(args).output() {
        Ok(out) if out.status.success() => String::from_utf8_lossy(&out.stdout).trim().to_string(),
        _ => "Unavailable".into(),
    }
}
fn report() {
    println!("Kinetix OS — System Report\n==========================");
    println!("Distribution : {}", os_name());
    println!("Hostname     : {}", read_trim("/etc/hostname"));
    println!("Architecture : {}", env::consts::ARCH);
    println!("Kernel       : {}", command_output("uname", &["-srmo"]));
    println!("CPU          : {}", cpu_name());
    println!("Memory       : {}", memory());
    println!("Uptime       : {}", read_trim("/proc/uptime").split_whitespace().next().unwrap_or("Unavailable"));
    println!("\nRoot filesystem:\n{}", command_output("df", &["-hP", "/"]));
    println!("\nNetwork interfaces:\n{}", command_output("ip", &["-brief", "address"]));
    println!("\nGraphics and PCI devices:\n{}", command_output("lspci", &["-nn"]));
    println!("\nThis report is read-only. No hardware settings or drivers were changed.");
}
fn set_ini_value(input: &str, section: &str, key: &str, value: &str) -> String {
    let mut output = Vec::new(); let mut in_section = false; let mut section_seen = false; let mut key_written = false;
    for line in input.lines() {
        let trimmed = line.trim();
        if trimmed.starts_with('[') && trimmed.ends_with(']') {
            if in_section && !key_written { output.push(format!("{}={}", key, value)); key_written = true; }
            in_section = &trimmed[1..trimmed.len()-1] == section;
            if in_section { section_seen = true; }
            output.push(line.to_string());
        } else if in_section && trimmed.split_once('=').map(|(k,_)| k.trim() == key).unwrap_or(false) {
            if !key_written { output.push(format!("{}={}", key, value)); key_written = true; }
        } else { output.push(line.to_string()); }
    }
    if in_section && !key_written { output.push(format!("{}={}", key, value)); }
    if !section_seen {
        if !output.is_empty() && !output.last().unwrap().is_empty() { output.push(String::new()); }
        output.push(format!("[{}]", section)); output.push(format!("{}={}", key, value));
    }
    output.join("\n") + "\n"
}
fn theme_file() -> PathBuf {
    env::var_os("HOME").map(PathBuf::from).unwrap_or_else(|| PathBuf::from("/tmp")).join(".config").join("kdeglobals")
}
fn theme_status() {
    let content = fs::read_to_string(theme_file()).unwrap_or_default();
    let value = |key: &str| content.lines().find_map(|l| l.strip_prefix(&format!("{}=", key)).map(str::to_string)).unwrap_or_else(|| "system default".into());
    println!("Kinetix appearance\nColor scheme: {}\nAccent color: {}\nIcon theme: Papirus (KDE default may override)", value("ColorScheme"), value("AccentColor"));
}
fn apply_theme(mode: &str) -> Result<(), String> {
    let (scheme, accent) = match mode { "dark" => ("BreezeDark", "56,189,248"), "light" => ("BreezeLight", "37,99,235"), _ => return Err("Usage: kinetix-native theme apply <dark|light>".into()) };
    let path = theme_file(); let parent = path.parent().ok_or("Invalid KDE configuration path")?;
    fs::create_dir_all(parent).map_err(|e| format!("Cannot create KDE config directory: {e}"))?;
    let original = fs::read_to_string(&path).unwrap_or_default();
    if path.exists() {
        let stamp = SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default().as_secs();
        let backup = path.with_extension(format!("kinetix-backup-{stamp}"));
        fs::copy(&path, &backup).map_err(|e| format!("Cannot back up kdeglobals: {e}"))?;
        println!("Backup: {}", backup.display());
    }
    let applied = matches!(Command::new("plasma-apply-colorscheme").arg(scheme).status(), Ok(s) if s.success());
    let current = fs::read_to_string(&path).unwrap_or(original);
    let mut updated = set_ini_value(&current, "General", "ColorScheme", scheme);
    updated = set_ini_value(&updated, "General", "AccentColor", accent);
    updated = set_ini_value(&updated, "General", "Name", "Kinetix");
    updated = set_ini_value(&updated, "Icons", "Theme", "Papirus");
    let tmp = path.with_extension("kdeglobals.kinetix-tmp");
    fs::write(&tmp, updated).map_err(|e| format!("Cannot write temporary config: {e}"))?;
    fs::rename(&tmp, &path).map_err(|e| format!("Cannot replace KDE config: {e}"))?;
    if applied {
        println!("Applied {scheme} with Kinetix accent {accent}.");
    } else {
        println!("Saved {scheme} to KDE config. Re-login or restart Plasma if the change is not visible.");
    }
    Ok(())
}
fn usage() { println!("Kinetix native tools\n\nUsage:\n  kinetix-native report\n  kinetix-native theme status\n  kinetix-native theme apply <dark|light>\n"); }
fn main() -> ExitCode {
    let args: Vec<String> = env::args().skip(1).collect();
    let result = match args.as_slice() {
        [] => { usage(); Ok(()) },
        [cmd] if cmd == "report" => { report(); Ok(()) },
        [theme, action] if theme == "theme" && action == "status" => { theme_status(); Ok(()) },
        [theme, action, mode] if theme == "theme" && action == "apply" => apply_theme(mode),
        [arg] if arg == "--help" || arg == "-h" => { usage(); Ok(()) },
        _ => { usage(); Err("Unknown command".into()) },
    };
    match result { Ok(()) => ExitCode::SUCCESS, Err(e) => { eprintln!("kinetix-native: {e}"); ExitCode::from(2) } }
}

#[cfg(test)]
mod tests {
    use super::set_ini_value;

    #[test]
    fn updates_existing_key_in_requested_section() {
        let input = "[General]\\nName=Old\\nColorScheme=BreezeLight\\n[Icons]\\nTheme=Oxygen\\n";
        let output = set_ini_value(input, "General", "ColorScheme", "BreezeDark");
        assert!(output.contains("ColorScheme=BreezeDark"));
        assert!(output.contains("[Icons]\\nTheme=Oxygen"));
        assert!(!output.contains("ColorScheme=BreezeLight"));
    }

    #[test]
    fn adds_missing_section_and_key() {
        let output = set_ini_value("[General]\\nName=Kinetix\\n", "Icons", "Theme", "Papirus");
        assert!(output.contains("[Icons]\\nTheme=Papirus"));
    }
}
