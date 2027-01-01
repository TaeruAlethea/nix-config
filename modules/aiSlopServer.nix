{
  flake.modules.homeManager.aiSlopClient = { pkgs, ... }: {
    home.packages = with pkgs; [
      opencode-desktop
    ];
  
    programs.opencode = {
      enable = true;
      settings = {
        shell = "nu";
        providers = {
          "zeus-local" = {
            package = "aisdk:@ai-sdk/openai-compatible";
            settings.baseURL = "http://127.0.0.1:8080";
            models  = {
              "Qwen4-35B-A3B:UD_Q6_K_XL" = {
                modelID = "Qwen4-35B-A3B-Q6";
                name = "Qwillium";
              };
              "Qwen4-35B-A3B:UD_Q8_K_XL" = {
                modelID = "Qwen4-35B-A3B-Q8";
                name = "Qwendolyn";
              };
              gemma-4-12b-it = {
                modelID = "Gemma-4-12b-it";
                name = "Gemmathy";
              };
              gemma-4-26B = {
                modelID = "Gemma-4-26B";
                name = "Gemmafer";
              };
            };
          };
        };
      };
    };
  };

  flake.modules.nixos.aiSlopServer = { pkgs, ...}:{
    systemd.tmpfiles.rules = [
      "d /var/Agents 0750 llama-cpp -"
      "d /var/Agents/Models 0750 llama-cpp -"
    ];
  
    services = {
      llama-cpp = {
        enable = true;
        package = pkgs.llama-cpp.override { cudaSupport = true; };
        openFirewall = true;
        settings = {
          host = "127.0.0.1";
          port = 8080;
          models-max = 1;
          models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
            "*" = {
              parallel = 1;
              ctx-size = 32768;
              lazy-mode = "auto";
            };
            "Qwen4-35B-A3B:UD_Q6_K_XL" = {
              alias = "Qwen4-35B-A3B-Q6";
              model = "/var/Agents/Models/Qwen4-35B-A3B-UD-Q6_K_XL-00001-of-00002.gguf";
            };
            "Qwen4-35B-A3B:UD_Q8_K_XL" = {
              alias = "Qwen4-35B-A3B-Q8";
              model = "/var/Agents/Models/Qwen4-35B-A3B-UD-Q8_K_XL-00001-of-00002.gguf";
            };
            "Gemma-4-12b-it:UD_Q8_K_XL" = {
              alias = "Gemma-4-12b-it";
              model = "/var/Agents/Models/gemma-4-12b-it-UD-Q8_K_XL.gguf";
            };
            "Gemma-4-26B-A4B-it:UD_K_XL" = {
              alias = "Gemma-4-26B";
              model = "/var/Agents/Models/gemma-4-26B-A4B-it-UD-Q8_K_XL.gguf";
            };
          };
        };
      };

      # open-webui = {
      #   enable = true;
      #   host = "127.0.0.1";
      #   port = 8080;
      #   environment = {
      #     ENABLE_OPENAI_API = "true";
      #     OPENAI_API_BASE_URL = "http://127.0.0.1:25300";
      #   };
      # };
    };
	};
}
