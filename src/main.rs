//! The journey runner: starts a cast of Open Utility Stack platforms, drives one
//! scenario end to end and records every event. This version prints its usage only.

use std::process::ExitCode;

const USAGE: &str = "\
musterstadt: Stadtwerke Musterstadt, runnable

Usage:
  musterstadt --version
  musterstadt --help

No journey runs yet.";

fn main() -> ExitCode {
    match std::env::args().nth(1).as_deref() {
        None | Some("-h" | "--help") => {
            println!("{USAGE}");
            ExitCode::SUCCESS
        }
        Some("-V" | "--version") => {
            println!("musterstadt {}", env!("CARGO_PKG_VERSION"));
            ExitCode::SUCCESS
        }
        Some(other) => {
            eprintln!("unknown argument `{other}`\n\n{USAGE}");
            ExitCode::from(2)
        }
    }
}
