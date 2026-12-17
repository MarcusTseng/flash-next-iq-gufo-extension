{
  description = "Qwen3.8 Flash-Next IQ-quant community source extension for Gufo";
  # Pinned to the Gufo release this extension is built and tested against
  # (v0.42.0, extension API 0.3.92); update the pin after the checks in README.md.
  inputs.gufo.url = "github:gufo-org/gufo/4c07096a292d2ae55860fab8996bac94c3f8f513";
  outputs = { self, gufo }: {
    packages.x86_64-linux.default =
      gufo.packages.x86_64-linux.default.override {
        extensions = [ self ];
      };
  };
}
