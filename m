Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4963.1798098148182196059
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:42:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NYMZ4NBT;
 spf=pass (domain: gmail.com, ip: 74.125.224.44, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68093fbb824so1923174d50.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:42:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798098147; cv=none;
        d=google.com; s=arc-20260327;
        b=lMcgotBhfdMParCiBRVF31GZS120So6mGzVHqO6MCVSARU3fHO2kF1vuo7B50QXk/x
         WbAtnw1UEHE4WUTbeioUmbU89zxjnWP0qT6deWU8x14cTglQCPk8xPRUeE2eJmOBuukV
         G394gOSN09H7cF8pI9igo1ngBBlcFl7xVcZMRjYXPEoEkfQdpaFNDZX0Gil92aVpgC+n
         6ys2tlwEjOICv/DUL1xl4eIXoo/Pea//URr4kEdwPypH2kfj6NFgLGWjRAgilBolBTAX
         3gAvgyEZhAA6wV6Q95N/DmdGKEdxUBVjKZ6eNPhZY0/5UVw56dmJybkmxpEwVFlobBe3
         jUQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HHxLpOKz1Vn9UrKsLylYwMTfzuqW8DS0ZPoEW1NI6W4=;
        fh=CNMsGSehN977JAL4dK6p8b3wwHy8hviO5AFdiTujXNY=;
        b=DW5ablUo0laMiMOzCujMSIClilmBxWI4i/+sdykDQsc0rHf1SniM9QJPWU+Oz+hQbk
         D0hZJ8HNwdS26TINWHGshiFn5ZgKBKVb+wjRULzzVh9HI299VUo7eFd8jXJKhXRQytjE
         gDyXokVp/gt/F/UiJuUlBUnyCYv5mxeCB4wRQxgao9Nz0jwtbx0fexwEs4M33cXV1+uX
         ApCoD702k3pkZn4r+7CbvnbmdJnQJPmMVxA5TeWVVJXnTcyLJQwxkFIiD2sWvhkHaWgs
         US+BPGLI6xxoNFE1rEZKJTslZ+ztPx7K7x+mVQmH/AT/OihFWM4qI9UIY0lV2o0VfETI
         ZGag==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098147; x=1798702947; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHxLpOKz1Vn9UrKsLylYwMTfzuqW8DS0ZPoEW1NI6W4=;
        b=NYMZ4NBTWzH1id1oruVp/3Ncvz2DcSPfHPmEVQ7Ud68d94PRbwBZJvu9g5arHQrXxV
         lZR5aY0Ytq8ZUiFJnnsVn62u0eGukg2qDwUiUKeit2kgMaS9G/4X2RPM4OBr6oEWzIrS
         ZX2CSH3zW+I4WbL5jI7acd51o6ugpHmK/1S5r1mb68x6sBaSmGCZ7DRje1jlCCtHAh2D
         9s8gsuw70yUTPiF7bm1PiYZpqN95wup5v8uOM3znfMHRubakeqrY9f7JS/j4ZylAU1/B
         cbwniz6moRE/g0WTBQDDJXfjA1mow80BBxR5C1IZjEHCoD3rJtS/12aPvcx+eI6zgju4
         6zpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098147; x=1798702947;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HHxLpOKz1Vn9UrKsLylYwMTfzuqW8DS0ZPoEW1NI6W4=;
        b=s7xBLFrzloWdy7q6MchPdyeF6Zrp3pHFydCU1eKI8yk+ZdPR3Yww680b8VYWzRDg1n
         bTxOBzfhY117fYoUobB2/vddgwvHooQmJT2JqRK9ZXzWwlNo5eKSmwIpbrf1hSvO5zcC
         Pgj0aDmMY8nvDf6aun0CpYzuDgzBF6vjw43s69u6PwNJAFFaCyx2Fg013fx624RJYIAo
         lSNvVKYTkaQpYO7Ilm4NirW/haf+QZT2Rf66z8Rq+ynfwAXDQieVXKbhmYnW1wIKUQSq
         vbnbSxwZEin3tLG0BaNhXCE1yKLerByr1rXT2oMrT64nhCheTKnmqvu4I54cDhsSnUYZ
         yhEg==
X-Gm-Message-State: AB4q+uGTBZe98L+94jNc1h3gXryzR0u251cnmXiPvQSrj/BABNW0ZlC8
	OcnbctPMsM5wppZ4rg/y5UMLb52tM5Anf54o1feN0WPPRhAsaLVZlsSmaiQotlqXEBOcaIu9HRh
	dViv2X1wPIKThAZTR5dM68rxfM/TjG58=
X-Gm-Gg: AZFdTZe4vjIPVtQ0TL7SH9c3XHRLv4/EDXT6wWAlpbsAaHAIl9rrmCYQAxVub+RTT3U
	sUFuye2rdTlDmiIRMwUegKkR97cd3T+Q/beobUHhgDFIQ5KODoURJuTs3JLQc/+L1JdvYue9rqk
	RHdq+nYEqiIgbKO5fUe7pPDZcHNEC6PsFDUhdLJNYpYlyUarI+M0ccNgjcQbcIIapW9hGQXNRUD
	LVtVFq7oMPGIIrfC+Slc3LnzMoqGvP+vFlRHZoWBQ7sMfrKtqv7jIwTpDkt6vJcAmNh6K2RC0nj
	qDK0f1GXYQ0t+CmevEJ8DicFZRR56tZyt/ZSqJ23oOHg6Aci+51z0mJobtM4h/v272tEmtsbaxr
	xY/oJe8A2BrEksgd59WfJrMESX1GNAN+FKIIQZkUlloFkrferQa337hhxD8LeAt51Nr9GSlp+pB
	q2onWmdwobXwSLsN40XBGdBqOA+g/MtdCEqx4xDZMljlcSr1JRbMdygJv4Q7DhcvwEALPyZcRbY
	xyBxMJPh52bndw8RUI0akqh4dgiBw4nZtYJiEz6/tN0RR5pWARXCGY1VtNnLbvNUGrH+rG48uo0
	lWee7YT5S7GKl/RW101h8V1osbPE6KMB/SjULEU1qcKI5ok5SmIluHJX2rOI6FJKQK6U3AURM2P
	zpWF3lD0=
X-Received: by 2002:a05:690e:43cd:b0:680:9545:f190 with SMTP id
 956f58d0204a3-6820eb06992mr1292580d50.35.1798098147121; Wed, 23 Dec 2026
 23:42:27 -0800 (PST)
MIME-Version: 1.0
References: <cover.1797932471.git.anuj.mittal@oss.qualcomm.com>
In-Reply-To: <cover.1797932471.git.anuj.mittal@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 24 Dec 2026 15:42:13 +0800
X-Gm-Features: Aa3M54qjWPDKYdjHFm4XB8pzf8WTrHc_yafIpbcDI26netnUZcIb3BugX3dGIKw
Message-ID: <CAMKF1sow7Hyu9yzybSygtuJOFkrYaa1jgjOkfETk6skKVZrxmw@mail.gmail.com>
Subject: Re: [PATCH 00/74] Wrynose pull request
To: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="000000000000549fe606635c59ae"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135019

--000000000000549fe606635c59ae
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Lgtm. Installed now.

Thanks
Khem

On Tue, Dec 22, 2026, 10:56=E2=80=AFPM Anuj Mittal <anuj.mittal@oss.qualcom=
m.com>
wrote:

> Please merge these changes in wrynose. Tested locally and on autobuilder.
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2047
>
> The following changes since commit
> e720cf76b3437f106682805e21e9dfcd0558d6ea:
>
>   vboxguestdrivers: fix vboxvideo build on kernels with restore force
> parameter (2026-12-01 10:37:42 +0530)
>
> are available in the Git repository at:
>
>   https://git.openembedded.org/meta-openembedded-contrib anujm/wrynose
>
> https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/wry=
nose
>
> for you to fetch changes up to bb4179b4cd0fb7ad7774db3c3cf3e1faac2ce915:
>
>   gpsd: fix time_t size on 32 bit kernel (2026-12-22 14:26:51 +0530)
>
> ----------------------------------------------------------------
>
> Alex Kiernan (1):
>   libopus: fix build on ARMv8 AArch32 with GCC
>
> Anuj Mittal (3):
>   php: fix build of the bundled xxHash with -Og
>   ttf-google-fira: disable git LFS fetching
>   ttf-noto-emoji: disable git LFS fetching
>
> Ashishkumar Parmar (1):
>   python3-paramiko: fix CVE-2026-44405
>
> Babanpreet Singh (1):
>   libsdl3: add alsa-lib to PACKAGECONFIG rdepends
>
> Bansi Raychura (6):
>   samba: Conditionally report CVE-2026-125634
>   samba: Conditionally report CVE-2026-125633
>   samba: Conditionally report CVE-2026-125627
>   python3-gunicorn: fix CVE-2026-134820
>   python3-gunicorn: fix CVE-2026-134821
>   open-vm-tools: Ignore CVE-2026-123918
>
> Colin McAllister (1):
>   python3-gcovr: Add missing runtime dep
>
> Devansh Patel (1):
>   iperf3: fix CVE-2026-102253
>
> Harish Sadineni (1):
>   bcc: Add python3-pyelftools to RDEPENDS
>
> Jason Schonberg (2):
>   nodejs: upgrade 22.23.5 -> 22.24.0
>   php: upgrade 8.5.13 -> 8.5.14
>
> Joao Marcos Costa (1):
>   ntpsec: fix CVE-2026-121506
>
> Johannes Schneider (2):
>   discoverable-disk-image: drop do_unpack deptask
>   discoverable-disk-image: stage systemd-repart below WORKDIR
>
> Jo=C3=A3o Marcos Costa (Schneider Electric) (2):
>   ntp: add CVE-2016-1548 to CVE_STATUS_NTP
>   ntpsec: add CVE_STATUS for CVE-2016-1548
>
> Kalmath, Roopa (1):
>   python3-pillow:fix CVE-2026-112403 CVE-2026-112398
>
> Khem Raj (40):
>   mbedtls: upgrade 3.6.6 -> 3.6.7
>   ledmon: Fix LICENSE
>   ostree: Fix LICENSE to LGPL-2.0-or-later
>   gcr3: Fix LICENSE
>   gtkperf: Fix LICENSE to GPL-2.0-only
>   evemu-tools: Fix LICENSE
>   log4c: Fix LICENSE to LGPL-2.1-only
>   cxxtest: Fix LICENSE to LGPL-3.0-only
>   libyui: Fix LICENSE to LGPL-2.1-only OR LGPL-3.0-only
>   gnome-settings-daemon: Fix LICENSE
>   libpanel: Fix LICENSE
>   gupnp-dlna: Fix LICENSE to LGPL-2.0-or-later
>   gupnp-igd: Fix LICENSE to LGPL-2.1-or-later
>   libesmtp: Fix LICENSE to LGPL-2.1-or-later
>   python3-pylint: Fix LICENSE to GPL-2.0-or-later
>   python3-python-vlc: Fix LICENSE to LGPL-2.1-or-later
>   python3-blivet: Fix LICENSE
>   lmdb: upgrade 0.9.35 -> 0.9.36
>   volume-key: Fetch the release tarball from Debian
>   mbedtls: upgrade 3.6.7 -> 3.6.8
>   fswebcam: Fetch from codeberg
>   file-roller: upgrade 44.7 -> 44.8
>   xl2tpd: upgrade 1.3.16 -> 1.3.20
>   cryptsetup: upgrade 2.8.8 -> 2.8.9
>   jwt-cpp: upgrade 0.7.2 -> 0.7.3
>   openfortivpn: upgrade 1.24.1 -> 1.24.2
>   xl2tpd: upgrade 1.3.20 -> 1.3.21
>   memcached: upgrade 1.6.45 -> 1.6.46
>   libsdl3-image: Upgrade 3.4.8 -> 3.4.10
>   python3-qface: Add missing python3-coloredlogs dependency
>   libao: Fix the PulseAudio plugin build
>   python3-pyhsslms: Upgrade 2.0.0 -> 2.0.1
>   python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
>   python3-humanfriendly: Upgrade 10.0 -> 10.1
>   gupnp: Keep events that arrive before the SUBSCRIBE response
>   libgtop: Upgrade 2.41.4 -> 2.41.5
>   apache2: Upgrade 2.4.71 -> 2.4.72
>   python3-aenum: Upgrade 3.1.17 -> 3.1.18
>   python3-pid: Upgrade 3.0.4 -> 3.0.5
>   paho-mqtt-c: Upgrade 1.3.16 -> 1.3.17
>
> Krzysztof Kaszubski (1):
>   gpsd: fix time_t size on 32 bit kernel
>
> Leon Anavi (2):
>   libmspack: Upgrade 0.11alpha -> 0.12alpha
>   mimic: Fix HOMEPAGE
>
> Poornima Lokesh (1):
>   python3-pillow: fix CVE-2026-112900
>
> Thomas Roos (1):
>   python3-orjson: drop maturin and mypy from RDEPENDS
>
> Thomas Vandenabeele (1):
>   syslog-ng: use /run in the tmpfiles.d drop-in
>
> Virendrasinh Chauhan (1):
>   rsyslog: fix CVE-2026-129837
>
> Wang Mingyu (1):
>   dash: upgrade 0.5.13.2 -> 0.5.13.3
>
> Yogita Urade (3):
>   python3-tornado: set status for CVE-2026-137540
>   python3-sqlparse: Fix CVE-2026-84305
>   python3-sqlparse: Fix CVE-2026-112307
>
>  ...ile-roller_44.7.bb =3D> file-roller_44.8.bb} |   2 +-
>  .../gnome-settings-daemon_49.1.bb             |   2 +-
>  .../{libgtop_2.41.4.bb =3D> libgtop_2.41.5.bb}  |   2 +-
>  .../recipes-gnome/libpanel/libpanel_1.10.4.bb |   2 +-
>  .../gupnp/gupnp-dlna_0.12.0.bb                |   2 +-
>  .../gupnp/gupnp-igd_1.6.0.bb                  |   2 +-
>  ...ep-events-that-arrive-before-the-SUB.patch | 167 ++++
>  .../gupnp/gupnp_1.6.10.bb                     |   4 +-
>  .../fswebcam/fswebcam_20200725.bb             |   4 +-
>  ...issing-include-warning-for-nanosleep.patch |  24 +
>  .../recipes-multimedia/libao/libao_1.2.0.bb   |   6 +-
>  .../recipes-multimedia/mimic/mimic_1.3.0.1.bb |   2 +-
>  .../{mbedtls_3.6.6.bb =3D> mbedtls_3.6.8.bb}    |   2 +-
>  ...tivpn_1.24.1.bb =3D> openfortivpn_1.24.2.bb} |   2 +-
>  .../samba/samba_4.23.11.bb                    |   3 +
>  .../xl2tpd/0001-Fix-build-with-GCC-15.patch   |  39 -
>  .../{xl2tpd_1.3.16.bb =3D> xl2tpd_1.3.21.bb}    |   6 +-
>  .../libesmtp/libesmtp_1.1.0.bb                |   2 +-
>  ...emcached_1.6.45.bb =3D> memcached_1.6.46.bb} |   2 +-
>  .../recipes-support/ntp/ntp_4.2.8p18.bb       |   1 +
>  .../ntpsec/ntpsec/CVE-2026-121506.patch       |  52 ++
>  .../recipes-support/ntpsec/ntpsec_1.2.4.bb    |   3 +
>  .../open-vm-tools/open-vm-tools_13.0.10.bb    |   1 +
>  .../classes/discoverable-disk-image.bbclass   |  15 +-
>  .../recipes-devtools/bcc/bcc_0.36.1.bb        |   2 +-
>  .../iperf3/iperf3/CVE-2026-102253.patch       |  63 ++
>  .../recipes-benchmark/iperf3/iperf3_3.21.bb   |   1 +
>  meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb    |   5 +-
>  ...mqtt-c_1.3.16.bb =3D> paho-mqtt-c_1.3.17.bb} |   3 +-
>  ...ryptsetup_2.8.8.bb =3D> cryptsetup_2.8.9.bb} |   5 +-
>  .../lmdb/{lmdb_0.9.35.bb =3D> lmdb_0.9.36.bb}   |   5 +-
>  .../{jwt-cpp_0.7.2.bb =3D> jwt-cpp_0.7.3.bb}    |   3 +-
>  .../oe-npm-cache                              |   0
>  ....23.bb =3D> nodejs-oe-cache-native_22.24.bb} |   0
>  .../{nodejs_22.23.5.bb =3D> nodejs_22.24.0.bb}  |   2 +-
>  .../php/{php_8.5.13.bb =3D> php_8.5.14.bb}      |   5 +-
>  .../recipes-extended/ostree/ostree_2026.1.bb  |   2 +-
>  .../rsyslog/rsyslog/CVE-2026-129837.patch     |  96 +++
>  .../rsyslog/rsyslog_8.2512.0.bb               |   1 +
>  .../volume_key/volume-key_0.3.12.bb           |   7 +-
>  meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb      |   2 +-
>  .../recipes-graphics/gtkperf/gtkperf_0.40.bb  |   2 +-
>  ...image_3.4.8.bb =3D> libsdl3-image_3.4.10.bb} |   4 +-
>  .../recipes-graphics/libsdl3/libsdl3_3.4.8.bb |   2 +-
>  .../libyui/libyui-ncurses_4.6.2.bb            |   2 +-
>  .../recipes-graphics/libyui/libyui_4.6.2.bb   |   2 +-
>  .../ttf-fonts/ttf-google-fira.bb              |  10 +-
>  .../ttf-fonts/ttf-noto-emoji_20200916.bb      |   2 +-
>  ...1-Use-vcvtaq_s32_f32-with-clang-only.patch |  32 +
>  .../libopus/libopus_1.6.1.bb                  |   4 +-
>  ...e-ntpshm.h-Partially-revert-42309b8f.patch |  53 ++
>  .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |   1 +
>  .../{dash_0.5.13.2.bb =3D> dash_0.5.13.3.bb}    |   2 +-
>  .../libmspack/CVE-2026-110602.patch           |  41 -
>  ...ck_0.11alpha.bb =3D> libmspack_0.12alpha.bb} |   6 +-
>  .../evemu-tools/evemu-tools_git.bb            |   5 +-
>  meta-oe/recipes-support/log4c/log4c_1.2.4.bb  |   2 +-
>  .../syslog-ng/files/syslog-ng-tmp.conf        |   2 +-
>  meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb   |   2 +-
>  ...i_1.10.10.bb =3D> python3-a2wsgi_1.10.11.bb} |   2 +-
>  ...enum_3.1.17.bb =3D> python3-aenum_3.1.18.bb} |   2 +-
>  .../python/python3-gcovr_8.6.bb               |   1 +
>  .../python3-gunicorn/CVE-2026-134820_p1.patch |  95 +++
>  .../python3-gunicorn/CVE-2026-134820_p2.patch | 106 +++
>  .../python3-gunicorn/CVE-2026-134820_p3.patch |  79 ++
>  .../python3-gunicorn/CVE-2026-134820_p4.patch | 112 +++
>  .../python3-gunicorn/CVE-2026-134821.patch    | 217 +++++
>  .../python/python3-gunicorn_25.3.0.bb         |   5 +
>  ..._10.0.bb =3D> python3-humanfriendly_10.1.bb} |   2 +-
>  .../python/python3-orjson_3.11.8.bb           |   2 -
>  .../python3-paramiko/CVE-2026-44405_p1.patch  | 769 ++++++++++++++++++
>  .../python3-paramiko/CVE-2026-44405_p2.patch  | 187 +++++
>  .../python3-paramiko/CVE-2026-44405_p3.patch  | 108 +++
>  .../python3-paramiko/CVE-2026-44405_p4.patch  | 250 ++++++
>  .../python3-paramiko/CVE-2026-44405_p5.patch  |  60 ++
>  .../python3-paramiko/CVE-2026-44405_p6.patch  |  60 ++
>  .../python/python3-paramiko_4.0.0.bb          |   9 +
>  ...hon3-pid_3.0.4.bb =3D> python3-pid_3.0.5.bb} |   2 +-
>  .../CVE-2026-112403_CVE-2026-112398.patch     |  80 ++
>  .../python3-pillow/CVE-2026-112900.patch      |  59 ++
>  .../python/python3-pillow_12.2.0.bb           |   2 +
>  ...lms_2.0.0.bb =3D> python3-pyhsslms_2.0.1.bb} |   4 +-
>  .../python/python3-pylint_4.0.5.bb            |   2 +-
>  .../python/python3-python-vlc_3.0.21203.bb    |   2 +-
>  .../python/python3-qface_2.0.13.bb            |   1 +
>  .../python3-sqlparse/CVE-2026-112307.patch    |  98 +++
>  .../python3-sqlparse/CVE-2026-84305.patch     | 119 +++
>  .../python/python3-sqlparse_0.5.5.bb          |   2 +
>  .../python/python3-tornado_6.5.7.bb           |   1 +
>  .../python-blivet/python3-blivet_3.13.2.bb    |   5 +-
>  .../{apache2_2.4.71.bb =3D> apache2_2.4.72.bb}  |   2 +-
>  91 files changed, 3014 insertions(+), 154 deletions(-)
>  rename meta-gnome/recipes-gnome/file-roller/{file-roller_44.7.bb =3D>
> file-roller_44.8.bb} (92%)
>  rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.4.bb =3D>
> libgtop_2.41.5.bb} (85%)
>  create mode 100644
> meta-multimedia/recipes-connectivity/gupnp/gupnp/0001-service-proxy-Keep-=
events-that-arrive-before-the-SUB.patch
>  create mode 100644
> meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-inc=
lude-warning-for-nanosleep.patch
>  rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb =
=3D>
> mbedtls_3.6.8.bb} (98%)
>  rename meta-networking/recipes-connectivity/openfortivpn/{
> openfortivpn_1.24.1.bb =3D> openfortivpn_1.24.2.bb} (93%)
>  delete mode 100644
> meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-Fix-build-with-GCC-1=
5.patch
>  rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.16.bb =3D>
> xl2tpd_1.3.21.bb} (92%)
>  rename meta-networking/recipes-support/memcached/{memcached_1.6.45.bb =
=3D>
> memcached_1.6.46.bb} (95%)
>  create mode 100644
> meta-networking/recipes-support/ntpsec/ntpsec/CVE-2026-121506.patch
>  create mode 100644
> meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-102253.patch
>  rename meta-oe/recipes-connectivity/paho-mqtt-c/{paho-mqtt-c_1.3.16.bb
> =3D> paho-mqtt-c_1.3.17.bb} (90%)
>  rename meta-oe/recipes-crypto/cryptsetup/{cryptsetup_2.8.8.bb =3D>
> cryptsetup_2.8.9.bb} (96%)
>  rename meta-oe/recipes-dbs/lmdb/{lmdb_0.9.35.bb =3D> lmdb_0.9.36.bb} (89=
%)
>  rename meta-oe/recipes-devtools/jwt-cpp/{jwt-cpp_0.7.2.bb =3D>
> jwt-cpp_0.7.3.bb} (82%)
>  rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-22.23 =3D>
> nodejs-oe-cache-22.24}/oe-npm-cache (100%)
>  rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-native_22.23.bb
> =3D> nodejs-oe-cache-native_22.24.bb} (100%)
>  rename meta-oe/recipes-devtools/nodejs/{nodejs_22.23.5.bb =3D>
> nodejs_22.24.0.bb} (99%)
>  rename meta-oe/recipes-devtools/php/{php_8.5.13.bb =3D> php_8.5.14.bb}
> (98%)
>  create mode 100644
> meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
>  rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.8.bb =3D>
> libsdl3-image_3.4.10.bb} (81%)
>  create mode 100644
> meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-c=
lang-only.patch
>  create mode 100644
> meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-reve=
rt-42309b8f.patch
>  rename meta-oe/recipes-shells/dash/{dash_0.5.13.2.bb =3D> dash_0.5.13.3.=
bb}
> (90%)
>  delete mode 100644
> meta-oe/recipes-support/cabextract/libmspack/CVE-2026-110602.patch
>  rename meta-oe/recipes-support/cabextract/{libmspack_0.11alpha.bb =3D>
> libmspack_0.12alpha.bb} (78%)
>  rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb =
=3D>
> python3-a2wsgi_1.10.11.bb} (87%)
>  rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb =3D>
> python3-aenum_3.1.18.bb} (77%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p1.p=
atch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p2.p=
atch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p3.p=
atch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134820_p4.p=
atch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-gunicorn/CVE-2026-134821.patc=
h
>  rename meta-python/recipes-devtools/python/{python3-humanfriendly_10.0.b=
b
> =3D> python3-humanfriendly_10.1.bb} (86%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p1.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p2.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p3.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p4.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p5.pa=
tch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-paramiko/CVE-2026-44405_p6.pa=
tch
>  rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb =3D>
> python3-pid_3.0.5.bb} (79%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112403_CVE-20=
26-112398.patch
>  create mode 100644
> meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch
>  rename meta-python/recipes-devtools/python/{python3-pyhsslms_2.0.0.bb =
=3D>
> python3-pyhsslms_2.0.1.bb} (77%)
>  create mode 100644
> meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-112307.patc=
h
>  create mode 100644
> meta-python/recipes-devtools/python/python3-sqlparse/CVE-2026-84305.patch
>  rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb =3D>
> apache2_2.4.72.bb} (99%)
>
> --
> 2.55.0
>
>

--000000000000549fe606635c59ae
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Lgtm. Installed now.=C2=A0<div dir=3D"auto"><br></div><di=
v dir=3D"auto">Thanks</div><div dir=3D"auto">Khem</div></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Tue, Dec 22, 2026, 10:56=E2=80=AFPM Anuj Mittal &lt;<a href=3D"mailto:=
anuj.mittal@oss.qualcomm.com">anuj.mittal@oss.qualcomm.com</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">Please merge thes=
e changes in wrynose. Tested locally and on autobuilder.<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/buil=
ds/2047" rel=3D"noreferrer noreferrer" target=3D"_blank">https://autobuilde=
r.yoctoproject.org/valkyrie/#/builders/81/builds/2047</a><br>
<br>
The following changes since commit e720cf76b3437f106682805e21e9dfcd0558d6ea=
:<br>
<br>
=C2=A0 vboxguestdrivers: fix vboxvideo build on kernels with restore force =
parameter (2026-12-01 10:37:42 +0530)<br>
<br>
are available in the Git repository at:<br>
<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib" r=
el=3D"noreferrer noreferrer" target=3D"_blank">https://git.openembedded.org=
/meta-openembedded-contrib</a> anujm/wrynose<br>
=C2=A0 <a href=3D"https://git.openembedded.org/meta-openembedded-contrib/lo=
g/?h=3Danujm/wrynose" rel=3D"noreferrer noreferrer" target=3D"_blank">https=
://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/wrynose</a=
><br>
<br>
for you to fetch changes up to bb4179b4cd0fb7ad7774db3c3cf3e1faac2ce915:<br=
>
<br>
=C2=A0 gpsd: fix time_t size on 32 bit kernel (2026-12-22 14:26:51 +0530)<b=
r>
<br>
----------------------------------------------------------------<br>
<br>
Alex Kiernan (1):<br>
=C2=A0 libopus: fix build on ARMv8 AArch32 with GCC<br>
<br>
Anuj Mittal (3):<br>
=C2=A0 php: fix build of the bundled xxHash with -Og<br>
=C2=A0 ttf-google-fira: disable git LFS fetching<br>
=C2=A0 ttf-noto-emoji: disable git LFS fetching<br>
<br>
Ashishkumar Parmar (1):<br>
=C2=A0 python3-paramiko: fix CVE-2026-44405<br>
<br>
Babanpreet Singh (1):<br>
=C2=A0 libsdl3: add alsa-lib to PACKAGECONFIG rdepends<br>
<br>
Bansi Raychura (6):<br>
=C2=A0 samba: Conditionally report CVE-2026-125634<br>
=C2=A0 samba: Conditionally report CVE-2026-125633<br>
=C2=A0 samba: Conditionally report CVE-2026-125627<br>
=C2=A0 python3-gunicorn: fix CVE-2026-134820<br>
=C2=A0 python3-gunicorn: fix CVE-2026-134821<br>
=C2=A0 open-vm-tools: Ignore CVE-2026-123918<br>
<br>
Colin McAllister (1):<br>
=C2=A0 python3-gcovr: Add missing runtime dep<br>
<br>
Devansh Patel (1):<br>
=C2=A0 iperf3: fix CVE-2026-102253<br>
<br>
Harish Sadineni (1):<br>
=C2=A0 bcc: Add python3-pyelftools to RDEPENDS<br>
<br>
Jason Schonberg (2):<br>
=C2=A0 nodejs: upgrade 22.23.5 -&gt; 22.24.0<br>
=C2=A0 php: upgrade 8.5.13 -&gt; 8.5.14<br>
<br>
Joao Marcos Costa (1):<br>
=C2=A0 ntpsec: fix CVE-2026-121506<br>
<br>
Johannes Schneider (2):<br>
=C2=A0 discoverable-disk-image: drop do_unpack deptask<br>
=C2=A0 discoverable-disk-image: stage systemd-repart below WORKDIR<br>
<br>
Jo=C3=A3o Marcos Costa (Schneider Electric) (2):<br>
=C2=A0 ntp: add CVE-2016-1548 to CVE_STATUS_NTP<br>
=C2=A0 ntpsec: add CVE_STATUS for CVE-2016-1548<br>
<br>
Kalmath, Roopa (1):<br>
=C2=A0 python3-pillow:fix CVE-2026-112403 CVE-2026-112398<br>
<br>
Khem Raj (40):<br>
=C2=A0 mbedtls: upgrade 3.6.6 -&gt; 3.6.7<br>
=C2=A0 ledmon: Fix LICENSE<br>
=C2=A0 ostree: Fix LICENSE to LGPL-2.0-or-later<br>
=C2=A0 gcr3: Fix LICENSE<br>
=C2=A0 gtkperf: Fix LICENSE to GPL-2.0-only<br>
=C2=A0 evemu-tools: Fix LICENSE<br>
=C2=A0 log4c: Fix LICENSE to LGPL-2.1-only<br>
=C2=A0 cxxtest: Fix LICENSE to LGPL-3.0-only<br>
=C2=A0 libyui: Fix LICENSE to LGPL-2.1-only OR LGPL-3.0-only<br>
=C2=A0 gnome-settings-daemon: Fix LICENSE<br>
=C2=A0 libpanel: Fix LICENSE<br>
=C2=A0 gupnp-dlna: Fix LICENSE to LGPL-2.0-or-later<br>
=C2=A0 gupnp-igd: Fix LICENSE to LGPL-2.1-or-later<br>
=C2=A0 libesmtp: Fix LICENSE to LGPL-2.1-or-later<br>
=C2=A0 python3-pylint: Fix LICENSE to GPL-2.0-or-later<br>
=C2=A0 python3-python-vlc: Fix LICENSE to LGPL-2.1-or-later<br>
=C2=A0 python3-blivet: Fix LICENSE<br>
=C2=A0 lmdb: upgrade 0.9.35 -&gt; 0.9.36<br>
=C2=A0 volume-key: Fetch the release tarball from Debian<br>
=C2=A0 mbedtls: upgrade 3.6.7 -&gt; 3.6.8<br>
=C2=A0 fswebcam: Fetch from codeberg<br>
=C2=A0 file-roller: upgrade 44.7 -&gt; 44.8<br>
=C2=A0 xl2tpd: upgrade 1.3.16 -&gt; 1.3.20<br>
=C2=A0 cryptsetup: upgrade 2.8.8 -&gt; 2.8.9<br>
=C2=A0 jwt-cpp: upgrade 0.7.2 -&gt; 0.7.3<br>
=C2=A0 openfortivpn: upgrade 1.24.1 -&gt; 1.24.2<br>
=C2=A0 xl2tpd: upgrade 1.3.20 -&gt; 1.3.21<br>
=C2=A0 memcached: upgrade 1.6.45 -&gt; 1.6.46<br>
=C2=A0 libsdl3-image: Upgrade 3.4.8 -&gt; 3.4.10<br>
=C2=A0 python3-qface: Add missing python3-coloredlogs dependency<br>
=C2=A0 libao: Fix the PulseAudio plugin build<br>
=C2=A0 python3-pyhsslms: Upgrade 2.0.0 -&gt; 2.0.1<br>
=C2=A0 python3-a2wsgi: Upgrade 1.10.10 -&gt; 1.10.11<br>
=C2=A0 python3-humanfriendly: Upgrade 10.0 -&gt; 10.1<br>
=C2=A0 gupnp: Keep events that arrive before the SUBSCRIBE response<br>
=C2=A0 libgtop: Upgrade 2.41.4 -&gt; 2.41.5<br>
=C2=A0 apache2: Upgrade 2.4.71 -&gt; 2.4.72<br>
=C2=A0 python3-aenum: Upgrade 3.1.17 -&gt; 3.1.18<br>
=C2=A0 python3-pid: Upgrade 3.0.4 -&gt; 3.0.5<br>
=C2=A0 paho-mqtt-c: Upgrade 1.3.16 -&gt; 1.3.17<br>
<br>
Krzysztof Kaszubski (1):<br>
=C2=A0 gpsd: fix time_t size on 32 bit kernel<br>
<br>
Leon Anavi (2):<br>
=C2=A0 libmspack: Upgrade 0.11alpha -&gt; 0.12alpha<br>
=C2=A0 mimic: Fix HOMEPAGE<br>
<br>
Poornima Lokesh (1):<br>
=C2=A0 python3-pillow: fix CVE-2026-112900<br>
<br>
Thomas Roos (1):<br>
=C2=A0 python3-orjson: drop maturin and mypy from RDEPENDS<br>
<br>
Thomas Vandenabeele (1):<br>
=C2=A0 syslog-ng: use /run in the tmpfiles.d drop-in<br>
<br>
Virendrasinh Chauhan (1):<br>
=C2=A0 rsyslog: fix CVE-2026-129837<br>
<br>
Wang Mingyu (1):<br>
=C2=A0 dash: upgrade 0.5.13.2 -&gt; 0.5.13.3<br>
<br>
Yogita Urade (3):<br>
=C2=A0 python3-tornado: set status for CVE-2026-137540<br>
=C2=A0 python3-sqlparse: Fix CVE-2026-84305<br>
=C2=A0 python3-sqlparse: Fix CVE-2026-112307<br>
<br>
=C2=A0...<a href=3D"http://ile-roller_44.7.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">ile-roller_44.7.bb</a> =3D&gt; <a href=3D"http://file-r=
oller_44.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">file-roller_=
44.8.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../<a href=3D"http://gnome-settings-daemon_49.1.bb" rel=3D"noreferre=
r noreferrer" target=3D"_blank">gnome-settings-daemon_49.1.bb</a>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +-<br>
=C2=A0.../{<a href=3D"http://libgtop_2.41.4.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">libgtop_2.41.4.bb</a> =3D&gt; <a href=3D"http://libgto=
p_2.41.5.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libgtop_2.41.5=
.bb</a>}=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../recipes-gnome/libpanel/<a href=3D"http://libpanel_1.10.4.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">libpanel_1.10.4.bb</a> |=C2=A0=
 =C2=A02 +-<br>
=C2=A0.../gupnp/<a href=3D"http://gupnp-dlna_0.12.0.bb" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">gupnp-dlna_0.12.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../gupnp/<a href=3D"http://gupnp-igd_1.6.0.bb" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">gupnp-igd_1.6.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0...ep-events-that-arrive-before-the-SUB.patch | 167 ++++<br>
=C2=A0.../gupnp/<a href=3D"http://gupnp_1.6.10.bb" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">gupnp_1.6.10.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A04 +-<br>
=C2=A0.../fswebcam/<a href=3D"http://fswebcam_20200725.bb" rel=3D"noreferre=
r noreferrer" target=3D"_blank">fswebcam_20200725.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A04 +-<br>
=C2=A0...issing-include-warning-for-nanosleep.patch |=C2=A0 24 +<br>
=C2=A0.../recipes-multimedia/libao/<a href=3D"http://libao_1.2.0.bb" rel=3D=
"noreferrer noreferrer" target=3D"_blank">libao_1.2.0.bb</a>=C2=A0 =C2=A0|=
=C2=A0 =C2=A06 +-<br>
=C2=A0.../recipes-multimedia/mimic/<a href=3D"http://mimic_1.3.0.1.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">mimic_1.3.0.1.bb</a> |=C2=A0 =
=C2=A02 +-<br>
=C2=A0.../{<a href=3D"http://mbedtls_3.6.6.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">mbedtls_3.6.6.bb</a> =3D&gt; <a href=3D"http://mbedtls_=
3.6.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">mbedtls_3.6.8.bb<=
/a>}=C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0...<a href=3D"http://tivpn_1.24.1.bb" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">tivpn_1.24.1.bb</a> =3D&gt; <a href=3D"http://openfortivpn=
_1.24.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">openfortivpn_1.=
24.2.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../samba/<a href=3D"http://samba_4.23.11.bb" rel=3D"noreferrer noref=
errer" target=3D"_blank">samba_4.23.11.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A03 +<br>
=C2=A0.../xl2tpd/0001-Fix-build-with-GCC-15.patch=C2=A0 =C2=A0|=C2=A0 39 -<=
br>
=C2=A0.../{<a href=3D"http://xl2tpd_1.3.16.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">xl2tpd_1.3.16.bb</a> =3D&gt; <a href=3D"http://xl2tpd_1=
.3.21.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">xl2tpd_1.3.21.bb<=
/a>}=C2=A0 =C2=A0 |=C2=A0 =C2=A06 +-<br>
=C2=A0.../libesmtp/<a href=3D"http://libesmtp_1.1.0.bb" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">libesmtp_1.1.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0...<a href=3D"http://emcached_1.6.45.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">emcached_1.6.45.bb</a> =3D&gt; <a href=3D"http://memcac=
hed_1.6.46.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">memcached_1.=
6.46.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../recipes-support/ntp/<a href=3D"http://ntp_4.2.8p18.bb" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">ntp_4.2.8p18.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A0.../ntpsec/ntpsec/CVE-2026-121506.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 52 ++<br>
=C2=A0.../recipes-support/ntpsec/<a href=3D"http://ntpsec_1.2.4.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">ntpsec_1.2.4.bb</a>=C2=A0 =C2=A0 |=
=C2=A0 =C2=A03 +<br>
=C2=A0.../open-vm-tools/<a href=3D"http://open-vm-tools_13.0.10.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">open-vm-tools_13.0.10.bb</a>=C2=A0=
 =C2=A0 |=C2=A0 =C2=A01 +<br>
=C2=A0.../classes/discoverable-disk-image.bbclass=C2=A0 =C2=A0|=C2=A0 15 +-=
<br>
=C2=A0.../recipes-devtools/bcc/<a href=3D"http://bcc_0.36.1.bb" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">bcc_0.36.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../iperf3/iperf3/CVE-2026-102253.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 63 ++<br>
=C2=A0.../recipes-benchmark/iperf3/<a href=3D"http://iperf3_3.21.bb" rel=3D=
"noreferrer noreferrer" target=3D"_blank">iperf3_3.21.bb</a>=C2=A0 =C2=A0|=
=C2=A0 =C2=A01 +<br>
=C2=A0meta-oe/recipes-bsp/ledmon/<a href=3D"http://ledmon_1.1.0.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">ledmon_1.1.0.bb</a>=C2=A0 =C2=A0 |=
=C2=A0 =C2=A05 +-<br>
=C2=A0...<a href=3D"http://mqtt-c_1.3.16.bb" rel=3D"noreferrer noreferrer" =
target=3D"_blank">mqtt-c_1.3.16.bb</a> =3D&gt; <a href=3D"http://paho-mqtt-=
c_1.3.17.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">paho-mqtt-c_1.=
3.17.bb</a>} |=C2=A0 =C2=A03 +-<br>
=C2=A0...<a href=3D"http://ryptsetup_2.8.8.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">ryptsetup_2.8.8.bb</a> =3D&gt; <a href=3D"http://crypts=
etup_2.8.9.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">cryptsetup_2=
.8.9.bb</a>} |=C2=A0 =C2=A05 +-<br>
=C2=A0.../lmdb/{<a href=3D"http://lmdb_0.9.35.bb" rel=3D"noreferrer norefer=
rer" target=3D"_blank">lmdb_0.9.35.bb</a> =3D&gt; <a href=3D"http://lmdb_0.=
9.36.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">lmdb_0.9.36.bb</a>=
}=C2=A0 =C2=A0|=C2=A0 =C2=A05 +-<br>
=C2=A0.../{<a href=3D"http://jwt-cpp_0.7.2.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">jwt-cpp_0.7.2.bb</a> =3D&gt; <a href=3D"http://jwt-cpp_=
0.7.3.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">jwt-cpp_0.7.3.bb<=
/a>}=C2=A0 =C2=A0 |=C2=A0 =C2=A03 +-<br>
=C2=A0.../oe-npm-cache=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A00<br>
=C2=A0....<a href=3D"http://23.bb" rel=3D"noreferrer noreferrer" target=3D"=
_blank">23.bb</a> =3D&gt; <a href=3D"http://nodejs-oe-cache-native_22.24.bb=
" rel=3D"noreferrer noreferrer" target=3D"_blank">nodejs-oe-cache-native_22=
.24.bb</a>} |=C2=A0 =C2=A00<br>
=C2=A0.../{<a href=3D"http://nodejs_22.23.5.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">nodejs_22.23.5.bb</a> =3D&gt; <a href=3D"http://nodejs=
_22.24.0.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">nodejs_22.24.0=
.bb</a>}=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../php/{<a href=3D"http://php_8.5.13.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">php_8.5.13.bb</a> =3D&gt; <a href=3D"http://php_8.5.14=
.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">php_8.5.14.bb</a>}=C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A05 +-<br>
=C2=A0.../recipes-extended/ostree/<a href=3D"http://ostree_2026.1.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">ostree_2026.1.bb</a>=C2=A0 |=
=C2=A0 =C2=A02 +-<br>
=C2=A0.../rsyslog/rsyslog/CVE-2026-129837.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
96 +++<br>
=C2=A0.../rsyslog/<a href=3D"http://rsyslog_8.2512.0.bb" rel=3D"noreferrer =
noreferrer" target=3D"_blank">rsyslog_8.2512.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A0.../volume_key/<a href=3D"http://volume-key_0.3.12.bb" rel=3D"norefer=
rer noreferrer" target=3D"_blank">volume-key_0.3.12.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A07 +-<br>
=C2=A0meta-oe/recipes-gnome/gcr/<a href=3D"http://gcr3_3.41.2.bb" rel=3D"no=
referrer noreferrer" target=3D"_blank">gcr3_3.41.2.bb</a>=C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../recipes-graphics/gtkperf/<a href=3D"http://gtkperf_0.40.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">gtkperf_0.40.bb</a>=C2=A0 |=C2=
=A0 =C2=A02 +-<br>
=C2=A0...<a href=3D"http://image_3.4.8.bb" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">image_3.4.8.bb</a> =3D&gt; <a href=3D"http://libsdl3-image_=
3.4.10.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libsdl3-image_3.=
4.10.bb</a>} |=C2=A0 =C2=A04 +-<br>
=C2=A0.../recipes-graphics/libsdl3/<a href=3D"http://libsdl3_3.4.8.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">libsdl3_3.4.8.bb</a> |=C2=A0 =
=C2=A02 +-<br>
=C2=A0.../libyui/<a href=3D"http://libyui-ncurses_4.6.2.bb" rel=3D"noreferr=
er noreferrer" target=3D"_blank">libyui-ncurses_4.6.2.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../recipes-graphics/libyui/<a href=3D"http://libyui_4.6.2.bb" rel=3D=
"noreferrer noreferrer" target=3D"_blank">libyui_4.6.2.bb</a>=C2=A0 =C2=A0|=
=C2=A0 =C2=A02 +-<br>
=C2=A0.../ttf-fonts/<a href=3D"http://ttf-google-fira.bb" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">ttf-google-fira.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 10 +-<br>
=C2=A0.../ttf-fonts/<a href=3D"http://ttf-noto-emoji_20200916.bb" rel=3D"no=
referrer noreferrer" target=3D"_blank">ttf-noto-emoji_20200916.bb</a>=C2=A0=
 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0...1-Use-vcvtaq_s32_f32-with-clang-only.patch |=C2=A0 32 +<br>
