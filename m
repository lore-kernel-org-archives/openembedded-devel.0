Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36120.1796056316465671695
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:31:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PGqHliA5;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b563e32936so6247686c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056316; x=1796661116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a9Dk2/lex8CLzOCasyY9T542zCNPzPfHQhmkEvezESc=;
        b=PGqHliA5k22mjpboQWEtl25FYuF4XiROyXtWQhEJqWgZl5IoCTWEdT3U66cOHoPcRw
         O1z6vR4HlavXB8439Wlezb2dihvr3K/MResc31fWM0tcjiU8Ar4zqx+0DDKm5lxpPB+M
         NipsdxMK5ni27LGdmruPMbhAmQJT0Dw9N0E87uQGsxpPLU7Lojw5eAnM4NJp8DWU8vTM
         G0XIRf2oJZHdhD65bqZ3XiINuaFNQxw5cOo8jcYSmB3/sT7PyqQXwAjsPJbbbEn8IO7P
         FErLEEvIjQsg/3vq4x1XX0srEXw52krgYSwsfZhg3/zXG3QQ4CAOc1EgDLdsFCvYoO5V
         9rRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056316; x=1796661116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9Dk2/lex8CLzOCasyY9T542zCNPzPfHQhmkEvezESc=;
        b=CmVbD7hvD2bxxEXq8Ze/aAMMAagCkPy+97QE2cMiHmGS5E3K4rb0Lj8MgAWX/qGe1w
         lkyhinDYp043FXldL2DudS/VUzgiHMRxUF0A7CC0OCtUteWuzZUvBXDTP+d6ox1oRXOR
         AbH99PrBQM1muPBXnY/mjmssqH13mrkRViQFkyv/NJ1+4tiCl3LN+1Dz0L1vJ8JBTGw5
         lW0FFmz6UfY4h1eGpQTgqEeJ/XhSecSvINe4ZLLFYekew1F6XpfEa3Ml66ZwWTXUIncY
         JK9CA6gNml7nzZi4zGNJWGO5bKBKDsK9kM2OEskobx62JzaLMtfnfKNpTIyV9kz7Wu0d
         JYhQ==
X-Gm-Message-State: APuU4Z/Rk/gncfuE+qfNPh8JWVaKQirElLfIKBDlrLYkAN2UemZ89U+q
	E8z+j1q29KXL4Enqn5kyn4Cdv47FxWVrMSuUvLnX7aJt8w/xs9RNsaxe9FkaaCUI
X-Gm-Gg: AZFdTZepWt6c+hTNwDiTivjHIgeeWwsPxBcUoaIISogsK2qkqd/RU3UhcPerJHCFT7q
	KPwu92fiuH0FHVbxGtGJ5pbZpHPCo7L3/sJzWJ6vFXnehmSxMS4K/DWWqDlMwYgmXCtBFEkBFMw
	iyR7JUCn567muxKQZs7eGNDjO/sm2M+BRnLLKtjZT4x3P3kZQ1VCHMVCPNFvDJACJAWFlHKTt1/
	blNYC0PjARqXhUMD9tjFV8rG5AqTkIs207aTRsi6snCosJz7t4Hmutf82tcX6v4VKDX/z07aBMG
	7z7FA/bf5r8U2L0g22xUT7Nk4W3uptfbydLK65iV2GrArp7LTH09di+d97T6vmi+yD0RCH3P4Lb
	IM/z189o/ozlcvpBGIw1wOnyt5i50mmHet2I7zh+44YTR+ZQd9yX6U8ZD0jvlHp9AvoCKW0NVe+
	FGCa7j3WHnu1N+NPvYgsExtbhJI1S40Mhh116AAWBSMxZvZ1pDJlxWdiQX51YtgzzcOesU8XmwF
	kLal6ElaNAPH/hl+QyV58y5fxZhMyou0W7aMXRaYAVps9DI1J4KcUCInEhLn6jd5cG65pJOmBlb
	8cAF5kYRvmIfHqIanhVrwEjUq3EeJ/D41xAd+HR2pEbN+1sSjeLN3AE3rD6OIILrdyGHFF60ZgU
	04gHCpbkKGS3owKIFYzHV4dEJzeVveR7pWhol3jFxXGf7qDBAvX+lT58qlO4AIdwhr25PwjTfmS
	ETI7rSIzbmpmtIo5SDbS9np0Y4IJ2kJi3kZ3X7FINsivpDQPIRpdq+bxceZa6Ko/fx3krlkO/Io
	vmwTzVmgwzS6TCweCF9swX7ggJYiBFPnKzvQxwGGr0N+4DI3aUkAhICT0MLlsBXkQp+bRkamFR2
	WC7U
