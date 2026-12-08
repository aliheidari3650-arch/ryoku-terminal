%global debug_package %{nil}

Name:           ryoku-terminal
Version:        1.0.0
Release:        1%{?dist}
Summary:        Ryoku-styled Ghostty terminal configs, Fish/Starship prompt, Fastfetch dossier, and SpaceMono Nerd Font

License:        MIT AND OFL-1.1
URL:            https://github.com/aliheidari3650-arch/ryoku-terminal
BuildArch:      noarch
Source0:        %{name}-%{version}.tar.gz

Requires:       bash
Requires:       python3
Requires:       fontconfig
Recommends:     fish
Recommends:     fastfetch
Recommends:     fzf
Recommends:     eza
Recommends:     bat
Recommends:     zoxide
Recommends:     fd-find
Recommends:     chafa
Recommends:     curl

%description
Complete Ryoku Terminal look and ergonomics packaged for Ghostty and Fedora/Linux:
- Exact Ryoku Dark palette (#141212 background, #e6dccb text, #e2342a accents)
- Seamless draggable titlebar, 100x34 window sizing, German QWERTZ/US/Numpad zoom keybinds
- SpaceMono Nerd Font (Regular, Bold, Italic, BoldItalic)
- Ryoku Torii/力 Fastfetch dossier & portable ryoku-fastfetch wrapper
- Floating-pill lambda Starship prompt & Ryoku Fish shell configuration
- ryoku-terminal-setup helper to apply configs or install missing CLI dependencies

%prep
%setup -q

%build
# Nothing to compile

%install
rm -rf %{buildroot}

install -d %{buildroot}%{_bindir}
install -m 0755 bin/ryoku-fastfetch %{buildroot}%{_bindir}/ryoku-fastfetch
install -m 0755 bin/ryoku-terminal-setup %{buildroot}%{_bindir}/ryoku-terminal-setup

install -d %{buildroot}%{_datadir}/ryoku-terminal/config/ghostty
install -m 0644 config/ghostty/config %{buildroot}%{_datadir}/ryoku-terminal/config/ghostty/config
install -m 0644 config/ghostty/ryoku-colors %{buildroot}%{_datadir}/ryoku-terminal/config/ghostty/ryoku-colors
install -m 0644 config/ghostty/user.conf %{buildroot}%{_datadir}/ryoku-terminal/config/ghostty/user.conf
install -m 0755 config/ghostty/autoscale.py %{buildroot}%{_datadir}/ryoku-terminal/config/ghostty/autoscale.py

install -d %{buildroot}%{_datadir}/ryoku-terminal/config/fastfetch
install -m 0644 config/fastfetch/config.jsonc %{buildroot}%{_datadir}/ryoku-terminal/config/fastfetch/config.jsonc
install -m 0644 config/fastfetch/fastfetch-emblem.png %{buildroot}%{_datadir}/ryoku-terminal/config/fastfetch/fastfetch-emblem.png

install -d %{buildroot}%{_datadir}/ryoku-terminal/config/fish
install -m 0644 config/fish/config.fish %{buildroot}%{_datadir}/ryoku-terminal/config/fish/config.fish
install -m 0644 config/starship.toml %{buildroot}%{_datadir}/ryoku-terminal/config/starship.toml

install -d %{buildroot}%{_datadir}/fonts/ryoku-spacemono-nerd
install -m 0644 fonts/*.ttf %{buildroot}%{_datadir}/fonts/ryoku-spacemono-nerd/
install -m 0644 fonts/OFL.txt %{buildroot}%{_datadir}/fonts/ryoku-spacemono-nerd/OFL.txt

%post
fc-cache -f %{_datadir}/fonts/ryoku-spacemono-nerd >/dev/null 2>&1 || true

target_users=""
if [ -n "${SUDO_USER:-}" ] && [ "${SUDO_USER}" != "root" ]; then
  target_users="${SUDO_USER}"
elif [ -n "${PKEXEC_UID:-}" ] && [ "${PKEXEC_UID}" -ge 1000 ] 2>/dev/null; then
  u="$(getent passwd "${PKEXEC_UID}" | cut -d: -f1 || true)"
  [ -n "$u" ] && target_users="$u"
fi

if [ -z "$target_users" ]; then
  target_users="$(awk -F: '$3 >= 1000 && $3 < 65534 && $6 ~ "^/home/" { print $1 }' /etc/passwd 2>/dev/null || true)"
fi

for u in $target_users; do
  %{_bindir}/ryoku-terminal-setup --quiet --user "$u" || true
done

echo "ryoku-terminal installed. Run 'ryoku-terminal-setup --install-deps' if you still need ghostty/starship/fish/fastfetch."

%postun
fc-cache -f >/dev/null 2>&1 || true

%files
%license fonts/OFL.txt
%{_bindir}/ryoku-fastfetch
%{_bindir}/ryoku-terminal-setup
%{_datadir}/ryoku-terminal/
%{_datadir}/fonts/ryoku-spacemono-nerd/

%changelog
* Tue Dec 08 2026 aliheidari3650-arch <340947497+aliheidari3650-arch@users.noreply.github.com> - 1.0.0-1
- Initial RPM package for Ryoku Ghostty Terminal setup
