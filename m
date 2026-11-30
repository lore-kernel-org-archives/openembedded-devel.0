Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28708.1796028408145310212
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o3KL8IUv;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1386003b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028407; x=1796633207; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/eo6Gxk9zHXEX6gTlSfRPF2PQhvDwdPuOuSjPAfevw=;
        b=o3KL8IUvPVya7WnZeaP0Z37kVPnPGAv2/da5skrS0Fh4zp4/7p8Tu+MMP3subF0a9i
         uaEWZpcL8FfghengVzpxJEZhSPYb9TFloZJ8fEdGaupf2ssD84nJ7qzK/10gnYvwbgL2
         aMdcXq72SY9LUjWczWiAviNYT0WkqFVW+gFXx9gF631H0lKEoCKbn6Skeyc30CjEkSR0
         Y9Bpnn0cmh0B25MT/9IaS2qrHpmLWXFMoJrveCEfEchApQl8a17Y3I8mDKeb/j+g/idX
         KizpHSDRruLK+NJZhBMMl65qgH/GDaE0iG00srsT3UVlKAyqTpt1xnuplj8ITHdaAqA3
         j0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028407; x=1796633207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/eo6Gxk9zHXEX6gTlSfRPF2PQhvDwdPuOuSjPAfevw=;
        b=xB3tZLi3UUek90XgC4ZhRv5045GIMVWwT2YrneYtE/8KveIZxt2Qt8v0AkLG4R89NC
         wyhFivfY1Cax3OQyiHu4IcD8vpKG+lwSfXZNDocrbmtjqTvKwEfBmF5osmMSv93ADYLA
         P/P06cjnpBdcNlmQRvkoyV9kl5JSVf1/HERyD+gu1d888S51fcqYwabRAumo57uvLzLL
         pIAQThLqeCR0EzFT6S7Am+fFzL1el6XQylEkFmA+BzR2gGPknMhnib5S929Ymzb2RB88
         6f4daHV0k00GIf8eDKsJeSywhLqVaHKDgWkJspAJsLIPQVWbs0/dpKIxPbiIO/r9GfoH
         SJuA==
X-Gm-Message-State: APuU4Z/75oHwn+MBVHch0NZ0ckyZp4waP+K39I84JMqYVZyyzmLTRBnf
	rDlrEWVU9uGU9CI6gU8xB6oZvaaE/PuJIYS7B6ABQ1yuN10pPfjHFuXn4PoeZMih
X-Gm-Gg: AZFdTZfM0z6AMldHivygPK414JY5og0ylgtkkLTgIY6xqiBrjW/oIJ7gGK20PfRVcBy
	v991NCtdKQl0iuiMXbZXL364kZDA6mx04xmTFv0z78XBl1lVyhMQIPCuDjWPz6A/QsLeP/HrrOR
	gfO2cW5FrLFRGdKSlpymfvCUIA1SJlxAxv1wRwV3+E6/GbHCWiX97m7CbVxqhKz+kGwQFZQ+zFt
	3UjTrgLWVhujjeGw8cmqWjDtyyo4OzzWKCfSjwyW40X2u9PLKAO+jZT5RQ5gWLe/FcW+1RUBkQj
	l9ux5vR5OUv2b5u9ZR5JOaFDdRtykoouTwXRBeAB5eKqoV+G1nz1yEo1DcihhtujhQRP1lpEuTp
	fgmokn2BE/dxiIxPWxj+Dnqi4CS7u0oKkYN/b3bNgC0aND4dpokOT05aQRuTRxyuZ3fh2kYjqo0
	9OtB3n+NXrvz7xv+EOTG8jXQBw9mp9Udv/rwQ57IpuBRaeSr+TpEsg0qbaN/TPppKf28r3YfrE/
	W/UMei4YZ0JxPmas1KUw7YZKYOg+hn1wOfsjCj7YiLk0JFgmPRNiIqSUKpYfZHte3VUw1QrAr1c
	22lWizG0q8pydegT2/xCt/cQE6qskRi+s4IMxX6/F9++9Xt6PFZKn1jmjMdVSkeWYm5IDwTAnL1
	rGIF5hbcMvbPCz1Ra0iasb3YtiEiwuEf3JyutwS9Vqbaf9wdQAc7eBFokDhh3k4Cp/u7tSMUEFT
	5ksPsQiaoA5ox+FLqDn1s2hEqJWVOmB9Audyl7TFAKUsb/iVplH/bsg8RT6Hxu1b+zy4ShPjyXd
	iLBoTsfwbiqbOzTIjnifLEQvTr0T3uphQRK/d9PVJmC1wZr/xbC7Ov28rpDBgSXi3WyT9PdpgBX
	ANhW