X-Received: by 2002:a05:7022:e882:b0:1b5:481:ff0f with SMTP id a92af1059eb24-1b55692fd20mr34331925c88.32.1796056315512;
        Mon, 30 Nov 2026 08:31:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 00/15] Upgrades and fetch fixes
Date: Mon, 30 Nov 2026 08:31:36 -0800
Message-ID: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:31:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133540
Content-Type: text/plain; charset="utf-8"

Fetch moves for libowfat (GitHub mirror) and ncp (Yocto source mirror),
point releases and git tip updates, plus:

- tailscale 1.106.1, freeradius 3.2.11, python3-scapy 2.8.0
- tftp-hpa 5.3 -> 7.2
- ot-br-posix and ot-daemon move to upstream's dated releases
  (2026.11.0); their submodules, including mbedtls 3.6.5, are fetched as
  pinned git entries instead of gitsm.

Khem Raj (15):
  libowfat: Fetch from the GitHub mirror and update to master
  ncp: Fetch from the Yocto Project source mirror
  libtevent: upgrade 0.17.3 -> 0.17.4
  weechat: upgrade 4.10.4 -> 4.10.5
  drbd-utils: upgrade 9.36.0 -> 9.36.1
  openfortivpn: upgrade 1.24.1 -> 1.24.2
  xl2tpd: upgrade 1.3.20 -> 1.3.21
  relayd: Update to latest tip on master
  usrsctp: Update to latest tip on master
  python3-scapy: Upgrade 2.7.0 -> 2.8.0
  freeradius: Upgrade 3.2.10 -> 3.2.11
  tailscale: Upgrade 1.104.7 -> 1.106.1
  tftp-hpa: Upgrade 5.3 -> 7.2
  ot-br-posix: upgrade 0.3.0+git -> 2026.11.0
  ot-daemon: upgrade 0.1+git -> 2026.11.0

 ...ING-functions-for-OpenSSL-4.0-compat.patch |  78 ---------
 ...eradius_3.2.10.bb =3D> freeradius_3.2.11.bb} |   3 +-
 ...tivpn_1.24.1.bb =3D> openfortivpn_1.24.2.bb} |   2 +-
 ...-posix_git.bb =3D> ot-br-posix_2026.11.0.bb} |  26 ++-
 ...-Reference-sCrashCallback-on-non-gli.patch |  34 ++++
 ...t-daemon_git.bb =3D> ot-daemon_2026.11.0.bb} |  15 +-
 .../recipes-connectivity/relayd/relayd_git.bb |   2 +-
 .../tailscale/tailscale-go-mods.inc           |  47 +++---
 .../tailscale/tailscale-licenses.inc          |  55 +++----
 ...lscale_1.104.7.bb =3D> tailscale_1.106.1.bb} |   2 +-
 ...CONFIG_MACRO_DIRS-for-autoreconf-ben.patch |  30 ++++
 .../0002-Fix-autoconf-test-for-off_t.patch    |  36 ++++
 .../0003-tftp-fix-type-of-r_timeout.patch     |  31 ++++
 ...x-type-of-r_timeout-in-tftp_recvfile.patch |  28 ++++
 .../add-error-check-for-disk-filled-up.patch  |  81 ---------
 .../files/fix-writing-emtpy-file.patch        |  42 -----
 .../tftp-hpa/files/tftp-0.40-remap.patch      |  25 ---
 .../tftp-hpa/files/tftp-0.42-tftpboot.patch   |  60 -------
 .../files/tftp-0.49-chk_retcodes.patch        |  21 ---
 .../tftp-hpa/files/tftp-hpa-0.39-tzfix.patch  |  24 ---
 .../tftp-hpa-0.49-fortify-strcpy-crash.patch  |  32 ----
 .../tftp-hpa/files/tftp-hpa-0.49-stats.patch  |  20 ---
 .../tftp-hpa/files/tftp-hpa-5.3-cmd_arg.patch | 154 ------------------
 .../tftp-hpa/files/tftp-hpa-5.3-pktinfo.patch |  29 ----
 ...p-hpa-bug-fix-on-separated-CR-and-LF.patch |  38 -----
 .../{tftp-hpa_5.3.bb =3D> tftp-hpa_7.2.bb}      |  32 ++--
 ...-banner-for-the-default-Python-shell.patch |  44 -----
 ...-scapy_2.7.0.bb =3D> python3-scapy_2.8.0.bb} |   5 +-
 .../{weechat_4.10.4.bb =3D> weechat_4.10.5.bb}  |   2 +-
 .../recipes-protocols/usrsctp/usrsctp_git.bb  |   2 +-
 .../{xl2tpd_1.3.20.bb =3D> xl2tpd_1.3.21.bb}    |   2 +-
 ...d-utils_9.36.0.bb =3D> drbd-utils_9.36.1.bb} |   4 +-
 ...ibtevent_0.17.3.bb =3D> libtevent_0.17.4.bb} |   2 +-
 ...epend-on-haveuint128.h-for-umult64.c.patch |  40 -----
 ...-incompatible-type-error-with-gcc-15.patch |  60 -------
 ...makefile-Build-t.o-after-the-library.patch |  34 ++++
 .../ncp/{libowfat_0.34.bb =3D> libowfat_git.bb} |  19 ++-
 .../recipes-support/ncp/ncp_1.2.4.bb          |   5 +-
 38 files changed, 311 insertions(+), 855 deletions(-)
 delete mode 100644 meta-networking/recipes-connectivity/freeradius/freerad=
