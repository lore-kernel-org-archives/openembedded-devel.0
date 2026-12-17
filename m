Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17755.1797503742520508402
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=amRqThyy;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so766281c88.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503742; x=1798108542; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D23RCyD2KkltRszX1OkmTM33Ewa9tYXc4wa0iSSKwdI=;
        b=amRqThyyT4s8xFk+LzLx+m1dHrsB5KXahE2NZR7KZhJ1QxW33bbqZajxc/IVj9ahIo
         gk/NI9ymAq151SmpcSO4gz7b+xJSPG++52capE5KE9nwEYItGYZ/26JH+fH9FCDJoXGS
         Dohl7H6BzxotZavB9r3onN/AaMEW/ViXAT2KQIys51VGdrWiS6FsbC1LqvsbEzvtNi8n
         H8bj+QFhVuPGi9gDwwCCLPOTlFa0+XV/tTy8KPOHPj6BrSRBXgSe6ahL80OBXut01zC4
         L4FlYzs5clRk/wFXn2KjfXuk6PBCdQRlFoNbCHLXzJHGqfGLvktoif81C/uuV+xe4Hzw
         idLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503742; x=1798108542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D23RCyD2KkltRszX1OkmTM33Ewa9tYXc4wa0iSSKwdI=;
        b=HKuoDse1CGXOD7KFHLY0U/0MsarIVt61cLwUXjAyzNhKP6MKJ4ENRP+ENkufxGn9me
         jDG3m9zCaB8lmTFxgrnQuNlOptpKr+tmxnF/oIaXiJruThLkmBQzK77PEgFZootHV38T
         v5EeRdOMkzzouHTaGVHITeG6gRShirExGtuqOoRnUcnHcFsyjHSzJC9hv5fPdCmdqeM6
         DkRrUPLz/t3OWxPpIyP5DCqulWQMQ3YYzMKmtzXRc0+fo29qrTJUDJczadZWwBpw/WU3
         NznSE/CPjuMdG4MRJu1wQEqpy6uK1+y8cJ8RXIevq82lN3cMUXn18HOkg0h0aBgxtGps
         qfYQ==
X-Gm-Message-State: AB4q+uEEKyw6/r5eTmodnKuWBlXp3KIrrKNhLtZcLSes2VqBdnjtRMok
	fG4xtzBK2n48AtXXu7l1e6wBygQn3S3E2eG4Mdo7TIW7Z4f5pFm2FQQ6fomlFM+Kd4c=
X-Gm-Gg: AZFdTZdAM7pDz4frrnLS5kR1MJyrW/g+b/YkH/hr+roOcSG9Uvc/h1FRJNUOnbspeJf
	Nl9PQ91st1zjrLHE5cUKnuv17dEkXZFWx3p/AP4AB/aoTJaJ5Frg8rJyJ+amjEuq3nAAIhKyW5x
	I6G4Y8XDZKpbfmSgX2EmcThdBM9g9HltZdFvZdyQ8kS0EI8ABEgzL/J3o2O3h6klQDfEHoGZnr0
	ZgdhnjcrqfQ109tntbecI2sWFw+tUFBam4pEFNjq2ax9Ppf3SCkJYaUmq0DoxQR33m66zN6hFus
	Y7XvsO/JpoCOsDu9cteiCtW6om8RFPc1ObVdli/71HimHJkimYpAFJ/kc7xwBAzVX6RzNx+pDs7
	otAhLF68xvGNFjzpLFDAECQP5Gequ9PPdPgUtpaYi0e0uIZs0dXzpyxWIFJoYntjdis1vDKxDY8
	MwYBEv8XvtJBHQPesDEMfbt+Fntvwe5nFTi5113Dyn2NIQM7SxPpYzwDQYkPx/XzZ7HfyFFKJLf
	Yn/gVsq0hPjiaHpkcMZXDkXGUfkpWvBvYMH2tCQz2yP71DB66Fytpo1UL+1rswMoh/rGq8yrfxc
	6VDlG2OM6X4icAEYoM0/96Q5VW1PZYkXqqTpZLM8IKP2j/G+W9WvMpOjo1YIWP5chSLxSuVX61/
	tZbTkIQ4kLh3Ck0K490iLbZ065gxjXYMF1AkaNlZ5btyPWHOF0g6GHw8ZfOKC1rJ8Zk3dJBLOkC
	4/EWaRedTWf49i/DMC3eygKkNO3gwPrNNjInDLir36flVv16SbNDv3YTVVZ1lrndnp4/VMGA4EI
	DsuUDbOaBaWKPG9yXlMOLvc1x9JHpJldUGYmKqvMZdB5jVpLfHMmeCVQiYfY3ocGcnus3J6AnVO
	FWltWSueCRobScTvEgbGKQ/H2g==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr1740191eec.28.1797503741658;
        Thu, 17 Dec 2026 02:35:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 00/21] meta-oe: Recipe upgrades and fixes
