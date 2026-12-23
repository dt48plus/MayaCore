# Third-party notices

GNM for Maya is built on GNM, Google's Generative aNthropometric Model. These parts are not covered by the dt48plus
licence and keep their own.

| Part | Where | Licence |
|---|---|---|
| GNM decoders (`expression_decoder_model.npz`, `identity_decoder_model.npz`) | `scripts/gnm_maya/data` | Apache 2.0, Google: `scripts/gnm_maya/data/LICENSE_GNM_Apache-2.0.txt` |
| GNM head and body models (`v4_0/*.npz`) | downloaded on first use from https://huggingface.co/google/gnm-v4 into `%USERPROFILE%\.cache\gnm` | Apache 2.0, Google |
| GNM Prediction (`google-gnm`, commit `201a9cfb3a0b124ea591466c1ecd9bf8b4dcfd09` of https://github.com/google/GNM) | installed by `install.ps1` into the engine environment | Apache 2.0, Google |
| Python 3.12 and the packages of `requirements.txt` (JAX, TensorFlow, NumPy, OpenCV, LiteRT and their dependencies) | installed by `install.ps1` into the engine environment | each package's own licence, shipped with it in the environment |
| uv | downloaded by `install.ps1` from https://github.com/astral-sh/uv | Apache 2.0 or MIT |

None of these parts is changed. The engine environment is made on your computer from their official sources; the
dt48plus zip does not contain them.
