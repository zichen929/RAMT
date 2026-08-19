robot-arm-sim/
│
├── AGENTS.md
├── README.md
├── LICENSE
├── .gitignore
│
├── docs/
│   ├── requirements.md
│   ├── architecture.md
│   ├── theory.md
│   ├── conventions.md
│   ├── roadmap.md
│   └── decisions.md
│
├── references/
│   └── README.md
│
├── src/
│   └── +ramsim/
│       ├── +model/
│       ├── +dynamics/
│       ├── +kinematics/
│       ├── +contact/
│       ├── +control/
│       ├── +simulation/
│       ├── +logging/
│       └── +visualization/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── regression/
│
├── examples/
│   ├── two_link_free_motion.m
│   ├── two_link_pd_control.m
│   └── two_link_plane_contact.m
│
└── scripts/
    ├── run_all_tests.m
    └── setup_project.m