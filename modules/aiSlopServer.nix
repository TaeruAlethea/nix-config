{
  flake.modules.nixos.aiSlopServer = { pkgs, ...}:{
    services.llama-cpp = {
      enable = true;
      package = pkgs.llama-cpp.override { cudaSupport = true; };
      openFirewall = true;
      settings = {
        host = "0.0.0.0";
        port = "8080";
        models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
          "Qwen4-35B-A3B" = {
            hf-repo = "ggml-org/Qwen4-35B-A3B-GGUF";
            hf-file = "mmproj-Qwen4-35B-A3B-Q8_0.gguf";
            alias = "ggml-org/Qwen4";
          };
        };
      };
    };
	};
}
