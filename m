Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28755.1796028506897465705
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xCRQU/fY;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3036504eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028506; x=1796633306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Prt69mMlRG1z+yhun8dbNg9b4dcBcyhovci00jEOiRw=;
        b=xCRQU/fYF+qQaPlm3OvPva+Upu+rG1eHUAdEN8XRJc/YorlgRWPxUFFEejMByeEZk0
         PYxQBG6P4dQAnpWft34b8tIerB6mp5vy6lk2NirWRtppoBEV4Sv/gIhRajQeDyvRW+DX
         V6PU3FJgo9vz8X5+CGdogj2AIi+pVi8gBkcV5DaVcS7mzXxcLge/vtJ4ru46wogIA9Rv
         L0Ij30J7Fr/ygUcRQYaX2zFSo+E5FiKxX0yTnKPIw4p2Ht21PhoNLL8/hMfN7NNoTgnz
         x8tW/+jx9lT78pOsYO3HKAhZB1CK3mC8be7Y5x8Xwz68aEawahw6UKb96gby/n+ox/I8
         Nfvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028506; x=1796633306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Prt69mMlRG1z+yhun8dbNg9b4dcBcyhovci00jEOiRw=;
        b=jCK3tfaisO1aBaplMvbs+xBbW6fdVFapfzebOr1IcIGwmz/YARapx1TcU7DVq46Rfz
         ko26MI0RKSsJHBJdW5Sae621AZYvRKWCNLBnjNEgwGHKBIjaT9FXVCgeOroJttCPAZPr
         uLD/XNre972BENwhEd2o6CF3QMPxmrzWtvAva+pmzu4SA32nQCDeQLvCxf1OjWRj6xns
         VHKniIW30mK9Q5zJZPLa1LoXs9m437NGxKDvOn0FYHIlDv0zhalcU4JlgD190iFMI3L/
         n5x2qT333f4Wgo3QqoWFvMAd5ejVDkwdulgV5GIvkYo14OCVNnNMwWzf7VGj5L9jRfkk
         Wn0Q==
X-Gm-Message-State: APuU4Z8ao5/lhN6m6bnTePMtwwsGgZY4xIfjH+807qcxEGvQXAuCEqLu
	zzftjUV6uQwj3ehi6XYwyJiaYuP1sI1FzXM8gUWqfzhO/4ztdPSNsF2O9FR2bJ2M
X-Gm-Gg: AZFdTZcZBke5DwtY9w3ZhlOuJoz0w26LcFy+1DrVVsxrVe3jkJ6yznldLqitkHBV9Rb
	INsmKuryf+VjdKyOWw1PMYTtig2vVC65+8A0KUZErlK4TWOFBnUowlgxB73nOHslpTKvoxsOa7i
	D9NcmBz3AlxvgGLWc26RU/xf8OzonDZvI0zV9zHXagphV8HdalXnYOkAJGnWUeXUogrTkXR46jZ
	vcIVZ+8rK+X88ojjiOhwzTZ8O6ece5V25HXwz4FzigcceMuCGZPtMiO+Dhk5RVDj9pNfoAomf/J
	Kg6vVnCsFdtvOoEssSOpdI5um+jB1IP7HdPWq+WRCUb6z3SOZ9uIIX6OG7hvKvfmmqj7FR0Kfxn
	/HkfQ0Yc1q/e0z5BdN2oHo9VhMuioMuEze+Gv0epb05x31CHRnwbU3i3h94DpVWbzXbPpAwxRMy
	KMZlwGVOsquDZOpLaknRgTTahosRKiQkEsn/1Yf2jdkXJeoVuVid24VCVngPV6+r1O7IyNoq5mm
	v7rxc7isxM/IkwranOn8l3qvje9/rNEbU8tOa2538fqLJmnV9aHB/+5XHid9x4s0qiV/Xr62UPs
	z1JykmX0JBULOqt/vrb8BTZEhTwVg+mTou0Ssd6CmAIG6K4dkGbWMqS0WycEXT09iWMptL7grEZ
	3Pvlse4hwc8FGpMgdq0cspFnzLm96MLDd+nQPNawYCiw4foUg46RNhqMbe6cGqCg9tQjMv6IHUI
	E0D9Raira4pacDaShCWTr0d68EAGlUzbyi6+BVVimhV3YFP1t1QtI2oiHWtqFOTj0KEx7fLFM9f
	b7d3ON62iCpj8eb0PJBwqwvVxQpPVfeSGirA2DaW2J4o0kzZn+SjvvIKG8J73U5XqlCqqecJ8Nh
	6rTG
