{
  flake.modules.nixos.aiSlopServer = { pkgs, ...}:{
    services.llama-cpp = {
      enable = true;
      package = pkgs.llama-cpp.override { cudaSupport = true; };
      openFirewall = true;
      settings = {
        host = "127.0.0.1";
        port = 8080;
        models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
          "*" = {
            parallel = 1;
            ctx-size = 32768;
          };
          "Qwen4-35B-A3B" = {
            hf-repo = "unsloth/Qwen4-35B-A3B-GGUF:UD-Q8_K_XL";
            alias = "unsloth/Qwen4";
          };
          "Gemma-4-12B-it" = {
            hf-repo = "unsloth/gemma-4-12b-it-GGUF:BF16";
            alias = "unsloth/Gemma-4";
          };
        };
      };
    };
	};
}
