final: prev: {
  pythonPackagesOverlays = (prev.pythonPackagesOverlays or [ ]) ++ [
    (python-final: python-prev: {
      configcrunch = python-final.callPackage ./pkgs/configcrunch.nix { };
      riptide-lib = python-final.callPackage ./pkgs/riptide-lib.nix { };
      riptide-cli = python-final.callPackage ./pkgs/riptide-cli.nix { };
      riptide-proxy = python-final.callPackage ./pkgs/riptide-proxy.nix { };
      riptide-engine-docker = python-final.callPackage ./pkgs/riptide-engine-docker.nix { };
      riptide-engine-dummy = python-final.callPackage ./pkgs/riptide-engine-dummy.nix { };
      riptide-db-mongo = python-final.callPackage ./pkgs/riptide-db-mongo.nix { };
      riptide-db-mysql = python-final.callPackage ./pkgs/riptide-db-mysql.nix { };
      riptide-plugin-php-xdebug = python-final.callPackage ./pkgs/riptide-plugin-php-xdebug.nix { };
      riptide-all = python-final.callPackage ./pkgs/riptide-all.nix { };
    })
  ];

  python315 = prev.python315.override {
    packageOverrides = prev.lib.composeManyExtensions final.pythonPackagesOverlays;
  };
  python315Packages = final.python315.pkgs;

  python314 = prev.python314.override {
    packageOverrides = prev.lib.composeManyExtensions final.pythonPackagesOverlays;
  };
  python314Packages = final.python314.pkgs;

  python313 = prev.python313.override {
    packageOverrides = prev.lib.composeManyExtensions final.pythonPackagesOverlays;
  };
  python313Packages = final.python313.pkgs;

  python312 = prev.python312.override {
    packageOverrides = prev.lib.composeManyExtensions final.pythonPackagesOverlays;
  };
  python312Packages = final.python312.pkgs;

  python311 = prev.python311.override {
    packageOverrides = prev.lib.composeManyExtensions final.pythonPackagesOverlays;
  };
  python311Packages = final.python311.pkgs;
}