X-Received: by 2002:a05:693c:60d4:b0:360:5f7e:2eb9 with SMTP id 5a478bee46e88-3857111f65amr35723127eec.32.1796028506071;
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 00/22] Upgrades, new recipes and build fixes
Date: Mon, 30 Nov 2026 00:47:59 -0800
Message-ID: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133510
Content-Type: text/plain; charset="utf-8"

Point upgrades and git tip updates, plus:

- hotdoc 0.18.3: upstream moved to meson-python; the default theme's
  npm dependencies are fetched as pinned tarballs and compiled with
  lessc, and the bundled JavaScript licenses are listed. Adds
  python3-feedgen, a new runtime dependency.
- python3-snappy 0.7.3 is now pure Python on top of the new
  python3-cramjam (Rust/maturin) recipe.
- python3-pyruvate 1.6.1, python3-msgspec 0.23.0, python3-uvicorn
  0.55.0, python3-eth-keyfile 0.10.0 (adds python3-py-ecc)
- python3-intervals is removed in favor of python3-portion, the renamed
  project.
- python3-kivy: fix the build with Cython 3.3 (also builds with 3.2).

Not in this series: the flit_core 4 fixes (Tim Orling's series on the
list), and the python3-marshmallow 4.4.0 / python3-sqlalchemy 2.1.9
upgrades, which need flit-core 4 and Cython 3.3 in oe-core first.

Khem Raj (22):
  python3-discovery: upgrade 1.9.7 -> 1.9.8
  python3-filelock: upgrade 4.3.1 -> 4.3.2
  python3-imgtool: upgrade 2.5.0 -> 2.5.1
  python3-pikepdf: upgrade 10.18.2 -> 10.18.3
  python3-platformdirs: upgrade 4.14.8 -> 4.14.9
  python3-texttable: upgrade 1.7.3 -> 1.7.4
  python3-tox: upgrade 4.67.16 -> 4.67.17
  python3-virtualenv: upgrade 21.15.13 -> 21.15.14
  gyp: Update to latest tip on master
  python3-msgspec: Upgrade 0.22.0 -> 0.23.0
  python3-uvicorn: Upgrade 0.54.0 -> 0.55.0
  python3-py-ecc: Add recipe
  python3-eth-keyfile: Upgrade 0.8.0 -> 0.10.0
  python3-behave: Update to latest tip on main
  python3-pyruvate: Upgrade 1.2.1 -> 1.6.1
  python3-intervals: Remove in favor of python3-portion
  python3-kivy: Fix build with Cython 3.3
  python3-feedgen: Add recipe
  hotdoc: upgrade 0.17.4 -> 0.18.3
  python3-cramjam: Add recipe
  python3-snappy: upgrade 0.6.1 -> 0.7.3
  packagegroup-meta-python: Add python3-cramjam and python3-feedgen

 .../ptest-packagelists-meta-python.inc        |   1 -
 .../packagegroups/packagegroup-meta-python.bb |   7 +-
 meta-python/recipes-devtools/gyp/gyp_git.bb   |   2 +-
 ...comment_scanner-Run-flex-with-noline.patch |  28 ++
 ...ment_scanner-fix-function-prototypes.patch |  32 --
 ...y-backports-dependency-on-sufficient.patch |  72 ---
 ...-via-depfile-instead-of-depend_files.patch | 120 +++++
 .../hotdoc/0003-CMake-4-compatibility.patch   |  44 --
 ...e-flex-with-noline-option-to-prevent.patch |  39 --
 .../recipes-devtools/hotdoc/hotdoc_0.17.4.bb  |  28 --
 .../recipes-devtools/hotdoc/hotdoc_0.18.3.bb  |  79 +++
 .../python/python3-behave_1.4.0.bb            |   2 +-
 .../python/python3-cramjam-crates.inc         | 258 ++++++++++
 .../python/python3-cramjam_2.14.0.bb          |  22 +
 ...ry_1.9.7.bb =3D> python3-discovery_1.9.8.bb} |   2 +-
 .../python/python3-eth-keyfile_0.10.0.bb      |  19 +
 .../python/python3-eth-keyfile_0.8.0.bb       |  17 -
 .../python/python3-feedgen_1.0.0.bb           |  16 +
 ...ock_4.3.1.bb =3D> python3-filelock_4.3.2.bb} |   2 +-
 ...tool_2.5.0.bb =3D> python3-imgtool_2.5.1.bb} |   2 +-
 .../python/python3-intervals_1.10.0.bb        |  20 -
 ...tions-Drop-the-Python-2-branch-in-Re.patch |  34 ++
 .../python/python3-kivy_2.3.2.bb              |   1 +
 ...ec_0.22.0.bb =3D> python3-msgspec_0.23.0.bb} |   2 +-
 ..._10.18.2.bb =3D> python3-pikepdf_10.18.3.bb} |   2 +-
 ...14.8.bb =3D> python3-platformdirs_4.14.9.bb} |   2 +-
 .../python/python3-py-ecc_8.0.0.bb            |  14 +
 .../python/python3-pyruvate-crates.inc        | 470 +++++++++++-------
 ...-targets-for-stat.st_dev-definitions.patch |  47 --
 ...-Define-consts-for-rv32-architecture.patch |  26 -
 ...-musl-Define-O_LARGEFILE-for-riscv32.patch |  21 -
 ...Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch |  99 ----
 ...efine-SOCK_SEQPACKET-in-common-place.patch |  92 ----
 ...GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch | 140 ------
 ...ine-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch |  35 --
 .../python/python3-pyruvate_1.2.1.bb          |  48 --
 .../python/python3-pyruvate_1.6.1.bb          |  30 ++
 ...nappy_0.6.1.bb =3D> python3-snappy_0.7.3.bb} |   9 +-
 ...le_1.7.3.bb =3D> python3-texttable_1.7.4.bb} |   2 +-
 ...-tox_4.67.16.bb =3D> python3-tox_4.67.17.bb} |   2 +-
 ...rn_0.54.0.bb =3D> python3-uvicorn_0.55.0.bb} |   9 +-
 ...5.13.bb =3D> python3-virtualenv_21.15.14.bb} |   2 +-
 42 files changed, 930 insertions(+), 969 deletions(-)
 create mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0001-c_comme=
