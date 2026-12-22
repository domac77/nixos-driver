{
  flake.nixosModules.xe-serve = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      huggingface-cli
      (callPackage ../../pkgs/xe-serve.nix { })
      (writeShellScriptBin "servelocalqwencoder" ''
        # missing=
        # check() {
        #   [ -e "$1" ] && return 0
        #   echo "Missing: $1"
        #   echo "  Install it with:"
        #   echo "    $2"
        #   missing=1
        # }
        # check ~/models/Qwen4-35B-A3B-XeBit4.3 \
        #   'hf download SergiioB/Qwen4-35B-A3B-XeBit4.3 --local-dir ~/models/Qwen4-35B-A3B-XeBit4.3'
        # check ~/models/Qwen4-35B-A3B-PLE/ngram_lm4_row128.bin \
        #   'hf download SergiioB/Qwen4-35B-A3B-PLE --include ngram_lm4_row128.bin --local-dir ~/models/Qwen4-35B-A3B-PLE'
        # check ~/.local/share/xe-serve/addons/Qwen4-35B-A3B-Dflash2 \
        #   'xe-serve addon install dflash (requires the Hugging Face CLI: pip install -U "huggingface_hub[cli]")'
        # if [ -n "$missing" ]; then
        #   echo
        #   echo "Fix the missing files above, then run servelocalqwencoder again."
        #   exit 1
        # fi
        exec xe-serve serve --model ~/models/Qwen4-35B-A3B-exl3-3.65 \
            --ngram-table ~/models/Qwen4-35B-A3B-PLE/ngram_lm4_row128.bin \
            --dflash ~/.local/share/xe-serve/addons/Qwen4-35B-A3B-Dflash2 \
            --dflash-k 7 \
            --moe-cache-slots auto \
            --kv-quant int8 \
            --no-mtp \
            --max-seq 80000 \
            --port 8000
      '')
    ];
  };
}
