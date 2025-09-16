{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  buildInputs =
    with pkgs;
    [
      git
      cmake
      glfw
    ]
    ++ (with xorg; [
      libX11
      libXrandr
      libXinerama
      libXcursor
      libXi
      libXext
      libXfixes
      libXrender
      libXcomposite
      libXdamage
      libXtst
      libXScrnSaver
      libXxf86vm
      libXft
      libXmu
      libXpm
      libXaw
      libXt
      libSM
      libICE
      libxcb
      xcbutil
      xcbutilwm
      xcbutilimage
      xcbutilkeysyms
      xcbutilrenderutil
      libXdmcp
      libXau
      libpthreadstubs
      xorgproto
    ]);

  shellHook = ''
    echo "Welcome to the 'libigl' development environment!"
    echo "CMake version: $(cmake --version)"
  '';
}
