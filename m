Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8966.1798600388208378224
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 19:13:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nkRiD6g9;
 spf=pass (domain: gmail.com, ip: 209.85.216.49, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1645713a91.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 19:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600387; x=1799205187; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3MwlfGNDkAUuFWjtwNoWlU+raVALCy0l6CjuB+DpyE=;
        b=nkRiD6g9AJ3f8EQTAphrJ3gFelXv4dX4XX0eq+iF+zhmsKQMZ0aSaLyJJtQGRwjZ5J
         AwixVslx8jUlCAHlc0oJm+AXkqvBxrOKuAQ1JzSQu2xg/3T2v3Pk+uOykl+bUBpwUG49
         49li/c1HO0LHVuz9pBNU15HL4zrmuCea6EewXwpiuQ9fnw//P93rIUDUU7XUW7ouB7G4
         DbEeuf0lhtUnh8pSzt0VFZ3E5R2kjjNLjBPnc26xoTy7t+G8UjnHNySaeSvsy7eMTdex
         79a9UoDj1lNGR9IjzRd36uofm7W/pIC3rKH99aa3vqe0d8THQrHEtTheaC7Ux02qXqa2
         U3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600387; x=1799205187;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3MwlfGNDkAUuFWjtwNoWlU+raVALCy0l6CjuB+DpyE=;
        b=06MfwiwEGZ0n+7lRQq8j2ZKRGOh1fcX/JMTPpRd3Enk91PHjhvKvP3B/yRGnGP1fhQ
         TQmh+PpXkyLBYW9ecNUW+9SpNuuJgjB/NkEkKSpbm4QvSdIC+OJ5LPCUQTB+dsOFEVcM
         D9SCqQJ8AMmp301o6voayLp5jNRH9mQ5VW/LgdYRKmhjvm7djvIBujFWhWhVQRtWWeet
         rbWLCt6ZqZbE2nPcOtlGZXrAwG0AW5WD/lKo5O25t1i7F0paB/TIwpy1RAAQaJz/b50K
         Op3EFIscheG9dhZWzFMKV/F9LqSaMq/XpewHOObJGcO3oU2yQVe8vdl9KVjtSO2BbZr4
         4gAw==
X-Gm-Message-State: AB4q+uHBXzieHjBsNU2xEIRXAlz9YJvF5W+e0rue2ebSc5FXDbukZ4kG
	ZesY7KrS5DD27ACllsEjjqbEJFafWC9VvXPnijZbOM8ag1TW+jQ+a7QTbiKVTbWP
X-Gm-Gg: AZFdTZe8CJw9FMqZHF50GXyBH8g+wCARCgrLWwTgSjXEZy7lDjTRj4VKwBeRXVla52g
	VwLiO0R7nibLiyLfUuwGdnkeAQssDvNhGQSwjeoTsBuyzA0g+R+ClUuQMWUX7NEG5m4euQRGVT9
	jEyIvaDr1JW+vjFCT4pp3R7gcR4vNC5lJfsdqQUohf/tEOGCjCJ2umdohYr6M0VBbHfSbVMYXqh
	4kmeWNHJWbsUas/4AQn4sE4qFG1y86kksu0UtCDsRzzaDqSi/rLMG1Oni5hULeBg3h5eLuBLxBX
	tEGF8oBJVba0vQIm6nhkvKatmPiXk6uhqj9upKjtlqHKQ9phslFHnorUcyB1uzRocgZO0uQkfCG
	sf9nCCw9tLE0utb2I/Zmhad4iyjgem647UewWUaQ1C1bQ7mi2d9zG47fp9swt5O+gmASLH80jw+
	tHdm7BUkTVvc2ROFL8JnCUbRlNSmiE4eIUjj51z6sUfFMtI+IsZ4I68xJh2GWP49WG+WP5Urmep
	c+GCc6YtbodjXk3Nx9Hu2E7JpXjUwl16BEAvqQNv98RP4+56+i5oHi7ZKw5+8mJxY3T8EbH43E2
	2pNCgZHP9ATcPHOxeE7OGTl7N5NssngBc6Ss6tDKkNWnJ+7Owo0tS8bETzbZdZMhQ9ZTEwKfrjm
	5tjt5lOH3UKXm0iGlqah/FLKGpeu8k+CN2lBlFOZwm5bv
X-Received: by 2002:a17:90a:9513:b0:3bb:746c:b4b1 with SMTP id 98e67ed59e1d1-3bbbaf8e8d5mr14738995a91.3.1798600387212;
        Tue, 29 Dec 2026 19:13:07 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm8301269a91.1.2026.12.29.19.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:13:06 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [blacksail][PATCH 00/78] Blacksail pull request
Date: Wed, 30 Dec 2026 16:12:57 +1300
Message-ID: <cover.1798600144.git.ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 03:13:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135168

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Please merge these changes in blacksail. Tested locally and on autobuilder.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2049

The following changes since commit ead6eacf6420ac9ba8695776dcd5208721ea6a88:

  pcp: apply htop header race fix to native build too (2026-12-08 20:08:51 +1300)

are available in the Git repository at:

  https://git.openembedded.org/meta-openembedded-contrib ankurt/blacksail
  https://git.openembedded.org/meta-openembedded-contrib/log/?h=ankurt/blacksail

for you to fetch changes up to 951cc1d02c1adff1897c95c5de9c3f55c21ced43:

  coremark-pro: Fix races in parallel builds (2026-12-30 15:06:44 +1300)

----------------------------------------------------------------

Ankur Tyagi (30):
  samba: upgrade 4.23.11 -> 4.23.13
  valkey: upgrade 9.1.4 -> 9.1.5
  php: upgrade 8.5.13 -> 8.5.14
  postgresql: upgrade 18.6 -> 18.7
  assimp: mark CVE-2026-19968 and CVE-2026-19999 fixed
  assimp: patch CVE-2026-19969
  freediameter: patch CVE-2026-154164
  freediameter: patch CVE-2026-150359
  hostapd: patch CVE-2026-151535
  libcdio: patch CVE-2026-146825
  libid3tag: ignore CVE-2026-145361
  libraw: patch CVE-2026-150718
  memcached: patch CVE-2026-151645
  cockpit: upgrade 366.1 -> 366.2
  python3-google-auth: upgrade 2.57.0 -> 2.57.1
  python3-google-api-core: upgrade 2.19.1 -> 2.19.2
  hostapd: patch CVE-2026-156770
  hostapd: patch CVE-2026-156771
  hostapd: patch CVE-2026-156773
  hostapd: patch CVE-2026-156774
  hostapd: patch CVE-2026-156776
  libvncserver: patch CVE-2026-157866
  uftp: upgrade 5.0.4 -> 5.0.5
  ettercap: patch CVE-2026-129431
  ettercap: patch CVE-2026-129432
  ettercap: patch CVE-2026-131853
  ettercap: patch CVE-2026-131854
  ettercap: patch CVE-2026-131855
  geos: upgrade 3.14.1 -> 3.14.2
  geos: patch CVE-2026-137070

Bansi Raychura (1):
  open-vm-tools: Ignore CVE-2026-123918

Daniel Turull (1):
  recipes: use https for SRC_URI

Khem Raj (36):
  apache2: Upgrade 2.4.71 -> 2.4.72
  pgpool2: Upgrade 4.7.3 -> 4.7.4
  unbound: Upgrade 1.26.2 -> 1.26.3
  libspiro: Upgrade 20240903 -> 20261208
  weechat: Upgrade 4.10.5 -> 4.10.6
  krb5: upgrade 1.22.2 -> 1.22.3
  krb5: Fix package name in admin-server RDEPENDS
  krb5: Upgrade 1.22.3 -> 1.22.4
  thin-provisioning-tools: Upgrade 1.3.4 -> 1.3.5
  libiec61850: Upgrade 1.6.2.1 -> 1.6.3
  proftpd: upgrade 1.3.9e -> 1.3.9f
  proftpd: Upgrade 1.3.9f -> 1.3.9g
  gensio: Upgrade 3.0.4 -> 3.0.5
  hostapd: Upgrade 2.12.1 -> 2.12.2
  wolfssl: Upgrade 5.9.4 -> 5.9.6
  iperf3: Upgrade 3.22.1 -> 3.22.2
  krb5: Upgrade 1.22.4 -> 1.22.5
  python3-aenum: Upgrade 3.1.17 -> 3.1.18
  python3-pyppmd: Upgrade 1.3.1 -> 1.3.3
  python3-pid: Upgrade 3.0.4 -> 3.0.5
  python3-eventlet: Upgrade 0.41.3 -> 0.41.4
  python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
  mpich: Upgrade 5.0.2 -> 5.0.3
  v4l2rtspserver: Upgrade 0.3.13 -> 0.3.14
  libopenmpt: Upgrade 0.8.10 -> 0.8.11
  qpdf: Upgrade 12.4.2 -> 12.4.3
  qpdf: Upgrade 12.4.3 -> 12.4.4
  ntfs-3g-ntfsprogs: Upgrade 2026.9.28 -> 2026.11.23
  ntfs-3g-ntfsprogs: upgrade 2026.11.23 -> 2026.11.30
  ntfs-3g-ntfsprogs: Upgrade 2026.11.30 -> 2026.12.17
  wireshark: upgrade 4.6.9 -> 4.6.10
  wireshark: upgrade 4.6.10 -> 4.6.11
  rabbitmq-c: Upgrade 0.18.1 -> 0.18.2
  libmikmod: Upgrade 3.3.17 -> 3.3.18
  geos: Fetch from GitHub releases
  coremark-pro: Fix races in parallel builds

Leon Anavi (6):
  python3-xxhash: Upgrade 4.0.1 -> 4.0.2
  python3-gmpy2: Upgrade 2.3.1 -> 2.3.2
  python3-gevent: Upgrade 26.8.0 -> 26.9.0
  python3-eventlet: Upgrade 0.41.2 -> 0.41.3
  python3-dunamai: Upgrade 1.26.2 -> 1.26.3
  python3-dunamai: Upgrade 1.26.3 -> 1.26.5

Peter Marko (1):
  nginx: upgrade 1.30.8 -> 1.30.9

Peter Tatrai (1):
  dnsmasq: fix CVE-2026-149676

Prasanth R (1):
  exiv2: upgrade 0.28.8 -> 0.28.9

Tanguy Raufflet (1):
  libiec61850: make python bindings optional

 ....28.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} |   4 +-
 ...openmpt_0.8.10.bb => libopenmpt_0.8.11.bb} |   3 +-
 ...c61850_1.6.2.1.bb => libiec61850_1.6.3.bb} |  20 +-
 .../{samba_4.23.11.bb => samba_4.23.13.bb}    |   2 +-
 .../{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb}    |   2 +-
 .../{proftpd_1.3.9e.bb => proftpd_1.3.9g.bb}  |   2 +-
 .../{weechat_4.10.5.bb => weechat_4.10.6.bb}  |   2 +-
 .../freediameter/files/CVE-2026-150359.patch  |  57 ++
 .../freediameter/files/CVE-2026-154164.patch  | 207 ++++++
 .../freediameter/freediameter_1.6.0.bb        |   2 +
 .../recipes-support/dnsmasq/dnsmasq_2.93.bb   |   1 +
 .../dnsmasq/files/CVE-2026-149676.patch       | 164 +++++
 .../ettercap/ettercap_0.8.4.1.bb              |   5 +
 .../ettercap/files/CVE-2026-129431.patch      |  98 +++
 .../ettercap/files/CVE-2026-129432.patch      | 113 ++++
 .../ettercap/files/CVE-2026-131853.patch      |  96 +++
 .../ettercap/files/CVE-2026-131854.patch      |  82 +++
 .../ettercap/files/CVE-2026-131855.patch      |  40 ++
 .../memcached/memcached/CVE-2026-151645.patch | 107 +++
 .../memcached/memcached_1.6.45.bb             |   4 +-
 .../open-vm-tools/open-vm-tools_13.0.10.bb    |   1 +
 .../{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb}    |   2 +-
 .../uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb}     |   2 +-
 .../{unbound_1.26.2.bb => unbound_1.26.3.bb}  |   2 +-
 ...wireshark_4.6.9.bb => wireshark_4.6.11.bb} |   2 +-
 .../recipes-connectivity/lirc/lirc_0.10.2.bb  |   2 +-
 .../recipes-benchmark/bonnie/bonnie++_1.04.bb |   2 +-
 .../bonnie/bonnie++_2.00a.bb                  |   2 +-
 .../0002-Fix-races-in-parallel-builds.patch   | 152 +++++
 .../coremark-pro/coremark-pro_git.bb          |   4 +-
 .../recipes-benchmark/dbench/dbench_4.0.bb    |   2 +-
 .../dhrystone/dhrystone_2.1.bb                |   2 +-
 .../recipes-benchmark/iozone3/iozone3_510.bb  |   2 +-
 .../{iperf3_3.22.1.bb => iperf3_3.22.2.bb}    |   4 +-
 .../recipes-benchmark/linpack/linpack_1.0.bb  |   2 +-
 .../memtester/memtester_4.7.1.bb              |   2 +-
 .../whetstone/whetstone_1.2.bb                |   2 +-
 .../{gensio_3.0.4.bb => gensio_3.0.5.bb}      |   3 +-
 .../hostapd/hostapd/CVE-2026-151535_1.patch   |  69 ++
 .../hostapd/hostapd/CVE-2026-151535_2.patch   |  55 ++
 .../hostapd/hostapd/CVE-2026-156770.patch     |  67 ++
 .../hostapd/hostapd/CVE-2026-156771.patch     |  77 +++
 .../hostapd/hostapd/CVE-2026-156773_1.patch   | 122 ++++
 .../hostapd/hostapd/CVE-2026-156773_2.patch   | 132 ++++
 .../hostapd/hostapd/CVE-2026-156774_1.patch   |  48 ++
 .../hostapd/hostapd/CVE-2026-156774_2.patch   |  54 ++
 .../hostapd/hostapd/CVE-2026-156776.patch     | 193 ++++++
 .../{hostapd_2.12.1.bb => hostapd_2.12.2.bb}  |  15 +-
 .../ifplugd/ifplugd_0.28.bb                   |   2 +-
 ...Improve-future-OpenSSL-compatibility.patch | 285 --------
 .../0002-Remove-OpenSSL-1.0-support.patch     | 627 ------------------
 ...ing-const-qualifiers-for-OpenSSL-4.0.patch |  67 --
 .../krb5/fix-strchr-conformance-to-C23.patch  | 191 ------
 .../krb5/{krb5_1.22.2.bb => krb5_1.22.5.bb}   |  14 +-
 .../recipes-connectivity/libev/libev_4.33.bb  |   2 +-
 .../obexftp/obexftp_0.24.2.bb                 |   2 +-
 ...bitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} |   3 +-
 .../recipes-connectivity/rfkill/rfkill_1.0.bb |   2 +-
 .../smstools3/smstools3_3.1.21.bb             |   2 +-
 .../telepathy/telepathy-glib_0.24.2.bb        |   2 +-
 .../zeromq/zeromq_4.3.5.bb                    |   2 +-
 .../plymouth/plymouth_26.134.222.bb           |   2 +-
 .../fsverity-utils/fsverity-utils_1.7.bb      |   2 +-
 ...c-bypass-autoconf-2.69-version-check.patch |   6 +-
 ...{postgresql_18.6.bb => postgresql_18.7.bb} |   2 +-
 meta-oe/recipes-devtools/cgdb/cgdb_0.8.0.bb   |   2 +-
 .../recipes-devtools/cpuid/cpuid_20260503.bb  |   2 +-
 .../recipes-devtools/cscope/cscope_15.9.bb    |   2 +-
 .../recipes-devtools/dmalloc/dmalloc_5.6.5.bb |   2 +-
 .../gst-editing-services_1.28.5.bb            |   2 +-
 .../icon-slicer/icon-slicer_0.3.bb            |   2 +-
 .../recipes-devtools/lapack/lapack_3.12.1.bb  |   2 +-
 .../libabigail/libabigail_2.10.bb             |   2 +-
 meta-oe/recipes-devtools/luajit/luajit_git.bb |   2 +-
 .../recipes-devtools/memstat/memstat_1.0.bb   |   2 +-
 .../memtool/memtool_2018.03.0.bb              |   2 +-
 .../mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb}  |   6 +-
 .../recipes-devtools/openocd/openocd_git.bb   |   6 +-
 .../recipes-devtools/pahole/pahole_1.32.bb    |   2 +-
 .../perl/libconfig-general-perl_2.67.bb       |   2 +-
 .../php/{php_8.5.13.bb => php_8.5.14.bb}      |   2 +-
 .../xerces-c/xerces-c_3.3.0.bb                |   2 +-
 .../liblogging/liblogging_1.0.8.bb            |   2 +-
 .../libserialport/libserialport_0.1.2.bb      |   2 +-
 .../pam/pam-ssh-agent-auth_0.10.3.bb          |   2 +-
 .../recipes-extended/rarpd/rarpd_ss981107.bb  |   2 +-
 .../recipes-extended/redis/redis_8.10.3.bb    |   2 +-
 .../sblim-sfc-common_1.0.1.bb                 |   2 +-
 .../sblim-sfcb/sblim-sfcb_1.4.9.bb            |   2 +-
 .../scsirastools/scsirastools_1.6.6.bb        |   2 +-
 .../recipes-extended/sgpio/sgpio_1.2.0.10.bb  |   2 +-
 .../sigrok/libsigrok_0.5.2.bb                 |   2 +-
 .../sigrok/libsigrokdecode_0.5.3.bb           |   2 +-
 .../sigrok/sigrok-cli_0.7.2.bb                |   2 +-
 .../tipcutils/tipcutils_git.bb                |   2 +-
 .../recipes-extended/tiptop/tiptop_2.3.2.bb   |   2 +-
 .../{valkey_9.1.4.bb => valkey_9.1.5.bb}      |   2 +-
 .../assimp/assimp/CVE-2026-19969.patch        |  74 +++
 meta-oe/recipes-graphics/assimp/assimp_git.bb |   4 +
 .../directfb/directfb-examples_1.7.0.bb       |   2 +-
 .../recipes-graphics/directfb/directfb.inc    |   2 +-
 ...spiro_20240903.bb => libspiro_20261208.bb} |   2 +-
 .../recipes-graphics/gtkperf/gtkperf_0.40.bb  |   2 +-
 .../gtkwave/gtkwave_3.3.128.bb                |   2 +-
 .../libforms/libforms_1.2.5pre1.bb            |   2 +-
 .../libsdl/libsdl-gfx_2.0.27.bb               |   2 +-
 .../libsdl/libsdl-image_1.2.12.bb             |   2 +-
 .../libsdl/libsdl-mixer_1.2.12.bb             |   2 +-
 .../libsdl/libsdl-ttf_2.0.11.bb               |   2 +-
 .../libsdl/libsdl2-image_2.8.12.bb            |   2 +-
 .../libsdl/libsdl2-mixer_2.8.2.bb             |   2 +-
 .../libsdl/libsdl2-ttf_2.24.0.bb              |   2 +-
 .../recipes-graphics/libsdl/libsdl_1.2.15.bb  |   2 +-
 .../libsdl3/libsdl2-compat_2.32.70.bb         |   2 +-
 .../libsdl3/libsdl3-ttf_3.2.2.bb              |   2 +-
 .../libsdl3/libsdl3_3.4.14.bb                 |   2 +-
 .../libvncserver/CVE-2026-157866_1.patch      |  41 ++
 .../libvncserver/CVE-2026-157866_2.patch      |  42 ++
 .../libvncserver/libvncserver_0.9.15.bb       |   2 +
 .../recipes-graphics/numlockx/numlockx_1.2.bb |   2 +-
 .../recipes-graphics/openbox/obconf_git.bb    |   2 +-
 .../recipes-graphics/openbox/openbox_3.6.1.bb |   2 +-
 meta-oe/recipes-graphics/suckless/st_0.9.3.bb |   2 +-
 meta-oe/recipes-graphics/surf/surf_2.1.bb     |   2 +-
 .../ttf-fonts/ttf-abyssinica_2.300.bb         |   2 +-
 .../ttf-fonts/ttf-inconsolata_20100526.bb     |   2 +-
 .../ttf-fonts/ttf-pt-sans_1.1.bb              |   2 +-
 .../ttf-fonts/ttf-tlwg_0.7.4.bb               |   4 +-
 .../xbindkeys/xbindkeys_1.8.7.bb              |   2 +-
 .../xcursorgen/xcursorgen_1.0.9.bb            |   2 +-
 .../recipes-graphics/xorg-app/xterm_411.bb    |   2 +-
 .../xorg-lib/libxpresent_1.0.2.bb             |   2 +-
 .../agent-proxy/agent-proxy_1.97.bb           |   2 +-
 .../libcdio/libcdio/CVE-2026-146825.patch     |  32 +
 .../libcdio/libcdio_2.4.0.bb                  |   4 +-
 .../libid3tag/libid3tag_0.15.1b.bb            |   2 +
 .../libopus/libopus_1.6.1.bb                  |   2 +-
 ...ibmikmod_3.3.17.bb => libmikmod_3.3.18.bb} |   2 +-
 ...ver_0.3.13.bb => v4l2rtspserver_0.3.14.bb} |   6 +-
 .../geos/geos/CVE-2026-137070_1.patch         |  48 ++
 .../geos/geos/CVE-2026-137070_2.patch         |  67 ++
 .../geos/{geos_3.14.1.bb => geos_3.14.2.bb}   |  12 +-
 .../libspatialite/libspatialite_5.1.0.bb      |   2 +-
 .../qpdf/{qpdf_12.4.2.bb => qpdf_12.4.4.bb}   |   3 +-
 meta-oe/recipes-security/nmap/nmap_7.99.bb    |   2 +-
 meta-oe/recipes-support/atop/atop_2.13.0.bb   |   2 +-
 .../recipes-support/augeas/augeas_1.12.0.bb   |   2 +-
 .../recipes-support/ckermit/ckermit_302.bb    |   2 +-
 .../daemontools/daemontools_0.76.bb           |   2 +-
 .../recipes-support/dfu-util/dfu-util_0.11.bb |   2 +-
 meta-oe/recipes-support/dhex/dhex_0.69.bb     |   2 +-
 .../recipes-support/espeak/espeak_1.48.04.bb  |   2 +-
 .../{exiv2_0.28.8.bb => exiv2_0.28.9.bb}      |   2 +-
 meta-oe/recipes-support/fftw/fftw_3.3.11.bb   |   2 +-
 .../gradm/gradm_3.1-202111052217.bb           |   2 +-
 .../recipes-support/libestr/libestr_0.1.11.bb |   2 +-
 .../recipes-support/libftdi/libftdi_1.5.bb    |   2 +-
 .../libjs/libjs-jquery_3.3.1.bb               |   2 +-
 .../libjs/libjs-sizzle_1.10.18.bb             |   2 +-
 .../recipes-support/libnice/libnice_0.1.23.bb |   2 +-
 .../recipes-support/liboop/liboop_1.0.1.bb    |   2 +-
 .../libraw/libraw/CVE-2026-150718.patch       |  29 +
 .../recipes-support/libraw/libraw_0.22.3.bb   |   4 +-
 .../libutempter/libutempter_1.2.3-alt1.bb     |   2 +-
 meta-oe/recipes-support/links/links.inc       |   2 +-
 .../recipes-support/lockdev/lockdev_1.0.3.bb  |   2 +-
 .../recipes-support/log4cpp/log4cpp_1.1.6.bb  |   2 +-
 meta-oe/recipes-support/lvm2/lvm2.inc         |   2 +-
 .../mbuffer/mbuffer_20260511.bb               |   2 +-
 .../recipes-support/mcelog/mce-inject_git.bb  |   2 +-
 .../recipes-support/mcelog/mce-test_git.bb    |   2 +-
 meta-oe/recipes-support/mcelog/mcelog_212.bb  |   2 +-
 meta-oe/recipes-support/mscgen/mscgen_0.20.bb |   2 +-
 meta-oe/recipes-support/nspr/nspr_4.39.bb     |   2 +-
 .../openldap/openldap_2.6.13.bb               |   2 +-
 .../recipes-support/pidgin/libotr_4.1.1.bb    |   2 +-
 .../pngcheck/pngcheck_3.0.3.bb                |   2 +-
 .../poppler/poppler-data_0.4.12.bb            |   2 +-
 .../poppler/poppler_26.08.0.bb                |   2 +-
 .../recipes-support/raptor2/raptor2_2.0.16.bb |   2 +-
 .../reboot-mode/reboot-mode_git.bb            |   2 +-
 .../recipes-support/ssiapi/ssiapi_1.3.0.bb    |   2 +-
 .../thin-provisioning-tools-crates.inc        | 310 +++++----
 .../0001-Use-portable-atomics-crate.patch     |   2 +-
 ....4.bb => thin-provisioning-tools_1.3.5.bb} |   4 +-
 .../usb-modeswitch-data_20261111.bb           |   2 +-
 .../usb-modeswitch/usb-modeswitch_2.6.3.bb    |   2 +-
 .../utouch/utouch-evemu_git.bb                |   2 +-
 .../utouch/utouch-frame_git.bb                |   2 +-
 .../utouch/utouch-mtview_git.bb               |   2 +-
 .../vboxguestdrivers_7.2.20.bb                |   2 +-
 .../xdg-user-dirs/xdg-user-dirs_0.20.bb       |   2 +-
 .../recipes-test/cppunit/cppunit_1.15.1.bb    |   2 +-
 meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb   |   2 +-
 .../recipes-test/testfloat/testfloat_3e.bb    |   4 +-
 ...i_1.10.10.bb => python3-a2wsgi_1.10.11.bb} |   2 +-
 ...enum_3.1.17.bb => python3-aenum_3.1.18.bb} |   2 +-
 ...ai_1.26.2.bb => python3-dunamai_1.26.5.bb} |   2 +-
 ...d6cc086684ee74db250f5fd35227c98e678a.patch |   9 +-
 ...t_0.41.2.bb => python3-eventlet_0.41.4.bb} |   2 +-
 ...setuputils.py-Do-not-add-sys_inc_dir.patch |   4 +-
 ...ent_26.8.0.bb => python3-gevent_26.9.0.bb} |   2 +-
 ...id-do_configure-requires-check-error.patch |   8 +-
 ...-gmpy2_2.3.1.bb => python3-gmpy2_2.3.2.bb} |   2 +-
 ...1.bb => python3-google-api-core_2.19.2.bb} |   4 +-
 ....57.0.bb => python3-google-auth_2.57.1.bb} |   2 +-
 ...hon3-pid_3.0.4.bb => python3-pid_3.0.5.bb} |   2 +-
 ...md8-Fix-SIGABRT-in-OutputBuffer_Grow.patch |  70 --
 ...yppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} |   3 +-
 ...xhash_4.0.1.bb => python3-xxhash_4.0.2.bb} |   2 +-
 .../{apache2_2.4.71.bb => apache2_2.4.72.bb}  |   2 +-
 .../{nginx_1.30.8.bb => nginx_1.30.9.bb}      |   8 +-
 .../{cockpit_366.1.bb => cockpit_366.2.bb}    |   2 +-
 213 files changed, 2684 insertions(+), 1612 deletions(-)
 rename meta-filesystems/recipes-filesystems/ntfs-3g-ntfsprogs/{ntfs-3g-ntfsprogs_2026.9.28.bb => ntfs-3g-ntfsprogs_2026.12.17.bb} (92%)
 rename meta-multimedia/recipes-multimedia/libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb} (95%)
 rename meta-networking/recipes-connectivity/libiec61850/{libiec61850_1.6.2.1.bb => libiec61850_1.6.3.bb} (70%)
 rename meta-networking/recipes-connectivity/samba/{samba_4.23.11.bb => samba_4.23.13.bb} (99%)
 rename meta-networking/recipes-connectivity/wolfssl/{wolfssl_5.9.4.bb => wolfssl_5.9.6.bb} (98%)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9e.bb => proftpd_1.3.9g.bb} (99%)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.5.bb => weechat_4.10.6.bb} (95%)
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-150359.patch
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-154164.patch
 create mode 100644 meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-129431.patch
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-129432.patch
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131853.patch
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131854.patch
 create mode 100644 meta-networking/recipes-support/ettercap/files/CVE-2026-131855.patch
 create mode 100644 meta-networking/recipes-support/memcached/memcached/CVE-2026-151645.patch
 rename meta-networking/recipes-support/pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb} (95%)
 rename meta-networking/recipes-support/uftp/{uftp_5.0.4.bb => uftp_5.0.5.bb} (84%)
 rename meta-networking/recipes-support/unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb} (98%)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.9.bb => wireshark_4.6.11.bb} (97%)
 create mode 100644 meta-oe/recipes-benchmark/coremark-pro/coremark-pro/0002-Fix-races-in-parallel-builds.patch
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.1.bb => iperf3_3.22.2.bb} (91%)
 rename meta-oe/recipes-connectivity/gensio/{gensio_3.0.4.bb => gensio_3.0.5.bb} (87%)
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-151535_2.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156770.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156771.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156773_2.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_1.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156774_2.patch
 create mode 100644 meta-oe/recipes-connectivity/hostapd/hostapd/CVE-2026-156776.patch
 rename meta-oe/recipes-connectivity/hostapd/{hostapd_2.12.1.bb => hostapd_2.12.2.bb} (75%)
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/0001-Improve-future-OpenSSL-compatibility.patch
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/0002-Remove-OpenSSL-1.0-support.patch
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/0003-k5tls-fix-remaining-const-qualifiers-for-OpenSSL-4.0.patch
 delete mode 100644 meta-oe/recipes-connectivity/krb5/krb5/fix-strchr-conformance-to-C23.patch
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.2.bb => krb5_1.22.5.bb} (92%)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} (83%)
 rename meta-oe/recipes-dbs/postgresql/{postgresql_18.6.bb => postgresql_18.7.bb} (87%)
 rename meta-oe/recipes-devtools/mpich/{mpich_5.0.2.bb => mpich_5.0.3.bb} (87%)
 rename meta-oe/recipes-devtools/php/{php_8.5.13.bb => php_8.5.14.bb} (99%)
 rename meta-oe/recipes-extended/valkey/{valkey_9.1.4.bb => valkey_9.1.5.bb} (98%)
 create mode 100644 meta-oe/recipes-graphics/assimp/assimp/CVE-2026-19969.patch
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20240903.bb => libspiro_20261208.bb} (87%)
 create mode 100644 meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_1.patch
 create mode 100644 meta-oe/recipes-graphics/libvncserver/libvncserver/CVE-2026-157866_2.patch
 create mode 100644 meta-oe/recipes-multimedia/libcdio/libcdio/CVE-2026-146825.patch
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb} (90%)
 rename meta-oe/recipes-multimedia/v4l2apps/{v4l2rtspserver_0.3.13.bb => v4l2rtspserver_0.3.14.bb} (82%)
 create mode 100644 meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_1.patch
 create mode 100644 meta-oe/recipes-navigation/geos/geos/CVE-2026-137070_2.patch
 rename meta-oe/recipes-navigation/geos/{geos_3.14.1.bb => geos_3.14.2.bb} (58%)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.2.bb => qpdf_12.4.4.bb} (89%)
 rename meta-oe/recipes-support/exiv2/{exiv2_0.28.8.bb => exiv2_0.28.9.bb} (96%)
 create mode 100644 meta-oe/recipes-support/libraw/libraw/CVE-2026-150718.patch
 rename meta-oe/recipes-support/thin-provisioning-tools/{thin-provisioning-tools_1.3.4.bb => thin-provisioning-tools_1.3.5.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb => python3-aenum_3.1.18.bb} (77%)
 rename meta-python/recipes-devtools/python/{python3-dunamai_1.26.2.bb => python3-dunamai_1.26.5.bb} (69%)
 rename meta-python/recipes-devtools/python/{python3-eventlet_0.41.2.bb => python3-eventlet_0.41.4.bb} (85%)
 rename meta-python/recipes-devtools/python/{python3-gevent_26.8.0.bb => python3-gevent_26.9.0.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-gmpy2_2.3.1.bb => python3-gmpy2_2.3.2.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.19.1.bb => python3-google-api-core_2.19.2.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.57.0.bb => python3-google-auth_2.57.1.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb => python3-pid_3.0.5.bb} (79%)
 delete mode 100644 meta-python/recipes-devtools/python/python3-pyppmd/0001-Ppmd7-Ppmd8-Fix-SIGABRT-in-OutputBuffer_Grow.patch
 rename meta-python/recipes-devtools/python/{python3-pyppmd_1.3.1.bb => python3-pyppmd_1.3.3.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-xxhash_4.0.1.bb => python3-xxhash_4.0.2.bb} (85%)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb => apache2_2.4.72.bb} (99%)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.8.bb => nginx_1.30.9.bb} (68%)
 rename meta-webserver/recipes-webadmin/cockpit/{cockpit_366.1.bb => cockpit_366.2.bb} (98%)