X-Received: by 2002:a05:6a00:1ace:b0:8b5:d6be:3ded with SMTP id d2e1a72fcca58-8c87b9cf672mr33616736b3a.10.1796028407112;
        Mon, 30 Nov 2026 00:46:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 00/72] Upgrades, tip updates, removals and build fixes
Date: Mon, 30 Nov 2026 00:45:31 -0800
Message-ID: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:46:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133437
Content-Type: text/plain; charset="utf-8"

Version check fixes, fetch moves, point releases and git tip updates,
plus larger upgrades and build fixes.

Security fix: librelp 1.14.0 checks the TLS peer certificate against the
configured CA (CVE-2026-132888; any certificate was accepted before).

Removals: ttf-droid (Android replaced the Droid fonts with Noto),
ctapi-common (retired by Fedora in 2015, nothing depends on it), and
edid-decode, which upstream folded into v4l-utils; v4l-utils now
packages it.

Larger changes:
- ripgrep 16.0.0, gnulib 202607, breakpad 2026.07.24, trace-cmd 3.4,
  magic-enum 0.10.0, sdbus-c++ 2.4.0, include-what-you-use 0.27
- minio: build the server from the community-maintained PGSTY silo fork
  (minio/minio is archived) and add minio-client from pgsty/mc
- vulkan-cts 1.4.7.1, built for deqp-vk only (deqp-vksc now fetches its
  dependencies at build time)
- influxdb 1.13.2 on a new libflux recipe (the Rust Flux core)
- hunspell-dictionaries: latest tip, per-dictionary licenses reviewed
- qad: fetch the vendored submodules as pinned git entries, not gitsm
- syzkaller: latest tip; fix check-syzos with a cross objdump (arm64)

Fixes: rasdaemon leaves no empty /usr/lib without usrmerge, coremark-pro
parallel make races, Go recipes extract every licensed module so
do_populate_lic works on all arches (minio, influxdb).

