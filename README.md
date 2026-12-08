# musterstadt

**Stadtwerke Musterstadt, runnable: the [Open Utility Stack](https://hupe1980.github.io/open-utility-stack/)'s
platforms as one town on Docker Compose, running journeys end to end and recording every
message.**

[![CI](https://github.com/hupe1980/musterstadt/actions/workflows/ci.yml/badge.svg)](https://github.com/hupe1980/musterstadt/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-blue)](#license)

**[Documentation](https://hupe1980.github.io/musterstadt/)**

> 🚧 **Setup only.** The repository and its CI exist; no journey runs yet.

## What it is

Several Open Utility Stack platforms already seed the same demo utility, Stadtwerke
Musterstadt. This repository runs them together: a journey such as the 24-hour supplier
switch goes from the first message to settlement, each platform in its market role, and
every event is written to one recording. The pages, badges and clips are generated from
those recordings.

- **Docker Compose**, with the platforms' released images pinned by digest.
- **One recording per run:** JSON Lines of CloudEvents, from the run's start to the
  checked outcome.
- **Swappable roles:** which system plays a market role is one line in a scenario.

## License

Licensed under either of [Apache License, Version 2.0](LICENSE-APACHE) or
[MIT license](LICENSE-MIT) at your option.