ius/0001-Use-ASN1_STRING-functions-for-OpenSSL-4.0-compat.patch
 rename meta-networking/recipes-connectivity/freeradius/{freeradius_3.2.10.=
bb =3D> freeradius_3.2.11.bb} (98%)
 rename meta-networking/recipes-connectivity/openfortivpn/{openfortivpn_1.2=
4.1.bb =3D> openfortivpn_1.24.2.bb} (93%)
 rename meta-networking/recipes-connectivity/openthread/{ot-br-posix_git.bb=
 =3D> ot-br-posix_2026.11.0.bb} (63%)
 create mode 100644 meta-networking/recipes-connectivity/openthread/ot-daem=
on/0001-posix-backtrace-Reference-sCrashCallback-on-non-gli.patch
 rename meta-networking/recipes-connectivity/openthread/{ot-daemon_git.bb =
=3D> ot-daemon_2026.11.0.bb} (56%)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.104.7.b=
b =3D> tailscale_1.106.1.bb} (98%)
 create mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/0001-aut=
oconf-add-AC_CONFIG_MACRO_DIRS-for-autoreconf-ben.patch
 create mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/0002-Fix=
-autoconf-test-for-off_t.patch
 create mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/0003-tft=
p-fix-type-of-r_timeout.patch
 create mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/0004-tft=
p-fix-type-of-r_timeout-in-tftp_recvfile.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/add-erro=
r-check-for-disk-filled-up.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/fix-writ=
ing-emtpy-file.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-0.4=
0-remap.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-0.4=
2-tftpboot.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-0.4=
9-chk_retcodes.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-0.39-tzfix.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-0.49-fortify-strcpy-crash.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-0.49-stats.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-5.3-cmd_arg.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-5.3-pktinfo.patch
 delete mode 100644 meta-networking/recipes-daemons/tftp-hpa/files/tftp-hpa=
-bug-fix-on-separated-CR-and-LF.patch
 rename meta-networking/recipes-daemons/tftp-hpa/{tftp-hpa_5.3.bb =3D> tftp=
-hpa_7.2.bb} (74%)
 delete mode 100644 meta-networking/recipes-devtools/python/python3-scapy/0=
002-main-initialize-banner-for-the-default-Python-shell.patch
 rename meta-networking/recipes-devtools/python/{python3-scapy_2.7.0.bb =3D=
> python3-scapy_2.8.0.bb} (94%)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.4.bb =3D> weechat=
_4.10.5.bb} (95%)
 rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.20.bb =3D> xl2=
tpd_1.3.21.bb} (96%)
 rename meta-networking/recipes-support/drbd/{drbd-utils_9.36.0.bb =3D> drb=
d-utils_9.36.1.bb} (97%)
 rename meta-networking/recipes-support/libtevent/{libtevent_0.17.3.bb =3D>=
 libtevent_0.17.4.bb} (96%)
 delete mode 100644 meta-networking/recipes-support/ncp/libowfat/0001-Depen=
d-on-haveuint128.h-for-umult64.c.patch
 delete mode 100644 meta-networking/recipes-support/ncp/libowfat/0001-fix-i=
ncompatible-type-error-with-gcc-15.patch
 create mode 100644 meta-networking/recipes-support/ncp/libowfat/0002-GNUma=
kefile-Build-t.o-after-the-library.patch
 rename meta-networking/recipes-support/ncp/{libowfat_0.34.bb =3D> libowfat=
_git.bb} (63%)