Khem Raj (72):
  libperfetto-c: Add upstream version check
  ttf-lklug: Use the upstream tarball date as the version
  ttf-noto-emoji: upgrade 2.051 -> 2.057
  ttf-droid: Remove the recipe
  ctapi-common: Remove the recipe
  proj: Fetch from GitHub releases
  geos: Fetch from GitHub releases
  bpftool-native: upgrade 7.3.5 -> 7.3.6
  libmikmod: upgrade 3.3.16 -> 3.3.17
  pdfio: upgrade 1.6.6 -> 1.6.7
  gphoto2: Fix upstream version check
  libmxml: upgrade 4.0.6 -> 4.0.7
  libtorrent: upgrade 0.16.28 -> 0.16.29
  rtorrent: upgrade 0.16.28 -> 0.16.29
  libtsm: upgrade 4.8.0 -> 4.8.1
  pstack: upgrade 2.19.1 -> 2.19.2
  rasdaemon: upgrade 1.0.0 -> 1.0.1
  smarty: upgrade 5.9.0 -> 5.9.1
  spirv-shader-generator: upgrade 1.4.328.1 -> 1.4.363.0
  valkey: upgrade 9.2.0 -> 9.2.1
  tesseract: upgrade 5.5.4 -> 5.5.5
  lemon: upgrade 3.53.4 -> 3.54.1
  ace-cloud-editor: Update to latest tip on master
  blktests: Update to latest tip on master
  cppgenerate: Update to latest tip on master
  firmwared: Update to latest tip on master
  icyque: Update to latest tip on master
  idevicerestore: Update to latest tip on master
  kconfig-frontends: Update to latest tip on 4.11.x
  linux-serial-test: Update to latest tip on master
  lvgl-demo-fb: Update to latest tip on release/v9.6
  mce-test: Update to latest tip on master
  nlohmann-fifo: Update to latest tip on master
  parallel-deqp-runner: Update to latest tip on master
  pty-forward-native: Update to latest tip on master
  reboot-mode: Update to latest tip on master
  serialcheck: Update to latest tip on master
  socketcand: Update to latest tip on master
  ssd1306: Update to latest tip on master
  s-suite: Update to latest tip on master
  ttf-google-fira: Update to latest tip on main
  usbids: Upgrade to 2026.11.25
  yavta: Update to latest tip on master
  ttf-sazanami: Upgrade to 20061016
  fastfetch: Upgrade 2.71.0 -> 2.72.0
  librelp: Upgrade 1.13 -> 1.14.0
  magic-enum: Upgrade 0.9.8 -> 0.10.0
  sdbus-c++: Upgrade 2.3.1 -> 2.4.0
  sdbus-c++-tools: Upgrade 2.3.1 -> 2.4.0
  trace-cmd: Upgrade 3.1.5 -> 3.4
  include-what-you-use: Upgrade 0.26 -> 0.27
  kmsxx: Update to latest tip on master
  libbacktrace: Update to latest tip on master
  libubox: Update to latest tip on master
  luajit: Update to latest tip on v2.1
  spdm-emu: Update to latest tip on main
  usbmuxd: Update to latest tip on master
  ttf-mplus: Update to latest tip on master
  qad: Update to latest tip on main
  ripgrep: Upgrade 15.2.0 -> 16.0.0
  syzkaller: Update to latest tip on master
  gnulib: Upgrade 202601 -> 202607
  breakpad: Upgrade 2024.02.16 -> 2026.07.24
  edid-decode: Remove in favor of the copy in v4l-utils
  minio: Build the server from the PGSTY silo fork
  minio-client: Add recipe
  vulkan-cts: upgrade 1.4.5.2 -> 1.4.7.1
  rasdaemon: Do not leave an empty /usr/lib without usrmerge
  coremark-pro: Fix races in parallel builds
  libflux: Add recipe
  influxdb: upgrade 1.8.10 -> 1.13.2
  hunspell-dictionaries: Update to latest tip on main

 meta-oe/conf/layer.conf                       |     1 -
 .../recipes-multimedia/kmsxx/kmsxx_git.bb     |     4 +-
 ...{rasdaemon_1.0.0.bb =3D> rasdaemon_1.0.1.bb} |     9 +-
 .../0002-Fix-races-in-parallel-builds.patch   |   152 +
 .../coremark-pro/coremark-pro_git.bb          |     4 +-
 .../recipes-benchmark/s-suite/s-suite_git.bb  |     2 +-
 .../recipes-bsp/firmwared/firmwared_git.bb    |     2 +-
 ...rrent_0.16.28.bb =3D> libtorrent_0.16.29.bb} |     2 +-
 ...torrent_0.16.28.bb =3D> rtorrent_0.16.29.bb} |     2 +-
 .../usbmuxd/usbmuxd_git.bb                    |     5 +-
 .../packagegroups/packagegroup-meta-oe.bb     |     6 -
 ...ools_2.3.1.bb =3D> sdbus-c++-tools_2.4.0.bb} |     2 +-
 ...er-timeout-for-the-large-argument-me.patch |    40 -
 ...measured-timeout-bound-in-timeout-te.patch |    52 -
 ...{sdbus-c++_2.3.1.bb =3D> sdbus-c++_2.4.0.bb} |     4 +-
 .../recipes-dbs/influxdb/influxdb-go-mods.inc |   959 +-
 .../influxdb/influxdb-licenses.inc            |   223 +-
 ...1.2-xxhash-to-fix-build-with-go-1.17.patch |    39 -
 ...e-for-mips-ispeed-ospeed-termios-abs.patch |    31 -
 ...{influxdb_1.8.10.bb =3D> influxdb_1.13.2.bb} |    40 +-
 .../recipes-dbs/influxdb/libflux-crates.inc   |   382 +
 .../recipes-dbs/influxdb/libflux_0.200.0.bb   |    40 +
 ...ove-CreateModule-out-of-line-to-fix-.patch |    40 +-
 .../breakpad/0003-Dont-include-stab.h.patch   |    46 +-
 ...d_2024.02.16.bb =3D> breakpad_2026.07.24.bb} |    20 +-
 .../0001-allow-build-with-cmake-4.patch       |    43 -
 .../cppgenerate/cppgenerate_0.3.bb            |     5 +-
 ...e_0.26.bb =3D> include-what-you-use_0.27.bb} |     4 +-
 ...frontends-exits-before-writing-into-.patch |    32 -
 .../kconfig-frontends_4.11.0.1.bb             |     3 +-
 .../{lemon_3.53.4.bb =3D> lemon_3.54.1.bb}      |     4 +-
 ...e-generated-pkg-config-file-from-the.patch |    59 +
 .../recipes-devtools/libubox/libubox_git.bb   |     3 +-
 meta-oe/recipes-devtools/luajit/luajit_git.bb |     2 +-
 ...Upgrade-to-latest-from-Catch-v1.12.2.patch | 22371 ----------------
 ...atch.hpp-Define-SIGSTKSZ-as-constant.patch |    41 -
 .../nlohmann-fifo/nlohmann-fifo_git.bb        |    10 +-
 .../perfetto/libperfetto-c_59.1.bb            |     3 +
 .../{pstack_2.19.1.bb =3D> pstack_2.19.2.bb}    |     2 +-
 .../serialcheck/serialcheck_1.0.0.bb          |     2 +-
 .../recipes-devtools/ssd1306/ssd1306_git.bb   |     2 +-
 .../libbacktrace/libbacktrace_git.bb          |     2 +-
 ...gic-enum_0.9.8.bb =3D> magic-enum_0.10.0.bb} |     5 +-
 .../minio/minio-client-go-mods.inc            |   114 +
 .../minio/minio-client-licenses.inc           |   119 +
 .../minio/minio-client_2026-11-12.bb          |    52 +
 .../recipes-extended/minio/minio-go-mods.inc  |   274 +
 .../recipes-extended/minio/minio-licenses.inc |   284 +
 .../recipes-extended/minio/minio/modules.txt  |   208 -
 .../minio/minio_2026-11-12.bb                 |    67 +
 meta-oe/recipes-extended/minio/minio_git.bb   |   173 -
 meta-oe/recipes-extended/minio/src_uri.inc    |   509 -
 ...Fix-warnings-found-by-clang-compiler.patch |    53 -
 ...0001-fix-compilation-with-glibc-2.43.patch |    30 -
 meta-oe/recipes-extended/qad/qad_git.bb       |    20 +-
 .../ripgrep/ripgrep-crates.inc                |   158 +-
 .../{ripgrep_15.2.0.bb =3D> ripgrep_16.0.0.bb}  |     2 +-
 .../{librelp_1.13.bb =3D> librelp_1.14.0.bb}    |     2 +-
 .../socketcan/socketcand_git.bb               |     2 +-
 .../{valkey_9.2.0.bb =3D> valkey_9.2.1.bb}      |     2 +-
 .../gphoto2/gphoto2_2.5.32.bb                 |     2 +-
 .../{libtsm_4.8.0.bb =3D> libtsm_4.8.1.bb}      |     2 +-
 .../lvgl/lvgl-demo-fb_9.6.0.bb                |     2 +-
 .../parallel-deqp-runner_git.bb               |     2 +-
 ...bb =3D> spirv-shader-generator_1.4.363.0.bb} |     2 +-
 ...{tesseract_5.5.4.bb =3D> tesseract_5.5.5.bb} |     2 +-
 .../ttf-fonts/ttf-droid_git.bb                |    30 -
 .../ttf-fonts/ttf-google-fira.bb              |    20 +-
 ...90803cvs.fc24.bb =3D> ttf-lklug_20090803.bb} |     0
 .../ttf-fonts/ttf-mplus_git.bb                |     7 +-
 ...emoji_2.051.bb =3D> ttf-noto-emoji_2.057.bb} |    16 +-
 ...i_20040629.bb =3D> ttf-sazanami_20061016.bb} |     6 +-
 .../vk-gl-cts/vulkan-cts-sources.inc          |    21 +-
 ...n-cts_1.4.5.2.bb =3D> vulkan-cts_1.4.7.1.bb} |     9 +-
 meta-oe/recipes-kernel/blktests/blktests.bb   |     2 +-
 ...ative_7.3.5.bb =3D> bpftool-native_7.3.6.bb} |     2 +-
 ...LFS64-interfaces-off64_t-and-lseek64.patch |  1136 -
 .../0002-Drop-using-_LARGEFILE64_SOURCE.patch |   145 -
 .../{trace-cmd_3.1.5.bb =3D> trace-cmd_3.4.bb}  |     4 +-
 ...ibmikmod_3.3.16.bb =3D> libmikmod_3.3.17.bb} |     2 +-
 .../v4l2apps/v4l-utils_1.32.0.bb              |    11 +-
 .../recipes-multimedia/v4l2apps/yavta_git.bb  |     6 +-
 .../recipes-navigation/geos/geos_3.15.1.bb    |     8 +-
 meta-oe/recipes-navigation/proj/proj_9.9.0.bb |     7 +-
 .../pdfio/{pdfio_1.6.6.bb =3D> pdfio_1.6.7.bb}  |     2 +-
 .../recipes-security/spdm-emu/spdm-emu_git.bb |     2 +-
 .../ace-cloud-editor/ace-cloud-editor_git.bb  |     2 +-
 .../ctapi-common/ctapi-common_1.1-14.bb       |    24 -
 .../edid-decode/edid-decode_git.bb            |    23 -
 ...astfetch_2.71.0.bb =3D> fastfetch_2.72.0.bb} |     2 +-
 .../{gnulib_202601.bb =3D> gnulib_202607.bb}    |     2 +-
 .../hunspell/hunspell-dictionaries.bb         |   183 +-
 .../idevicerestore/idevicerestore_git.bb      |     2 +-
 .../{libmxml_4.0.6.bb =3D> libmxml_4.0.7.bb}    |     2 +-
 ...e.py-scov_merge.py-switch-to-python3.patch |   110 -
 ...ltp-pan-fix-wait_handler-declaration.patch |    47 -
 .../recipes-support/mcelog/mce-test_git.bb    |     4 +-
 meta-oe/recipes-support/pidgin/icyque_git.bb  |     2 +-
 .../reboot-mode/reboot-mode_git.bb            |     2 +-
 .../serial-utils/pty-forward-native.bb        |     7 +-
 .../{smarty_5.9.0.bb =3D> smarty_5.9.1.bb}      |     2 +-
 ...ids_2025.12.13.bb =3D> usbids_2026.11.25.bb} |     2 +-
 .../linux-serial-test_git.bb                  |     2 +-
 .../syzkaller/syzkaller-go-mods.inc           |   125 +-
 .../syzkaller/syzkaller-licenses.inc          |   141 +-
 ...-syzos.sh-Use-OBJDUMP-when-it-is-set.patch |    36 +
 .../recipes-test/syzkaller/syzkaller_git.bb   |    28 +-
 107 files changed, 3245 insertions(+), 25720 deletions(-)
 rename meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/{rasda=
emon_1.0.0.bb =3D> rasdaemon_1.0.1.bb} (91%)
 create mode 100644 meta-oe/recipes-benchmark/coremark-pro/coremark-pro/000=
