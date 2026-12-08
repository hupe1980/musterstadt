+++
title = "musterstadt"
template = "index.html"

[[extra.faq]]
q = "What is musterstadt?"
a = "Stadtwerke Musterstadt is the demo utility that several Open Utility Stack platforms seed. This repository runs those platforms together on Docker Compose, so a journey such as the 24-hour supplier switch can be followed from the first market message to settlement."

[[extra.faq]]
q = "Can I run it today?"
a = "Not yet. Version 0.0.1 holds the repository, its CI and this site; no journey runs yet. The status page says what exists."

[[extra.faq]]
q = "Is this a production deployment?"
a = "No. Every platform runs in demonstration mode with demo personas, development secrets and demo data. It is for seeing and testing how the platforms work together, never for real customers or meters."

[[extra.faq]]
q = "What does a run produce?"
a = "One recording: a JSON Lines file of CloudEvents from the run's start to its checked outcome. The pages shown here are generated from recordings."
+++