=C2=A0.../libopus/<a href=3D"http://libopus_1.6.1.bb" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">libopus_1.6.1.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A04 +-<br>
=C2=A0...e-ntpshm.h-Partially-revert-42309b8f.patch |=C2=A0 53 ++<br>
=C2=A0.../recipes-navigation/gpsd/<a href=3D"http://gpsd_3.27.5.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">gpsd_3.27.5.bb</a>=C2=A0 =C2=A0 |=
=C2=A0 =C2=A01 +<br>
=C2=A0.../{<a href=3D"http://dash_0.5.13.2.bb" rel=3D"noreferrer noreferrer=
" target=3D"_blank">dash_0.5.13.2.bb</a> =3D&gt; <a href=3D"http://dash_0.5=
.13.3.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">dash_0.5.13.3.bb<=
/a>}=C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../libmspack/CVE-2026-110602.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 41 -<br>
=C2=A0...<a href=3D"http://ck_0.11alpha.bb" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">ck_0.11alpha.bb</a> =3D&gt; <a href=3D"http://libmspack_0.=
12alpha.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libmspack_0.12a=
lpha.bb</a>} |=C2=A0 =C2=A06 +-<br>
=C2=A0.../evemu-tools/<a href=3D"http://evemu-tools_git.bb" rel=3D"noreferr=
er noreferrer" target=3D"_blank">evemu-tools_git.bb</a>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A05 +-<br>
=C2=A0meta-oe/recipes-support/log4c/<a href=3D"http://log4c_1.2.4.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">log4c_1.2.4.bb</a>=C2=A0 |=C2=
=A0 =C2=A02 +-<br>
=C2=A0.../syslog-ng/files/syslog-ng-tmp.conf=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A02 +-<br>
=C2=A0meta-oe/recipes-test/cxxtest/<a href=3D"http://cxxtest_4.4.bb" rel=3D=
"noreferrer noreferrer" target=3D"_blank">cxxtest_4.4.bb</a>=C2=A0 =C2=A0|=
=C2=A0 =C2=A02 +-<br>
=C2=A0...<a href=3D"http://i_1.10.10.bb" rel=3D"noreferrer noreferrer" targ=
et=3D"_blank">i_1.10.10.bb</a> =3D&gt; <a href=3D"http://python3-a2wsgi_1.1=
0.11.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-a2wsgi_1.1=
0.11.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0...<a href=3D"http://enum_3.1.17.bb" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">enum_3.1.17.bb</a> =3D&gt; <a href=3D"http://python3-aenum_=
3.1.18.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-aenum_3.=
1.18.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../python/<a href=3D"http://python3-gcovr_8.6.bb" rel=3D"noreferrer =
noreferrer" target=3D"_blank">python3-gcovr_8.6.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A0.../python3-gunicorn/CVE-2026-134820_p1.patch |=C2=A0 95 +++<br>
=C2=A0.../python3-gunicorn/CVE-2026-134820_p2.patch | 106 +++<br>
=C2=A0.../python3-gunicorn/CVE-2026-134820_p3.patch |=C2=A0 79 ++<br>
=C2=A0.../python3-gunicorn/CVE-2026-134820_p4.patch | 112 +++<br>
=C2=A0.../python3-gunicorn/CVE-2026-134821.patch=C2=A0 =C2=A0 | 217 +++++<b=
r>
=C2=A0.../python/<a href=3D"http://python3-gunicorn_25.3.0.bb" rel=3D"noref=
errer noreferrer" target=3D"_blank">python3-gunicorn_25.3.0.bb</a>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A05 +<br>
=C2=A0..._<a href=3D"http://10.0.bb" rel=3D"noreferrer noreferrer" target=
=3D"_blank">10.0.bb</a> =3D&gt; <a href=3D"http://python3-humanfriendly_10.=
1.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-humanfriendly=
_10.1.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../python/<a href=3D"http://python3-orjson_3.11.8.bb" rel=3D"norefer=
rer noreferrer" target=3D"_blank">python3-orjson_3.11.8.bb</a>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 -<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p1.patch=C2=A0 | 769 ++++++++++++=
++++++<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p2.patch=C2=A0 | 187 +++++<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p3.patch=C2=A0 | 108 +++<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p4.patch=C2=A0 | 250 ++++++<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p5.patch=C2=A0 |=C2=A0 60 ++<br>
=C2=A0.../python3-paramiko/CVE-2026-44405_p6.patch=C2=A0 |=C2=A0 60 ++<br>
=C2=A0.../python/<a href=3D"http://python3-paramiko_4.0.0.bb" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">python3-paramiko_4.0.0.bb</a>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A09 +<br>
=C2=A0...<a href=3D"http://hon3-pid_3.0.4.bb" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">hon3-pid_3.0.4.bb</a> =3D&gt; <a href=3D"http://python3-=
pid_3.0.5.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-pid_3=
.0.5.bb</a>} |=C2=A0 =C2=A02 +-<br>
=C2=A0.../CVE-2026-112403_CVE-2026-112398.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
80 ++<br>
=C2=A0.../python3-pillow/CVE-2026-112900.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
59 ++<br>
=C2=A0.../python/<a href=3D"http://python3-pillow_12.2.0.bb" rel=3D"norefer=
rer noreferrer" target=3D"_blank">python3-pillow_12.2.0.bb</a>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br>
=C2=A0...<a href=3D"http://lms_2.0.0.bb" rel=3D"noreferrer noreferrer" targ=
et=3D"_blank">lms_2.0.0.bb</a> =3D&gt; <a href=3D"http://python3-pyhsslms_2=
.0.1.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-pyhsslms_2=
.0.1.bb</a>} |=C2=A0 =C2=A04 +-<br>
=C2=A0.../python/<a href=3D"http://python3-pylint_4.0.5.bb" rel=3D"noreferr=
er noreferrer" target=3D"_blank">python3-pylint_4.0.5.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../python/<a href=3D"http://python3-python-vlc_3.0.21203.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">python3-python-vlc_3.0.21203.bb</a=
>=C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0.../python/<a href=3D"http://python3-qface_2.0.13.bb" rel=3D"noreferr=
er noreferrer" target=3D"_blank">python3-qface_2.0.13.bb</a>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A01 +<br>
=C2=A0.../python3-sqlparse/CVE-2026-112307.patch=C2=A0 =C2=A0 |=C2=A0 98 ++=
+<br>
=C2=A0.../python3-sqlparse/CVE-2026-84305.patch=C2=A0 =C2=A0 =C2=A0| 119 ++=
+<br>
=C2=A0.../python/<a href=3D"http://python3-sqlparse_0.5.5.bb" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">python3-sqlparse_0.5.5.bb</a>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +<br>
=C2=A0.../python/<a href=3D"http://python3-tornado_6.5.7.bb" rel=3D"norefer=
rer noreferrer" target=3D"_blank">python3-tornado_6.5.7.bb</a>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 +<br>
=C2=A0.../python-blivet/<a href=3D"http://python3-blivet_3.13.2.bb" rel=3D"=
noreferrer noreferrer" target=3D"_blank">python3-blivet_3.13.2.bb</a>=C2=A0=
 =C2=A0 |=C2=A0 =C2=A05 +-<br>