2-Fix-races-in-parallel-builds.patch
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.28.bb =3D>=
 libtorrent_0.16.29.bb} (93%)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.28.bb =3D> rto=
rrent_0.16.29.bb} (89%)
 rename meta-oe/recipes-core/sdbus-c++/{sdbus-c++-tools_2.3.1.bb =3D> sdbus=
-c++-tools_2.4.0.bb} (89%)
 delete mode 100644 meta-oe/recipes-core/sdbus-c++/sdbus-c++/0002-tests-Use=
-a-longer-timeout-for-the-large-argument-me.patch
 delete mode 100644 meta-oe/recipes-core/sdbus-c++/sdbus-c++/0003-tests-Rel=
ax-the-measured-timeout-bound-in-timeout-te.patch
 rename meta-oe/recipes-core/sdbus-c++/{sdbus-c++_2.3.1.bb =3D> sdbus-c++_2=
.4.0.bb} (90%)
 delete mode 100644 meta-oe/recipes-dbs/influxdb/influxdb/0001-Use-v2.1.2-x=
xhash-to-fix-build-with-go-1.17.patch
 delete mode 100644 meta-oe/recipes-dbs/influxdb/influxdb/0001-patch-term-m=
odule-for-mips-ispeed-ospeed-termios-abs.patch
 rename meta-oe/recipes-dbs/influxdb/{influxdb_1.8.10.bb =3D> influxdb_1.13=
.2.bb} (57%)
 create mode 100644 meta-oe/recipes-dbs/influxdb/libflux-crates.inc
 create mode 100644 meta-oe/recipes-dbs/influxdb/libflux_0.200.0.bb
 rename meta-oe/recipes-devtools/breakpad/{breakpad_2024.02.16.bb =3D> brea=
kpad_2026.07.24.bb} (89%)
 delete mode 100644 meta-oe/recipes-devtools/cppgenerate/cppgenerate/0001-a=