nt_scanner-Run-flex-with-noline.patch
 delete mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0001-c_comme=
nt_scanner-fix-function-prototypes.patch
 delete mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0002-avoid-t=
hird-party-backports-dependency-on-sufficient.patch
 create mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0002-css-tra=
ck-lessc-dependencies-via-depfile-instead-of-depend_files.patch
 delete mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0003-CMake-4=
-compatibility.patch
 delete mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc/0004-Use-fle=
x-with-noline-option-to-prevent.patch
 delete mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc_0.17.4.bb
 create mode 100644 meta-python/recipes-devtools/hotdoc/hotdoc_0.18.3.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-cramjam-cra=
tes.inc
 create mode 100644 meta-python/recipes-devtools/python/python3-cramjam_2.1=
4.0.bb
 rename meta-python/recipes-devtools/python/{python3-discovery_1.9.7.bb =3D=
> python3-discovery_1.9.8.bb} (87%)
 create mode 100644 meta-python/recipes-devtools/python/python3-eth-keyfile=
_0.10.0.bb
 delete mode 100644 meta-python/recipes-devtools/python/python3-eth-keyfile=
_0.8.0.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-feedgen_1.0=
.0.bb
 rename meta-python/recipes-devtools/python/{python3-filelock_4.3.1.bb =3D>=
 python3-filelock_4.3.2.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-imgtool_2.5.0.bb =3D> =
python3-imgtool_2.5.1.bb} (79%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-intervals_1=
.10.0.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-kivy/0002-g=
raphics-instructions-Drop-the-Python-2-branch-in-Re.patch
 rename meta-python/recipes-devtools/python/{python3-msgspec_0.22.0.bb =3D>=
 python3-msgspec_0.23.0.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-pikepdf_10.18.2.bb =3D=
> python3-pikepdf_10.18.3.bb} (96%)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.8.bb=
 =3D> python3-platformdirs_4.14.9.bb} (87%)
 create mode 100644 meta-python/recipes-devtools/python/python3-py-ecc_8.0.=
0.bb
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-check-for-mips-targets-for-stat.st_dev-definitions.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-linux.rs-Define-consts-for-rv32-architecture.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-O_LARGEFILE-for-riscv32.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-SOCK_NONBLOCK-with-O_NONBLOCK.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Define-SOCK_SEQPACKET-in-common-place.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-Move-F_OFD_GETLK-F_OFD_SETLK-and-F_OFD_SETLKW-t.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate/00=
01-musl-riscv32-Define-F_SETLK-F_SETLKW-and-fix-F_GETLK.patch
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyruvate_1.=
2.1.bb
 create mode 100644 meta-python/recipes-devtools/python/python3-pyruvate_1.=
6.1.bb
 rename meta-python/recipes-devtools/python/{python3-snappy_0.6.1.bb =3D> p=
ython3-snappy_0.7.3.bb} (53%)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.3.bb =3D=
> python3-texttable_1.7.4.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.16.bb =3D> py=
thon3-tox_4.67.17.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-uvicorn_0.54.0.bb =3D>=
 python3-uvicorn_0.55.0.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.15.13.bb=
 =3D> python3-virtualenv_21.15.14.bb} (88%)