=C2=A0.../{<a href=3D"http://apache2_2.4.71.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">apache2_2.4.71.bb</a> =3D&gt; <a href=3D"http://apache=
2_2.4.72.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">apache2_2.4.72=
.bb</a>}=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A091 files changed, 3014 insertions(+), 154 deletions(-)<br>
=C2=A0rename meta-gnome/recipes-gnome/file-roller/{<a href=3D"http://file-r=
oller_44.7.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">file-roller_=
44.7.bb</a> =3D&gt; <a href=3D"http://file-roller_44.8.bb" rel=3D"noreferre=
r noreferrer" target=3D"_blank">file-roller_44.8.bb</a>} (92%)<br>
=C2=A0rename meta-gnome/recipes-gnome/libgtop/{<a href=3D"http://libgtop_2.=
41.4.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libgtop_2.41.4.bb<=
/a> =3D&gt; <a href=3D"http://libgtop_2.41.5.bb" rel=3D"noreferrer noreferr=
er" target=3D"_blank">libgtop_2.41.5.bb</a>} (85%)<br>
=C2=A0create mode 100644 meta-multimedia/recipes-connectivity/gupnp/gupnp/0=
001-service-proxy-Keep-events-that-arrive-before-the-SUB.patch<br>
=C2=A0create mode 100644 meta-multimedia/recipes-multimedia/libao/libao/000=
1-pulse-fix-missing-include-warning-for-nanosleep.patch<br>
=C2=A0rename meta-networking/recipes-connectivity/mbedtls/{<a href=3D"http:=
//mbedtls_3.6.6.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">mbedtls=
_3.6.6.bb</a> =3D&gt; <a href=3D"http://mbedtls_3.6.8.bb" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">mbedtls_3.6.8.bb</a>} (98%)<br>
=C2=A0rename meta-networking/recipes-connectivity/openfortivpn/{<a href=3D"=
http://openfortivpn_1.24.1.bb" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">openfortivpn_1.24.1.bb</a> =3D&gt; <a href=3D"http://openfortivpn_1.24.=
2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">openfortivpn_1.24.2.b=
b</a>} (93%)<br>
=C2=A0delete mode 100644 meta-networking/recipes-protocols/xl2tpd/xl2tpd/00=
01-Fix-build-with-GCC-15.patch<br>
=C2=A0rename meta-networking/recipes-protocols/xl2tpd/{<a href=3D"http://xl=
2tpd_1.3.16.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">xl2tpd_1.3.=
16.bb</a> =3D&gt; <a href=3D"http://xl2tpd_1.3.21.bb" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">xl2tpd_1.3.21.bb</a>} (92%)<br>
=C2=A0rename meta-networking/recipes-support/memcached/{<a href=3D"http://m=
emcached_1.6.45.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">memcach=
ed_1.6.45.bb</a> =3D&gt; <a href=3D"http://memcached_1.6.46.bb" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">memcached_1.6.46.bb</a>} (95%)<br>
=C2=A0create mode 100644 meta-networking/recipes-support/ntpsec/ntpsec/CVE-=
2026-121506.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-1=
02253.patch<br>
=C2=A0rename meta-oe/recipes-connectivity/paho-mqtt-c/{<a href=3D"http://pa=
ho-mqtt-c_1.3.16.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">paho-m=
qtt-c_1.3.16.bb</a> =3D&gt; <a href=3D"http://paho-mqtt-c_1.3.17.bb" rel=3D=
"noreferrer noreferrer" target=3D"_blank">paho-mqtt-c_1.3.17.bb</a>} (90%)<=
br>
=C2=A0rename meta-oe/recipes-crypto/cryptsetup/{<a href=3D"http://cryptsetu=
p_2.8.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">cryptsetup_2.8.=
8.bb</a> =3D&gt; <a href=3D"http://cryptsetup_2.8.9.bb" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">cryptsetup_2.8.9.bb</a>} (96%)<br>
=C2=A0rename meta-oe/recipes-dbs/lmdb/{<a href=3D"http://lmdb_0.9.35.bb" re=
l=3D"noreferrer noreferrer" target=3D"_blank">lmdb_0.9.35.bb</a> =3D&gt; <a=
 href=3D"http://lmdb_0.9.36.bb" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">lmdb_0.9.36.bb</a>} (89%)<br>
=C2=A0rename meta-oe/recipes-devtools/jwt-cpp/{<a href=3D"http://jwt-cpp_0.=
7.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">jwt-cpp_0.7.2.bb</a=
> =3D&gt; <a href=3D"http://jwt-cpp_0.7.3.bb" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">jwt-cpp_0.7.3.bb</a>} (82%)<br>
=C2=A0rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-22.23 =3D&gt;=
 nodejs-oe-cache-22.24}/oe-npm-cache (100%)<br>
=C2=A0rename meta-oe/recipes-devtools/nodejs/{<a href=3D"http://nodejs-oe-c=
ache-native_22.23.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">nodej=
s-oe-cache-native_22.23.bb</a> =3D&gt; <a href=3D"http://nodejs-oe-cache-na=
tive_22.24.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">nodejs-oe-ca=
che-native_22.24.bb</a>} (100%)<br>
=C2=A0rename meta-oe/recipes-devtools/nodejs/{<a href=3D"http://nodejs_22.2=
3.5.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">nodejs_22.23.5.bb</=
a> =3D&gt; <a href=3D"http://nodejs_22.24.0.bb" rel=3D"noreferrer noreferre=
r" target=3D"_blank">nodejs_22.24.0.bb</a>} (99%)<br>
=C2=A0rename meta-oe/recipes-devtools/php/{<a href=3D"http://php_8.5.13.bb"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">php_8.5.13.bb</a> =3D&gt; =
<a href=3D"http://php_8.5.14.bb" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">php_8.5.14.bb</a>} (98%)<br>
=C2=A0create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-=
129837.patch<br>
=C2=A0rename meta-oe/recipes-graphics/libsdl3/{<a href=3D"http://libsdl3-im=
age_3.4.8.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libsdl3-image=
_3.4.8.bb</a> =3D&gt; <a href=3D"http://libsdl3-image_3.4.10.bb" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">libsdl3-image_3.4.10.bb</a>} (81%)<br=
>
=C2=A0create mode 100644 meta-oe/recipes-multimedia/libopus/libopus/0001-Us=
e-vcvtaq_s32_f32-with-clang-only.patch<br>
=C2=A0create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-=
ntpshm.h-Partially-revert-42309b8f.patch<br>
=C2=A0rename meta-oe/recipes-shells/dash/{<a href=3D"http://dash_0.5.13.2.b=
b" rel=3D"noreferrer noreferrer" target=3D"_blank">dash_0.5.13.2.bb</a> =3D=
&gt; <a href=3D"http://dash_0.5.13.3.bb" rel=3D"noreferrer noreferrer" targ=
et=3D"_blank">dash_0.5.13.3.bb</a>} (90%)<br>
=C2=A0delete mode 100644 meta-oe/recipes-support/cabextract/libmspack/CVE-2=
026-110602.patch<br>
=C2=A0rename meta-oe/recipes-support/cabextract/{<a href=3D"http://libmspac=
k_0.11alpha.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">libmspack_0=
.11alpha.bb</a> =3D&gt; <a href=3D"http://libmspack_0.12alpha.bb" rel=3D"no=
referrer noreferrer" target=3D"_blank">libmspack_0.12alpha.bb</a>} (78%)<br=
>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-a2wsgi_1.10.10.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3=
-a2wsgi_1.10.10.bb</a> =3D&gt; <a href=3D"http://python3-a2wsgi_1.10.11.bb"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">python3-a2wsgi_1.10.11.bb<=
/a>} (87%)<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-aenum_3.1.17.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-a=
enum_3.1.17.bb</a> =3D&gt; <a href=3D"http://python3-aenum_3.1.18.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">python3-aenum_3.1.18.bb</a>} (=
77%)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134820_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134820_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134820_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134820_p4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-gunico=
rn/CVE-2026-134821.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-humanfriendly_10.0.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">pyt=
hon3-humanfriendly_10.0.bb</a> =3D&gt; <a href=3D"http://python3-humanfrien=
dly_10.1.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-humanf=
riendly_10.1.bb</a>} (86%)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p1.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p2.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p3.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p4.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p5.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-parami=
ko/CVE-2026-44405_p6.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-pid_3.0.4.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3-pid_=
3.0.4.bb</a> =3D&gt; <a href=3D"http://python3-pid_3.0.5.bb" rel=3D"norefer=
rer noreferrer" target=3D"_blank">python3-pid_3.0.5.bb</a>} (79%)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112403_CVE-2026-112398.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-pillow=
/CVE-2026-112900.patch<br>
=C2=A0rename meta-python/recipes-devtools/python/{<a href=3D"http://python3=
-pyhsslms_2.0.0.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">python3=
-pyhsslms_2.0.0.bb</a> =3D&gt; <a href=3D"http://python3-pyhsslms_2.0.1.bb"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">python3-pyhsslms_2.0.1.bb<=
/a>} (77%)<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-sqlpar=
se/CVE-2026-112307.patch<br>
=C2=A0create mode 100644 meta-python/recipes-devtools/python/python3-sqlpar=
se/CVE-2026-84305.patch<br>
=C2=A0rename meta-webserver/recipes-httpd/apache2/{<a href=3D"http://apache=
2_2.4.71.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">apache2_2.4.71=
.bb</a> =3D&gt; <a href=3D"http://apache2_2.4.72.bb" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">apache2_2.4.72.bb</a>} (99%)<br>
<br>
-- <br>
2.55.0<br>
<br>
</blockquote></div>

--000000000000549fe606635c59ae--