llow-build-with-cmake-4.patch
 rename meta-oe/recipes-devtools/include-what-you-use/{include-what-you-use=
_0.26.bb =3D> include-what-you-use_0.27.bb} (89%)
 delete mode 100644 meta-oe/recipes-devtools/kconfig-frontends/files/0001-M=
akefile-ensure-frontends-exits-before-writing-into-.patch
 rename meta-oe/recipes-devtools/lemon/{lemon_3.53.4.bb =3D> lemon_3.54.1.b=
b} (90%)
 create mode 100644 meta-oe/recipes-devtools/libubox/libubox/0004-cmake-Ins=
tall-the-generated-pkg-config-file-from-the.patch
 delete mode 100644 meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo/00=
01-catch.hpp-Upgrade-to-latest-from-Catch-v1.12.2.patch
 delete mode 100644 meta-oe/recipes-devtools/nlohmann-fifo/nlohmann-fifo/00=
02-catch.hpp-Define-SIGSTKSZ-as-constant.patch
 rename meta-oe/recipes-devtools/pstack/{pstack_2.19.1.bb =3D> pstack_2.19.=
2.bb} (83%)
 rename meta-oe/recipes-extended/magic-enum/{magic-enum_0.9.8.bb =3D> magic=
-enum_0.10.0.bb} (87%)
 create mode 100644 meta-oe/recipes-extended/minio/minio-client-go-mods.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-client-licenses.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-client_2026-11-12.=
