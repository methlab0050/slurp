{
  pkgs,
  ...
}:
{
  packages = with pkgs; [
    meson
    cairo
    libxkbcommon
    scdoc
    wayland
    wayland-protocols
    wayland-scanner
    cmake
    ninja
    clang-tools
  ];

  env = {
    NIX_HARDENING_ENABLE = "bindnow format pic relro stackclashprotection stackprotector strictflexarrays1 strictoverflow zerocallusedregs";
  };
}