Date: Thu, 17 Dec 2026 02:35:18 -0800
Message-ID: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134543
Content-Type: text/plain; charset="utf-8"

Upgrades: bpftool-native 7.3.9, conserver 8.4.1 and 8.4.2 (security:
logfile note format string and a weak shared Diffie-Hellman prime in
8.4.1, TLS fixes in 8.4.2; the ptest moves to the new runtests suite),
exiftool, fluentbit, krb5 1.22.4 (security: seven CVEs; drops the
OpenSSL 4 const patch), libyang 6.5.2, ndctl v86, vboxguestdrivers, lvgl
9.6.1, qcbor, proj 9.9.1 (heap overflow fixes, EPSG v13.108),
inotify-tools, thin-provisioning-tools 1.3.5 (RUSTSEC fixes in vendored
crates), udisks2 2.12.1 (loop device TOCTOU fix; follows the 2.12.x
branch), xdg-desktop-portal 1.22.2 (with the pending upstream musl fix)
and trompeloeil v50.

Fixes: the libsmi build with flex 2.7, a race on GeneratedSerializers.h
in the webkitgtk3 build (the same fix oe-core carries for webkitgtk),
skipping the flaky tbb test_resumable_tasks in ptest, and the nanopb
upstream version check.

The webkitgtk3 fix applies on top of "webkitgtk3: Upgrade 2.54.4 ->
2.54.5" from the meta-oe series sent on 2026-12-15, which is not merged
yet. The tbb patch supersedes "tbb: Skip test_resumable_tasks in ptest
under QEMU" from October (patchwork 101937).

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (21):
  bpftool-native: Upgrade 7.3.8 -> 7.3.9
  conserver: Upgrade 8.3.0 -> 8.4.1
  exiftool: Upgrade 13.68 -> 13.69
  fluentbit: Upgrade 5.2.1 -> 5.2.2
  krb5: Upgrade 1.22.3 -> 1.22.4
  libyang: Upgrade 6.4.13 -> 6.5.2
  ndctl: Upgrade v85 -> v86
  vboxguestdrivers: Upgrade 7.2.22 -> 7.2.24
  libsmi: Fix build with flex 2.7
  webkitgtk3: Fix a race on GeneratedSerializers.h
  tbb: Skip test_resumable_tasks in ptest
  nanopb: Fix upstream version check
  lvgl: Upgrade 9.6.0 -> 9.6.1
  conserver: Upgrade 8.4.1 -> 8.4.2
  qcbor: Upgrade 1.7.0 -> 1.7.1
  proj: Upgrade 9.9.0 -> 9.9.1
  inotify-tools: Upgrade 4.26.291 -> 4.26.298
  thin-provisioning-tools: Upgrade 1.3.4 -> 1.3.5
  udisks2: Upgrade 2.12.0 -> 2.12.1
  xdg-desktop-portal: Upgrade 1.22.1 -> 1.22.2
  trompeloeil: Upgrade v49 -> v50

 .../recipes-devtools/nanopb/nanopb.inc        |   2 +
 ...-test-Use-head-n-1-instead-of-head-1.patch | 119 +++++++
 ...einitcheck-race-the-console-down-tes.patch |  37 ---
 .../conserver/conserver/run-ptest             |  31 +-
 ...{conserver_8.3.0.bb => conserver_8.4.2.bb} |  14 +-
 ...ing-const-qualifiers-for-OpenSSL-4.0.patch |  40 ---
 .../krb5/{krb5_1.22.3.bb => krb5_1.22.4.bb}   |   3 +-
 .../ndctl/{ndctl_v85.bb => ndctl_v86.bb}      |   2 +-
 .../{exiftool_13.68.bb => exiftool_13.69.bb}  |   2 +-
 ...{fluentbit_5.2.1.bb => fluentbit_5.2.2.bb} |   2 +-
 .../{libyang_6.4.13.bb => libyang_6.5.2.bb}   |   2 +-
 .../qcbor/{qcbor_1.7.0.bb => qcbor_1.7.1.bb}  |   3 +-
 ...rate-proper-.so-links-when-installin.patch |  71 ----
 .../lvgl/{lvgl_9.6.0.bb => lvgl_9.6.1.bb}     |   7 +-
 ...ative_7.3.8.bb => bpftool-native_7.3.9.bb} |   2 +-
 .../proj/{proj_9.9.0.bb => proj_9.9.1.bb}     |   2 +-
 ..._4.26.291.bb => inotify-tools_4.26.298.bb} |   2 +-
 ...ybuffer-to-avoid-a-clash-with-flex-2.patch | 113 +++++++
 .../recipes-support/libsmi/libsmi_0.6.0.bb    |   1 +
 meta-oe/recipes-support/tbb/files/run-ptest   |   3 +-
 .../thin-provisioning-tools-crates.inc        | 310 +++++++++---------
 .../0001-Use-portable-atomics-crate.patch     |   2 +-
 ....4.bb => thin-provisioning-tools_1.3.5.bb} |   4 +-
 .../{udisks2_2.12.0.bb => udisks2_2.12.1.bb}  |   5 +-
 ...s_7.2.22.bb => vboxguestdrivers_7.2.24.bb} |   2 +-
 ...it-process-subtargets-after-generate.patch |  49 +++
 .../webkitgtk/webkitgtk3_2.54.5.bb            |   1 +
 ...fuse-include-glnx-macros.h-for-musl-.patch |  26 ++
 ...1.22.1.bb => xdg-desktop-portal_1.22.2.bb} |   5 +-
 ...{trompeloeil_v49.bb => trompeloeil_v50.bb} |   2 +-
 30 files changed, 508 insertions(+), 356 deletions(-)
 create mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-Use-head-n-1-instead-of-head-1.patch
 delete mode 100644 meta-oe/recipes-connectivity/conserver/conserver/0001-test-don-t-let-reinitcheck-race-the-console-down-tes.patch
 rename meta-oe/recipes-connectivity/conserver/{conserver_8.3.0.bb => conserver_8.4.2.bb} (90%)
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.3.bb => krb5_1.22.4.bb} (97%)
 rename meta-oe/recipes-core/ndctl/{ndctl_v85.bb => ndctl_v86.bb} (96%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.68.bb => exiftool_13.69.bb} (94%)
 rename meta-oe/recipes-extended/fluentbit/{fluentbit_5.2.1.bb => fluentbit_5.2.2.bb} (99%)
 rename meta-oe/recipes-extended/libyang/{libyang_6.4.13.bb => libyang_6.5.2.bb} (97%)
 rename meta-oe/recipes-extended/qcbor/{qcbor_1.7.0.bb => qcbor_1.7.1.bb} (87%)
 delete mode 100644 meta-oe/recipes-graphics/lvgl/files/0001-build-cmake-generate-proper-.so-links-when-installin.patch
 rename meta-oe/recipes-graphics/lvgl/{lvgl_9.6.0.bb => lvgl_9.6.1.bb} (74%)
 rename meta-oe/recipes-kernel/bpftool/{bpftool-native_7.3.8.bb => bpftool-native_7.3.9.bb} (92%)
 rename meta-oe/recipes-navigation/proj/{proj_9.9.0.bb => proj_9.9.1.bb} (91%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.291.bb => inotify-tools_4.26.298.bb} (94%)
 create mode 100644 meta-oe/recipes-support/libsmi/libsmi/0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch
 rename meta-oe/recipes-support/thin-provisioning-tools/{thin-provisioning-tools_1.3.4.bb => thin-provisioning-tools_1.3.5.bb} (94%)
 rename meta-oe/recipes-support/udisks/{udisks2_2.12.0.bb => udisks2_2.12.1.bb} (88%)
 rename meta-oe/recipes-support/vboxguestdrivers/{vboxguestdrivers_7.2.22.bb => vboxguestdrivers_7.2.24.bb} (98%)
 create mode 100644 meta-oe/recipes-support/webkitgtk/webkitgtk3/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch
 create mode 100644 meta-oe/recipes-support/xdg-desktop-portal/xdg-desktop-portal/0001-document-portal-fuse-include-glnx-macros.h-for-musl-.patch
 rename meta-oe/recipes-support/xdg-desktop-portal/{xdg-desktop-portal_1.22.1.bb => xdg-desktop-portal_1.22.2.bb} (91%)
 rename meta-oe/recipes-test/trompeloeil/{trompeloeil_v49.bb => trompeloeil_v50.bb} (92%)