bb
 create mode 100644 meta-oe/recipes-extended/minio/minio-go-mods.inc
 create mode 100644 meta-oe/recipes-extended/minio/minio-licenses.inc
 delete mode 100644 meta-oe/recipes-extended/minio/minio/modules.txt
 create mode 100644 meta-oe/recipes-extended/minio/minio_2026-11-12.bb
 delete mode 100644 meta-oe/recipes-extended/minio/minio_git.bb
 delete mode 100644 meta-oe/recipes-extended/minio/src_uri.inc
 delete mode 100644 meta-oe/recipes-extended/qad/qad/0001-Fix-warnings-foun=
d-by-clang-compiler.patch
 delete mode 100644 meta-oe/recipes-extended/qad/qad/0001-fix-compilation-w=
ith-glibc-2.43.patch
 rename meta-oe/recipes-extended/ripgrep/{ripgrep_15.2.0.bb =3D> ripgrep_16=
.0.0.bb} (87%)
 rename meta-oe/recipes-extended/rsyslog/{librelp_1.13.bb =3D> librelp_1.14=
.0.bb} (98%)
 rename meta-oe/recipes-extended/valkey/{valkey_9.2.0.bb =3D> valkey_9.2.1.=
bb} (98%)
 rename meta-oe/recipes-graphics/libtsm/{libtsm_4.8.0.bb =3D> libtsm_4.8.1.=
bb} (95%)
 rename meta-oe/recipes-graphics/spir/{spirv-shader-generator_1.4.328.1.bb =
=3D> spirv-shader-generator_1.4.363.0.bb} (90%)
 rename meta-oe/recipes-graphics/tesseract/{tesseract_5.5.4.bb =3D> tessera=
ct_5.5.5.bb} (91%)
 delete mode 100644 meta-oe/recipes-graphics/ttf-fonts/ttf-droid_git.bb
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-lklug_0.6-14.20090803cvs.fc=
24.bb =3D> ttf-lklug_20090803.bb} (100%)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-noto-emoji_2.051.bb =3D> tt=
f-noto-emoji_2.057.bb} (62%)
 rename meta-oe/recipes-graphics/ttf-fonts/{ttf-sazanami_20040629.bb =3D> t=
tf-sazanami_20061016.bb} (86%)
 rename meta-oe/recipes-graphics/vk-gl-cts/{vulkan-cts_1.4.5.2.bb =3D> vulk=
an-cts_1.4.7.1.bb} (54%)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.5.bb =3D> bpftoo=
l-native_7.3.6.bb} (92%)
 delete mode 100644 meta-oe/recipes-kernel/trace-cmd/files/0001-Replace-LFS=
