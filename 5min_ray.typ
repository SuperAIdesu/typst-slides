#import "@preview/touying:0.8.0": *
#import themes.metropolis: *
#import "@preview/numbly:0.1.0": numbly
#import "@preview/codly:2.0.0" as codly
#import "@preview/codly-languages:0.1.10": codly-languages

#show: codly.lang-set_(languages: codly-languages)
#show raw.where(block: true): it => if it.lang == "plain" { it } else { codly.new(it) }

#set text(
  font: "Fira Sans",
  weight: "light",
  size: 20pt,
)
#show raw: set text(font: "FiraCode Nerd Font Mono")
#show raw.where(block: true): set text(size: 14pt)

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  // catppuccin latte
  config-colors(
    primary: rgb("#7287fd"),
    primary-light: rgb("#7287fd"),
    secondary: rgb("#ea76cb"),
    neutral-lightest: rgb("#eff1f5"),
    neutral-dark: rgb("#5c5f77"),
    neutral-darkest: rgb("#4c4f69"),
  ),
  // align: horizon,
  // config-common(handout: true),
  config-info(
    title: [RayCluster on Heap],
    subtitle: [Or, pushing the old heap GPUs to the limit],
    author: [Kei Tang],
    date: datetime.today(),
    institution: [Recurse Center],
    // contact: [contact\@mail.com],
    logo: emoji.octopus,
  ),
  config-common(new-section-slide-fn: none),
)

#set heading(numbering: numbly("{1}.", default: "1.1"))

#title-slide()

= Intro

== What is...

#slide(composer: (1fr, auto))[
  *What is Heap?*: A shared community cluster for recursers. Recently it got a Kubernetes cluster, and many new apps!

  *What is Ray?*: An open-source unified framework for scaling Python applications, and AI & ML workloads.

  *What is RayCluster on Heap?*: A shared compute environment running on Heap `k3s`, for distributed Data and ML jobs!
][
  #image("imgs/raycluster/map_ray.png", width: 250pt)
]

== Demo: A transcription pipeline

#align(center + horizon)[
  [Insert demo here]
]

= Ray

== Ray Core

#slide[
  Simple primitives for scaling Python application:

  - `@ray.remote` marks a function as a Ray *task*, which can be run remotely
  - Python objects can be passed around using `put()` and `get()`
  - Can specify worker resources: `@ray.remote(num_gpus=1)`
][
  #codly.new(
    ```python
    import ray

    ray.init()

    # Define the square task.
    @ray.remote
    def square(x):
        return x * x

    # Launch four parallel square tasks.
    futures = [square.remote(i) for i in range(4)]
    # Retrieve results.
    print(ray.get(futures))
    ```
  )
]

== Ray Libraries

Ray is integrated with almost all the Python ML/AI stack:

#align(center)[
  #image("imgs/raycluster/ray_libraries.png", width: 700pt)
]

== Ray and LLMs

#slide(composer: (1fr, 1fr))[
  Ray is integrated with *vLLM* (and SGLang):

  - Run offline inference using _Ray Data_
  - Serve models as OpenAI endpoint using _Ray Serve_
][
  #codly.new(
    ```py
    config = vLLMEngineProcessorConfig(
        model_source="Qwen/Qwen3.5-0.8B",
        engine_kwargs={
            "enable_chunked_prefill": True,
            "max_num_batched_tokens": 4096,
            "max_model_len": 16384,
        },
        concurrency=10,
        batch_size=64,
    )
    ```
  )
]

= On the heap

== The RayCluster on Heap

Setup:
- It has 8 CPU workers and 4 GPU workers. Workers autoscale.
- A shared NFS volume in `/data` to persist data across jobs.
- All recursers can submit jobs using the *Ray Jobs CLI/SDK* after running port forward using `kubectl`.
- Not for online model serving (Ray Serve)! Those should go into dedicated k8s apps with priority considerations.

#pause
Issues:
- The GPUs are from 2017. Standard `torch` and `vLLM` does not work. (I have a hacky way to run them!)
- Host processes that use the GPU will lead to resource contention (crashes, etc.).

== Please help out!

- Check out the documentation on the *Heap wiki*, and the *RayCluster on Heap* Zulip thread
- Try using it for your work!
- Help us migrate existing GPU workload to k8s
- *Support us to get new GPUs!*

== Demo: Let's check on the job
