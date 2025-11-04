#!/usr/bin/env python3
import os
import re
import subprocess
import time
from typing import NamedTuple
import urllib.parse
import pyalpm
import requests


TOP_LEVEL_PACMAN_DEPS = {
    "cmake",
    "ninja",
    "git",
}
TOP_LEVEL_AUR_DEPS = {
    "mingw-w64-qt6-base",
    "mingw-w64-cmake",
}

# solve cyclic dependencies like harfbuzz <-> freetype2
# output order:

# 1. mingw-w64-freetype2-bootstrap
# 2. mingw-w64-cairo-bootstrap
# 3. mingw-w64-harfbuzz
# 4. mingw-w64-freetype2
# 5. mingw-w64-cairo
REMOVE_CYCLIC_DEPS = {
    "mingw-w64-harfbuzz": {"mingw-w64-freetype2", "mingw-w64-cairo"},
    "mingw-w64-fontconfig": {"mingw-w64-freetype2"},
}
ADD_BOOTSTRAP_DEPS = {
    "mingw-w64-harfbuzz": {"mingw-w64-freetype2-bootstrap", "mingw-w64-cairo-bootstrap"},
    "mingw-w64-fontconfig": {"mingw-w64-freetype2-bootstrap"},
}


VERSION_SPEC_SPLITTER_RE = re.compile("=|==|>|<|>=|<=")


def urlquote(s: str) -> str:
    return urllib.parse.quote_plus(s)


def get_pacman_packages_and_provides() -> set[str]:
    ret = set()

    h = pyalpm.Handle("/", "/var/lib/pacman")
    for entry in os.scandir("/var/lib/pacman/sync"):
        if entry.is_dir():
            continue
        if not entry.name.endswith(".db"):
            continue
        h.register_syncdb(entry.name.removesuffix(".db"), pyalpm.SIG_DATABASE_OPTIONAL)

    for syncdb in h.get_syncdbs():
        for pkg in syncdb.pkgcache:
            ret.add(pkg.name)
            for provide in pkg.provides:
                versionless_provide = VERSION_SPEC_SPLITTER_RE.split(provide)[0]
                ret.add(versionless_provide)

    return ret


def get_aur_package_deps(aur_package: str) -> set[str]:
    # pay the toll
    time.sleep(0.2)
    print(aur_package)

    response = requests.get(f"https://aur.archlinux.org/rpc/v5/info?arg[]={urlquote(aur_package)}")
    response.raise_for_status()
    pkg = response.json()["results"][0]

    run_depends = pkg.get("Depends", [])
    make_depends = pkg.get("MakeDepends", [])

    return set(run_depends + make_depends)


def output_base_tasks(f) -> None:
    print("FROM archlinux:multilib-devel", file=f)
    print('RUN useradd -c "Build User" -d /home/builduser -m -s /bin/bash -U builduser', file=f)
    print('RUN echo "builduser ALL = (ALL) NOPASSWD: ALL" > /etc/sudoers.d/builduser', file=f)
    print(f'RUN pacman -Syu --needed --noconfirm {" ".join(sorted(TOP_LEVEL_PACMAN_DEPS))}', file=f)


def output_build_dep(f, name: str) -> None:
    print("#", file=f)
    print(f"RUN mkdir {name} && chown builduser:builduser {name} && sudo -u builduser git clone https://aur.archlinux.org/{name}.git", file=f)
    print(f"RUN cd {name} && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck", file=f)


def output_final_build(f) -> None:
    print("#", file=f)
    print("RUN sudo -u builduser git clone https://gitlab.com/openconnect/openconnect-gui.git", file=f)
    print("RUN cd openconnect-gui && sudo -u builduser x86_64-w64-mingw32-cmake . -DCMAKE_BUILD_TYPE=Debug", file=f)
    print("RUN cd openconnect-gui && sudo -u builduser cmake --build . --config Debug", file=f)


def main() -> None:
    pacman_pkgs = get_pacman_packages_and_provides()

    # start poking the AUR
    pkg_to_aur_deps: dict[str, set[str]] = {}
    aur_queue = list(TOP_LEVEL_AUR_DEPS)
    while aur_queue:
        aur_pkg = aur_queue.pop()
        if aur_pkg in pkg_to_aur_deps:
            # we've already seen this one
            continue

        dep_names = [
            VERSION_SPEC_SPLITTER_RE.split(dep)[0]
            for dep in get_aur_package_deps(aur_pkg)
        ]
        aur_dep_names = {
            dep_name
            for dep_name in dep_names
            if dep_name not in pacman_pkgs
        }

        # solve cycles
        aur_dep_names -= REMOVE_CYCLIC_DEPS.get(aur_pkg, set())
        aur_dep_names |= ADD_BOOTSTRAP_DEPS.get(aur_pkg, set())

        pkg_to_aur_deps[aur_pkg] = aur_dep_names
        aur_queue.extend(aur_dep_names)

    build_order = []
    while pkg_to_aur_deps:
        # anything without a dependency?
        depless = set()
        for (pkg, deps) in pkg_to_aur_deps.items():
            if not deps:
                depless.add(pkg)

        if not depless:
            # print out what remains
            for (pkg, deps) in sorted(pkg_to_aur_deps.items()):
                print(pkg, deps)
            raise ValueError("impasse reached")

        # append them to the build order
        for pkg in sorted(depless):
            print(pkg)
            build_order.append(pkg)

        # remove these packages from the database
        for pkg in depless:
            del pkg_to_aur_deps[pkg]

        # forget these packages as dependencies
        for deps in pkg_to_aur_deps.values():
            for pkg in depless:
                if pkg in deps:
                    deps.remove(pkg)

        # now we hopefully have a few dependency-less packages again...

    # okay, we've got a sequence; output it

    with open("Dockerfile", "w", encoding="utf-8") as f:
        output_base_tasks(f)
        for pkg in build_order:
            output_build_dep(f, pkg)
        output_final_build(f)


if __name__ == "__main__":
    main()