64-interfaces-off64_t-and-lseek64.patch
 delete mode 100644 meta-oe/recipes-kernel/trace-cmd/files/0002-Drop-using-=
_LARGEFILE64_SOURCE.patch
 rename meta-oe/recipes-kernel/trace-cmd/{trace-cmd_3.1.5.bb =3D> trace-cmd=
_3.4.bb} (85%)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.16.bb =3D> libmikm=
od_3.3.17.bb} (90%)
 rename meta-oe/recipes-printing/pdfio/{pdfio_1.6.6.bb =3D> pdfio_1.6.7.bb}=
 (90%)
 delete mode 100644 meta-oe/recipes-support/ctapi-common/ctapi-common_1.1-1=
4.bb
 delete mode 100644 meta-oe/recipes-support/edid-decode/edid-decode_git.bb
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.71.0.bb =3D> fastfet=
ch_2.72.0.bb} (98%)
 rename meta-oe/recipes-support/gnulib/{gnulib_202601.bb =3D> gnulib_202607=
.bb} (96%)
 rename meta-oe/recipes-support/libmxml/{libmxml_4.0.6.bb =3D> libmxml_4.0.=
7.bb} (95%)
 delete mode 100644 meta-oe/recipes-support/mcelog/mce-test/0001-gcov_merge=
.py-scov_merge.py-switch-to-python3.patch
 delete mode 100644 meta-oe/recipes-support/mcelog/mce-test/0001-ltp-pan-fi=
x-wait_handler-declaration.patch
 rename meta-oe/recipes-support/smarty/{smarty_5.9.0.bb =3D> smarty_5.9.1.b=
b} (95%)
 rename meta-oe/recipes-support/usbids/{usbids_2025.12.13.bb =3D> usbids_20=
26.11.25.bb} (91%)
 create mode 100644 meta-oe/recipes-test/syzkaller/syzkaller/0001-tools-che=
ck-syzos.sh-Use-OBJDUMP-when-it-is-set.patch

