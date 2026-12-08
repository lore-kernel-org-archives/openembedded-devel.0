Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8196.1796718288628600640
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 00:24:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=k9GpzL6c;
 spf=pass (domain: gmail.com, ip: 209.85.214.175, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso20794915ad.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 00:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718288; x=1797323088; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rvy4ROJ65fP95/3TCq5/NmQhUJOKGhW3dhtK9B4USc4=;
        b=k9GpzL6cldIKG1J2f2N5lYA36E5h6HFFUR5KpJYUiehStkeDj8aFtM00JKDKcOncN0
         2Jbt3sCLYeMadAGz/pDu5OqLfM2h9PE2MifTwYnOx72/UPHOlEzzacwIzcwLU/ZRLiWT
         wm9t+9ENDoH5/cF+NgO5r/1GwlTcNxQ2Q8VvLxmlQ+GV1cmDz9BX1PHgFiZ66U4AJd4b
         1cl0a6wJ2vGvGX7ywchUZjejIGi1sL/jBp9P7Dr07wqqoyVUPWJDE6Tcsy5D7TuF/HUB
         VMMrZ91OpWwOBaA98X0Nboo9oIUlnm2eZSZkEK9whBTRK8iaF8wO92TvaDFA3bHeUlgm
         6G1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718288; x=1797323088;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rvy4ROJ65fP95/3TCq5/NmQhUJOKGhW3dhtK9B4USc4=;
        b=Ps7qWK6WJQwc4346swyOHBnbHUwP++33e+c+BbgloF1ZSboFUdVDdIZOJzPpqQ6Fbj
         Z1T2pK8NqAJZdrR1Z0XbVUc0G8D9z00wcrZF74BXANXm14fG5DEFk9FBShNoUFXMjfnb
         hEWvLa3uHhi/T0PN73gmrl6ca9//hMZYRcz3gjfWRi3U05PNCnjpMPzWR7Ji2Xe6b3OJ
         A9xkOaufBfklDPgVqLKipg/bdnP1mz8wYzuSjECCKoV+Gl8WK6+BnA8Z2yi2bpXpIOKA
         dGQCIlVNZPWyahOwvw0dstuNyHWojffPTwBYg+7RBs8drZqnbd2C26J+w1/sswhRn8C1
         Fs6A==
X-Gm-Message-State: AB4q+uH/X22Ke4aYxxQHZTdlGTyVuKt8xXsorg8MbtXU7So9/1FJVnef
	l7mw+TzivExnvqJmNUWk2iR73H+oU9SpkZg7SaawA3ATlqTnMdXdeyFiUlAGaCm5
X-Gm-Gg: AZFdTZemfB/JM9OrDnw5K2G0xBxzIO5hL+CjMlf7+wRqtafszWbRf0szOppnx94j8cD
	I4Q1SOgMU0dj86EniQY4XXFU/PWNLRGJE6ggrDfhMhZZmMmkRnxv1zz+raQPLOPbSvKjaf/8A1Z
	LpuycIoUyAJwY/J9hJl1mmHISjk+yaRSpKgMUJwJeK5LlYhmoiUTt70W1JCdX8kFQ7i5bi9RQYb
	fxl1b6IOO3kOoUlVvHUtxcC2p8K3rI+X3lZmZice3FNZHaYcAGIrzbvPULNHp94IfaYFWCwvhgY
	Juu+tSxXSpF/QnuSFtdDwwDgiLNi8ZWvRO9DSFoUALiGPPwCcBWnWdXh+tX74q7MNPEHpSm7nbj
	21c1XGCj+V0vnjOu5CjPi5qKzv7IXIT5w3WUuIu57pFUF3WSj2nej+9hlPgp0fSQplotWsgwpB4
	L0T2ZamX0Rc3Ey4OBLeicdgKx+T6/CgQKyLeXN0osoVr5cJNpAfglgxjCSQScYyPQbz5PPH2C67
	q5Z77GpTtbD9CXp0GMex9vQ+kEX6dYsFlxU67IGf4CMdjLbIasbLklnPLgx/3H+lVOP2Q59xvgb
	Be7yMUCBAKhOGw0wmJk8VN2ZN9dpowbU6WVGxjPwDVvs0JuxksvVPMvzzfKq3HtTyfLQUhLuQD/
	6ldNru5kZ2s0iQ2mMIBi06T0=
X-Received: by 2002:a17:903:3886:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f1ba148ca5mr128061855ad.19.1796718287711;
        Tue, 08 Dec 2026 00:24:47 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.10])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a21asm63884215ad.32.2026.12.08.00.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:24:47 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [blacksail][PATCH 000/129] Blacksail pull request
Date: Tue,  8 Dec 2026 21:24:37 +1300
Message-ID: <cover.1796718053.git.ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 08:24:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134223

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Please merge these changes in blacksail. Tested locally and on autobuilder.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2041

The following changes since commit a0413b03fe80a66a454e5364768d36cd1fdbeb7e:

  libplacebo: update SRC_URI branch (2026-11-19 07:43:14 +1300)

are available in the Git repository at:

  https://git.openembedded.org/meta-openembedded-contrib ankurt/blacksail
  https://git.openembedded.org/meta-openembedded-contrib/log/?h=ankurt/blacksail

for you to fetch changes up to ead6eacf6420ac9ba8695776dcd5208721ea6a88:

  pcp: apply htop header race fix to native build too (2026-12-08 20:08:51 +1300)

----------------------------------------------------------------

Alex Kiernan (2):
  neatvnc: backport the nettle 4 port and its fixes
  neatvnc: drop hogweed from the nettle PACKAGECONFIG

Ankur Tyagi (44):
  openh264: upgrade 2.6.0 -> 2.7.0
  cifs-utils: upgrade 7.8 -> 7.9
  boot-time-analysis-tools: upgrade 0.7.1 -> 0.7.2
  rabbitmq-c: upgrade 0.18.0 -> 0.18.1
  thin-provisioning-tools: upgrade 1.3.3 -> 1.3.4
  python3-astroid: upgrade 4.3.3 -> 4.3.4
  python3-simpleeval: upgrade 1.0.7 -> 1.0.8
  python3-tzlocal: upgrade 5.4.4 -> 5.4.5
  bmap-writer: upgrade 1.0.5 -> 1.0.6
  grpc: upgrade 1.84.1 -> 1.84.2
  grpc: upgrade 1.84.2 -> 1.84.3
  psqlodbc: upgrade 18.00.0002 -> 18.00.0005
  psqlodbc: upgrade 18.00.0005 -> 18.00.0006
  valkey: upgrade 9.1.3 -> 9.1.4
  python3-virtualenv: upgrade 21.7.8 -> 21.7.16
  python3-pylint: upgrade 4.0.8 -> 4.0.10
  neatvnc: upgrade 1.0.1 -> 1.0.3
  neatvnc: upgrade 1.0.3 -> 1.0.4
  multipath-tools: upgrade 0.12.2 -> 0.12.4
  libcbor: upgrade 0.14.0 -> 0.14.1
  nng: upgrade 1.12.3 -> 1.12.5
  python3-django: upgrade 6.0.10 -> 6.0.11
  python3-django: upgrade 5.2.19 -> 5.2.20
  python3-zeroconf: upgrade 0.151.5 -> 0.151.6
  imapfilter: upgrade 2.8.5 -> 2.8.6
  safec: upgrade 3.9.1 -> 3.9.2
  python3-paramiko: upgrade 5.0.0 -> 5.0.1
  python3-tox: upgrade 4.61.2 -> 4.61.5
  python3-wrapt: upgrade 2.4.0 -> 2.4.1
  python3-matplotlib: upgrade 3.10.8 -> 3.10.9
  python3-psycopg: upgrade 3.3.6 -> 3.3.9
  python3-coverage: upgrade 7.16.1 -> 7.16.2
  apache2: upgrade 2.4.69 -> 2.4.70
  freediameter: patch CVE-2026-139986
  gammu: patch CVE-2026-138160
  gammu: patch CVE-2026-138161
  gammu: patch CVE-2026-138163
  gammu: patch CVE-2026-138164
  libgphoto2: patch CVE-2026-138158
  libheif: upgrade 1.23.5 -> 1.23.6
  libheif: upgrade 1.23.6 -> 1.23.7
  net-snmp: patch CVE-2026-138295
  python3-gunicorn: upgrade 26.2.0 -> 26.2.2
  pcp: apply htop header race fix to native build too

Anuj Mittal (1):
  php: fix build of the bundled xxHash with -Og

Bansi Raychura (3):
  samba: Conditionally report CVE-2026-125634
  samba: Conditionally report CVE-2026-125633
  samba: Conditionally report CVE-2026-125627

Bartosz Golaszewski (1):
  libgpiod: update to v2.3.2

Chen Qi (1):
  iperf3: fix do_configure failure for native variant

Devansh Patel (3):
  jq: backport CVE-2026-40164 entropy follow-up
  open-vm-tools: Ignore CVE-2026-123894
  tnftp: mark CVE-2004-1294 as fixed

Jason Schonberg (4):
  libmozilla-ca-perl: upgrade 20250602 -> 20260813
  libmozilla-ca-perl: upgrade 20260813 -> 20261020
  php: upgrade 8.5.12 -> 8.5.13
  apache2: upgrade 2.4.70 -> 2.4.71

Johannes Schneider (1):
  neatvnc: add nettle PACKAGECONFIG, disabled by default

Khem Raj (43):
  evince: upgrade 48.4 -> 48.5
  file-roller: upgrade 44.7 -> 44.8
  gexiv2-0.14: upgrade 0.14.6 -> 0.14.7
  gjs: upgrade 1.90.1 -> 1.90.2
  gnome-online-accounts-gtk: upgrade 3.50.11 -> 3.50.12
  gnome-online-accounts-gtk: upgrade 3.50.12 -> 3.50.13
  libgtop: upgrade 2.41.3 -> 2.41.4
  libsrtp: upgrade 2.8.1 -> 2.8.2
  bearssl: Upgrade to tip of trunk
  ndisc6: upgrade 1.0.8 -> 1.0.9
  weechat: upgrade 4.10.2 -> 4.10.4
  weechat: upgrade 4.10.4 -> 4.10.5
  fd-find: upgrade 10.5.0 -> 10.5.2
  flatpak: Fix upstream version check
  flatpak: upgrade 1.18.4 -> 1.18.6
  iperf3: upgrade 3.22 -> 3.22.1
  libgpiod: Show the output of failing tests in ptest log
  libgpiod: Drop FILES for nonexistent gpiosim-dev package
  libgpiod: Fix intermittent gpiocli monitor ptest failures
  libmikmod: upgrade 3.3.16 -> 3.3.17
  libstatgrab: upgrade 0.92.1 -> 0.92.2
  pcsc-lite: upgrade 2.5.1 -> 2.5.3
  pcsc-lite: upgrade 2.5.3 -> 2.5.4
  plocate: upgrade 1.1.24 -> 1.1.25
  pngcheck: upgrade 3.0.2 -> 3.0.3
  usbids: Upgrade to 2026.11.25
  libauthen-sasl-perl: upgrade 2.2000 -> 2.2100
  libmozilla-ca-perl: upgrade 20261020 -> 20261105
  python3-jdatetime: upgrade 6.1.0 -> 6.1.1
  python3-py7zr: upgrade 1.1.3 -> 1.1.4
  python3-send2trash: upgrade 2.1.0 -> 2.2.0
  python3-sqlparse: upgrade 0.6.0 -> 0.6.1
  python3-typeguard: upgrade 4.6.0 -> 4.6.1
  python3-texttable: upgrade 1.7.3 -> 1.7.4
  cryptsetup: upgrade 2.8.8 -> 2.8.9
  mbedtls: upgrade 3.6.7 -> 3.6.8
  imapfilter: upgrade 2.8.6 -> 2.8.7
  liboauth2: Upgrade 2.4.0 -> 2.4.1
  mercurial: Upgrade 7.2.4 -> 7.2.5
  zfs: Upgrade 2.4.4 -> 2.4.5
  mercurial: Upgrade 7.2.5 -> 7.2.6
  gmime: Upgrade 3.2.15 -> 3.2.16
  libmozilla-ca-perl: Upgrade 20261105 -> 20261204

Leon Anavi (15):
  uftp: Upgrade 5.0.3 -> 5.0.4
  ipmiutil: Upgrade 3.2.2 -> 3.2.3
  usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
  usb-modeswitch-data: Upgrade 20251207 -> 20261111
  python3-parse: Upgrade 1.22.2 -> 1.22.3
  python3-parse: Upgrade 1.22.3 -> 1.22.4
  python3-pybase64: Upgrade 1.5.0 -> 1.5.1
  python3-pybase64: Upgrade 1.5.1 -> 1.5.2
  python3-telnetlib3: Upgrade 5.0.1 -> 5.0.2
  python3-telnetlib3: Upgrade 5.0.2 -> 5.0.3
  python3-texttable: Upgrade 1.7.0 -> 1.7.1
  python3-texttable: Upgrade 1.7.1 -> 1.7.2
  python3-texttable: Upgrade 1.7.2 -> 1.7.3
  python3-msgpack: Upgrade 1.2.2 -> 1.2.3
  hostapd: Upgrade 2.12 -> 2.12.1

Markus Volk (5):
  eog: upgrade 50.3 -> 50.4
  gjs: upgrade 1.90.0 -> 1.90.1
  gnome-keyring: upgrade 51.0 -> 51.1
  gnome-system-monitor: upgrade 51.0 -> 51.1
  papers: upgrade 51.0 -> 51.1

Martin Jansa (1):
  pcsc-lite: use nonarch_libdir for sysusers.d

Peter Marko (4):
  nginx: upgrade 1.30.6 -> 1.30.7
  nginx: set status for CVEs fixed in 1.30.7
  nginx: upgrade 1.30.7 -> 1.30.8
  grpc: upgrade 1.84.0 -> 1.84.1

Virendrasinh Chauhan (1):
  rsyslog: fix CVE-2026-129837

 .../zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb}        |    2 +-
 ...b => gnome-online-accounts-gtk_3.50.13.bb} |    3 +-
 .../eog/{eog_50.3.bb => eog_50.4.bb}          |    2 +-
 .../evince/{evince_48.4.bb => evince_48.5.bb} |    2 +-
 ...ile-roller_44.7.bb => file-roller_44.8.bb} |    2 +-
 ...2-0.14_0.14.6.bb => gexiv2-0.14_0.14.7.bb} |    2 +-
 .../gjs/{gjs_1.90.0.bb => gjs_1.90.2.bb}      |    2 +-
 ...ion-drop-the-duplicate-session-unref.patch |   58 -
 ...-keyring_51.0.bb => gnome-keyring_51.1.bb} |    3 +-
 ...r_51.0.bb => gnome-system-monitor_51.1.bb} |    2 +-
 .../{libgtop_2.41.3.bb => libgtop_2.41.4.bb}  |    2 +-
 .../papers/{papers_51.0.bb => papers_51.1.bb} |    4 +-
 .../{libheif_1.23.5.bb => libheif_1.23.7.bb}  |    2 +-
 .../{openh264_2.6.0.bb => openh264_2.7.0.bb}  |    5 +-
 .../{libsrtp_2.8.1.bb => libsrtp_2.8.2.bb}    |    2 +-
 .../bearssl/bearssl_0.6.bb                    |    2 +-
 .../{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb}    |    2 +-
 .../nanomsg/{nng_1.12.3.bb => nng_1.12.5.bb}  |    4 +-
 .../samba/samba_4.23.11.bb                    |    3 +
 .../{weechat_4.10.2.bb => weechat_4.10.5.bb}  |    2 +-
 .../freediameter/files/CVE-2026-139986.patch  |   41 +
 .../freediameter/freediameter_1.6.0.bb        |    1 +
 .../net-snmp/net-snmp/CVE-2026-138295_1.patch |  110 +
 .../net-snmp/net-snmp/CVE-2026-138295_2.patch |  241 ++
 .../net-snmp/net-snmp_5.9.5.2.bb              |    2 +
 .../{cifs-utils_7.8.bb => cifs-utils_7.9.bb}  |    2 +-
 ...riables-indicating-buildtime-informa.patch |   38 +-
 .../{ndisc6_1.0.8.bb => ndisc6_1.0.9.bb}      |    2 +-
 .../open-vm-tools/open-vm-tools_13.0.10.bb    |    4 +
 .../recipes-support/tnftp/tnftp_20260211.bb   |    3 +
 .../uftp/{uftp_5.0.3.bb => uftp_5.0.4.bb}     |    2 +-
 ...1.bb => boot-time-analysis-tools_0.7.2.bb} |    2 +-
 .../{iperf3_3.22.bb => iperf3_3.22.1.bb}      |    9 +-
 .../gammu/gammu/CVE-2026-138160_1.patch       |   52 +
 .../gammu/gammu/CVE-2026-138160_2.patch       |  107 +
 .../gammu/gammu/CVE-2026-138161.patch         |  109 +
 .../gammu/gammu/CVE-2026-138163.patch         |   66 +
 .../gammu/gammu/CVE-2026-138164.patch         |  145 +
 .../gammu/gammu_1.42.0.bb                     |    5 +
 .../{hostapd_2.12.bb => hostapd_2.12.1.bb}    |    2 +-
 ...bitmq-c_0.18.0.bb => rabbitmq-c_0.18.1.bb} |    2 +-
 ...snprintf_s-Increase-Buffer-Size-by-1.patch |   41 -
 .../safec/{safec_3.9.1.bb => safec_3.9.2.bb}  |    3 +-
 ...ryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb} |    5 +-
 .../psqlodbc/files/CVE-2026-109448.patch      |  243 --
 ...c_18.00.0002.bb => psqlodbc_18.00.0006.bb} |    3 +-
 ...ake-Link-with-libatomic-on-rv32-rv64.patch |    2 +-
 ...curity-Update-gRPC-repo-roots.-43699.patch | 2617 -----------------
 ...L-4.0-const-and-opaque-compatibility.patch |    6 +-
 ...ing-const-qualifiers-for-OpenSSL-4.0.patch |    4 +-
 .../grpc/{grpc_1.84.0.bb => grpc_1.84.3.bb}   |    3 +-
 .../jq/jq/CVE-2026-40164-follow-up.patch      |   61 +
 meta-oe/recipes-devtools/jq/jq_1.8.2.bb       |    3 +-
 ...-ssl.HAS_TLSv1_2-as-authoritative-wi.patch |   26 +-
 ...{mercurial_7.2.4.bb => mercurial_7.2.6.bb} |    2 +-
 ...re.ac-don-t-include-build-libtool.m4.patch |    9 +-
 ...har-Makefile.frag-Fix-phar-packaging.patch |    9 +-
 .../php/php/0003-iconv-fix-detection.patch    |    6 +-
 ...004-pear-fix-Makefile.frag-for-Yocto.patch |   13 +-
 ...enerate-phar.php-during-cross-compil.patch |    5 +-
 .../php/{php_8.5.12.bb => php_8.5.13.bb}      |    5 +-
 ...copg_3.3.6.bb => python3-psycopg_3.3.9.bb} |    2 +-
 .../fd-find/fd-find-crates.inc                |  286 +-
 .../{fd-find_10.5.0.bb => fd-find_10.5.2.bb}  |    2 +-
 .../{flatpak_1.18.4.bb => flatpak_1.18.6.bb}  |    5 +-
 .../{libcbor_0.14.0.bb => libcbor_0.14.1.bb}  |    4 +-
 ...atgrab_0.92.1.bb => libstatgrab_0.92.2.bb} |    8 +-
 .../{plocate_1.1.24.bb => plocate_1.1.25.bb}  |    4 +-
 .../rsyslog/rsyslog/CVE-2026-129837.patch     |  109 +
 .../rsyslog/rsyslog_8.2606.0.bb               |    1 +
 .../{valkey_9.1.3.bb => valkey_9.1.4.bb}      |    2 +-
 .../{gmime_3.2.15.bb => gmime_3.2.16.bb}      |    2 +-
 .../gphoto2/libgphoto2/CVE-2026-138158.patch  |  208 ++
 .../gphoto2/libgphoto2_2.5.34.bb              |    1 +
 .../0001-Use-nettle-hogweed-version-4.patch   |   83 +
 ...pto-Remove-hash-digest-size-argument.patch |  160 +
 ...ake-Fix-crypto_hash_many-argument-mi.patch |   27 +
 ...ypto-fix-base16-decode-buffer-length.patch |   29 +
 .../{neatvnc_1.0.1.bb => neatvnc_1.0.4.bb}    |   10 +-
 ...lib.h-for-malloc-free-atoi-functions.patch |    5 +-
 ...configure-enable-SSL11-for-OpenSSL-4.patch |   25 -
 .../ipmiutil/ipmiutil/fix_systemd_path.patch  |   23 +-
 .../{ipmiutil_3.2.2.bb => ipmiutil_3.2.3.bb}  |    5 +-
 ...ibmikmod_3.3.16.bb => libmikmod_3.3.17.bb} |    2 +-
 ...p-writer_1.0.5.bb => bmap-writer_1.0.6.bb} |    4 +-
 ...-Honour-ImageSize-for-the-last-block.patch |   85 -
 ...-library-s-ioctl-request-type-for-BL.patch |   50 -
 ...NG-accessors-for-opaque-ASN1_INTEGER.patch |   45 -
 ...mapfilter_2.8.5.bb => imapfilter_2.8.7.bb} |    4 +-
 ...s-wait-for-each-event-in-the-gpiocli.patch |   82 +
 .../libgpiod-2.x/fix_gpiodbus_license.patch   |   26 -
 .../libgpiod/libgpiod-2.x/run-ptest           |    2 +
 .../{libgpiod_2.3.1.bb => libgpiod_2.3.2.bb}  |    5 +-
 ...{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} |    4 +-
 ...ls_0.12.2.bb => multipath-tools_0.12.4.bb} |    2 +-
 meta-oe/recipes-support/pcp/pcp.inc           |    1 +
 meta-oe/recipes-support/pcp/pcp_6.3.8.bb      |    1 -
 ...{pcsc-lite_2.5.1.bb => pcsc-lite_2.5.4.bb} |    4 +-
 .../{pngcheck_3.0.2.bb => pngcheck_3.0.3.bb}  |    8 +-
 .../thin-provisioning-tools-crates.inc        |  446 +--
 ....3.bb => thin-provisioning-tools_1.3.4.bb} |    2 +-
 ...207.bb => usb-modeswitch-data_20261111.bb} |    2 +-
 ...witch_2.6.2.bb => usb-modeswitch_2.6.3.bb} |    2 +-
 ...ids_2025.12.13.bb => usbids_2026.11.25.bb} |    2 +-
 ....2000.bb => libauthen-sasl-perl_2.2100.bb} |    2 +-
 ...0602.bb => libmozilla-ca-perl_20261204.bb} |    2 +-
 ...roid_4.3.3.bb => python3-astroid_4.3.4.bb} |    2 +-
 ...e_7.16.1.bb => python3-coverage_7.16.2.bb} |    2 +-
 ...ngo_5.2.19.bb => python3-django_5.2.20.bb} |    2 +-
 ...ngo_6.0.10.bb => python3-django_6.0.11.bb} |    2 +-
 ...n_26.2.0.bb => python3-gunicorn_26.2.2.bb} |   11 +-
 ...me_6.1.0.bb => python3-jdatetime_6.1.1.bb} |    3 +-
 ...external-dependency-tarballs-via-mes.patch |    2 +-
 ...3.10.8.bb => python3-matplotlib_3.10.9.bb} |    2 +-
 ...pack_1.2.2.bb => python3-msgpack_1.2.3.bb} |    2 +-
 ...iko_5.0.0.bb => python3-paramiko_5.0.1.bb} |    2 +-
 ...arse_1.22.2.bb => python3-parse_1.22.4.bb} |    2 +-
 ...-py7zr_1.1.3.bb => python3-py7zr_1.1.4.bb} |    2 +-
 ...e64_1.5.0.bb => python3-pybase64_1.5.2.bb} |    2 +-
 ...lint_4.0.8.bb => python3-pylint_4.0.10.bb} |    4 +-
 ...l_1.0.7.bb => python3-simpleeval_1.0.8.bb} |    5 +-
 ...rse_0.6.0.bb => python3-sqlparse_0.6.1.bb} |    2 +-
 ...3_5.0.1.bb => python3-telnetlib3_5.0.3.bb} |    2 +-
 ...le_1.7.0.bb => python3-texttable_1.7.4.bb} |    2 +-
 ...n3-tox_4.61.2.bb => python3-tox_4.61.5.bb} |    2 +-
 ...rd_4.6.0.bb => python3-typeguard_4.6.1.bb} |    2 +-
 ...ocal_5.4.4.bb => python3-tzlocal_5.4.5.bb} |    2 +-
 ...1.7.8.bb => python3-virtualenv_21.7.16.bb} |    2 +-
 ...-wrapt_2.4.0.bb => python3-wrapt_2.4.1.bb} |    2 +-
 ...0.151.5.bb => python3-zeroconf_0.151.6.bb} |    2 +-
 ...h_2.1.0.bb => python3-send2trash_2.2.0.bb} |    9 +-
 .../{apache2_2.4.69.bb => apache2_2.4.71.bb}  |    3 +-
 .../{nginx_1.30.6.bb => nginx_1.30.8.bb}      |   10 +-
 133 files changed, 2189 insertions(+), 3797 deletions(-)
 rename meta-filesystems/recipes-filesystems/zfs/{zfs_2.4.4.bb => zfs_2.4.5.bb} (98%)
 rename meta-gnome/recipes-extended/gnome-online-accounts-gtk/{gnome-online-accounts-gtk_3.50.11.bb => gnome-online-accounts-gtk_3.50.13.bb} (89%)
 rename meta-gnome/recipes-gnome/eog/{eog_50.3.bb => eog_50.4.bb} (90%)
 rename meta-gnome/recipes-gnome/evince/{evince_48.4.bb => evince_48.5.bb} (95%)
 rename meta-gnome/recipes-gnome/file-roller/{file-roller_44.7.bb => file-roller_44.8.bb} (92%)
 rename meta-gnome/recipes-gnome/gexiv2/{gexiv2-0.14_0.14.6.bb => gexiv2-0.14_0.14.7.bb} (93%)
 rename meta-gnome/recipes-gnome/gjs/{gjs_1.90.0.bb => gjs_1.90.2.bb} (95%)
 delete mode 100644 meta-gnome/recipes-gnome/gnome-keyring/gnome-keyring/0004-gkd-secret-session-drop-the-duplicate-session-unref.patch
 rename meta-gnome/recipes-gnome/gnome-keyring/{gnome-keyring_51.0.bb => gnome-keyring_51.1.bb} (91%)
 rename meta-gnome/recipes-gnome/gnome-system-monitor/{gnome-system-monitor_51.0.bb => gnome-system-monitor_51.1.bb} (88%)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (85%)
 rename meta-gnome/recipes-gnome/papers/{papers_51.0.bb => papers_51.1.bb} (96%)
 rename meta-multimedia/recipes-multimedia/libheif/{libheif_1.23.5.bb => libheif_1.23.7.bb} (96%)
 rename meta-multimedia/recipes-multimedia/openh264/{openh264_2.6.0.bb => openh264_2.7.0.bb} (86%)
 rename meta-multimedia/recipes-support/libsrtp/{libsrtp_2.8.1.bb => libsrtp_2.8.2.bb} (94%)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb} (98%)
 rename meta-networking/recipes-connectivity/nanomsg/{nng_1.12.3.bb => nng_1.12.5.bb} (93%)
 rename meta-networking/recipes-irc/weechat/{weechat_4.10.2.bb => weechat_4.10.5.bb} (95%)
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-139986.patch
 create mode 100644 meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295_1.patch
 create mode 100644 meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295_2.patch
 rename meta-networking/recipes-support/cifs/{cifs-utils_7.8.bb => cifs-utils_7.9.bb} (97%)
 rename meta-networking/recipes-support/ndisc6/{ndisc6_1.0.8.bb => ndisc6_1.0.9.bb} (98%)
 rename meta-networking/recipes-support/uftp/{uftp_5.0.3.bb => uftp_5.0.4.bb} (84%)
 rename meta-oe/dynamic-layers/meta-python/recipes-devtools/boot-time-analysis-tools/{boot-time-analysis-tools_0.7.1.bb => boot-time-analysis-tools_0.7.2.bb} (93%)
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.bb => iperf3_3.22.1.bb} (74%)
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138160_1.patch
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138160_2.patch
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138161.patch
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138163.patch
 create mode 100644 meta-oe/recipes-connectivity/gammu/gammu/CVE-2026-138164.patch
 rename meta-oe/recipes-connectivity/hostapd/{hostapd_2.12.bb => hostapd_2.12.1.bb} (94%)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.0.bb => rabbitmq-c_0.18.1.bb} (91%)
 delete mode 100644 meta-oe/recipes-core/safec/safec/0001-vsnprintf_s-Increase-Buffer-Size-by-1.patch
 rename meta-oe/recipes-core/safec/{safec_3.9.1.bb => safec_3.9.2.bb} (86%)
 rename meta-oe/recipes-crypto/cryptsetup/{cryptsetup_2.8.8.bb => cryptsetup_2.8.9.bb} (96%)
 delete mode 100644 meta-oe/recipes-dbs/psqlodbc/files/CVE-2026-109448.patch
 rename meta-oe/recipes-dbs/psqlodbc/{psqlodbc_18.00.0002.bb => psqlodbc_18.00.0006.bb} (96%)
 delete mode 100644 meta-oe/recipes-devtools/grpc/grpc/0001-security-Update-gRPC-repo-roots.-43699.patch
 rename meta-oe/recipes-devtools/grpc/{grpc_1.84.0.bb => grpc_1.84.3.bb} (96%)
 create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-follow-up.patch
 rename meta-oe/recipes-devtools/mercurial/{mercurial_7.2.4.bb => mercurial_7.2.6.bb} (96%)
 rename meta-oe/recipes-devtools/php/{php_8.5.12.bb => php_8.5.13.bb} (98%)
 rename meta-oe/recipes-devtools/python/{python3-psycopg_3.3.6.bb => python3-psycopg_3.3.9.bb} (86%)
 rename meta-oe/recipes-extended/fd-find/{fd-find_10.5.0.bb => fd-find_10.5.2.bb} (91%)
 rename meta-oe/recipes-extended/flatpak/{flatpak_1.18.4.bb => flatpak_1.18.6.bb} (94%)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.14.0.bb => libcbor_0.14.1.bb} (84%)
 rename meta-oe/recipes-extended/libstatgrab/{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb} (77%)
 rename meta-oe/recipes-extended/plocate/{plocate_1.1.24.bb => plocate_1.1.25.bb} (76%)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
 rename meta-oe/recipes-extended/valkey/{valkey_9.1.3.bb => valkey_9.1.4.bb} (98%)
 rename meta-oe/recipes-gnome/gmime/{gmime_3.2.15.bb => gmime_3.2.16.bb} (89%)
 create mode 100644 meta-oe/recipes-graphics/gphoto2/libgphoto2/CVE-2026-138158.patch
 create mode 100644 meta-oe/recipes-graphics/neatvnc/neatvnc/0001-Use-nettle-hogweed-version-4.patch
 create mode 100644 meta-oe/recipes-graphics/neatvnc/neatvnc/0002-crypto-Remove-hash-digest-size-argument.patch
 create mode 100644 meta-oe/recipes-graphics/neatvnc/neatvnc/0003-stream-ws-handshake-Fix-crypto_hash_many-argument-mi.patch
 create mode 100644 meta-oe/recipes-graphics/neatvnc/neatvnc/0004-crypto-fix-base16-decode-buffer-length.patch
 rename meta-oe/recipes-graphics/neatvnc/{neatvnc_1.0.1.bb => neatvnc_1.0.4.bb} (71%)
 delete mode 100644 meta-oe/recipes-kernel/ipmiutil/ipmiutil/0002-configure-enable-SSL11-for-OpenSSL-4.patch
 rename meta-oe/recipes-kernel/ipmiutil/{ipmiutil_3.2.2.bb => ipmiutil_3.2.3.bb} (92%)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.16.bb => libmikmod_3.3.17.bb} (90%)
 rename meta-oe/recipes-support/bmap-writer/{bmap-writer_1.0.5.bb => bmap-writer_1.0.6.bb} (80%)
 delete mode 100644 meta-oe/recipes-support/bmap-writer/files/0001-Honour-ImageSize-for-the-last-block.patch
 delete mode 100644 meta-oe/recipes-support/bmap-writer/files/0001-device-Use-the-C-library-s-ioctl-request-type-for-BL.patch
 delete mode 100644 meta-oe/recipes-support/imapfilter/imapfilter/0001-Use-ASN1_STRING-accessors-for-opaque-ASN1_INTEGER.patch
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.5.bb => imapfilter_2.8.7.bb} (80%)
 create mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/0001-dbus-client-tests-wait-for-each-event-in-the-gpiocli.patch
 delete mode 100644 meta-oe/recipes-support/libgpiod/libgpiod-2.x/fix_gpiodbus_license.patch
 rename meta-oe/recipes-support/libgpiod/{libgpiod_2.3.1.bb => libgpiod_2.3.2.bb} (96%)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} (87%)
 rename meta-oe/recipes-support/multipath-tools/{multipath-tools_0.12.2.bb => multipath-tools_0.12.4.bb} (98%)
 rename meta-oe/recipes-support/pcsc-lite/{pcsc-lite_2.5.1.bb => pcsc-lite_2.5.4.bb} (95%)
 rename meta-oe/recipes-support/pngcheck/{pngcheck_3.0.2.bb => pngcheck_3.0.3.bb} (70%)
 rename meta-oe/recipes-support/thin-provisioning-tools/{thin-provisioning-tools_1.3.3.bb => thin-provisioning-tools_1.3.4.bb} (97%)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch-data_20251207.bb => usb-modeswitch-data_20261111.bb} (84%)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb} (91%)
 rename meta-oe/recipes-support/usbids/{usbids_2025.12.13.bb => usbids_2026.11.25.bb} (91%)
 rename meta-perl/recipes-perl/libauthen/{libauthen-sasl-perl_2.2000.bb => libauthen-sasl-perl_2.2100.bb} (92%)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20250602.bb => libmozilla-ca-perl_20261204.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-astroid_4.3.3.bb => python3-astroid_4.3.4.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-coverage_7.16.1.bb => python3-coverage_7.16.2.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-django_5.2.19.bb => python3-django_5.2.20.bb} (61%)
 rename meta-python/recipes-devtools/python/{python3-django_6.0.10.bb => python3-django_6.0.11.bb} (75%)
 rename meta-python/recipes-devtools/python/{python3-gunicorn_26.2.0.bb => python3-gunicorn_26.2.2.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-jdatetime_6.1.0.bb => python3-jdatetime_6.1.1.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-matplotlib_3.10.8.bb => python3-matplotlib_3.10.9.bb} (94%)
 rename meta-python/recipes-devtools/python/{python3-msgpack_1.2.2.bb => python3-msgpack_1.2.3.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-paramiko_5.0.0.bb => python3-paramiko_5.0.1.bb} (84%)
 rename meta-python/recipes-devtools/python/{python3-parse_1.22.2.bb => python3-parse_1.22.4.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-py7zr_1.1.3.bb => python3-py7zr_1.1.4.bb} (95%)
 rename meta-python/recipes-devtools/python/{python3-pybase64_1.5.0.bb => python3-pybase64_1.5.2.bb} (75%)
 rename meta-python/recipes-devtools/python/{python3-pylint_4.0.8.bb => python3-pylint_4.0.10.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-simpleeval_1.0.7.bb => python3-simpleeval_1.0.8.bb} (69%)
 rename meta-python/recipes-devtools/python/{python3-sqlparse_0.6.0.bb => python3-sqlparse_0.6.1.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-telnetlib3_5.0.1.bb => python3-telnetlib3_5.0.3.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.0.bb => python3-texttable_1.7.4.bb} (74%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.61.2.bb => python3-tox_4.61.5.bb} (92%)
 rename meta-python/recipes-devtools/python/{python3-typeguard_4.6.0.bb => python3-typeguard_4.6.1.bb} (88%)
 rename meta-python/recipes-devtools/python/{python3-tzlocal_5.4.4.bb => python3-tzlocal_5.4.5.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.7.8.bb => python3-virtualenv_21.7.16.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-wrapt_2.4.0.bb => python3-wrapt_2.4.1.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-zeroconf_0.151.5.bb => python3-zeroconf_0.151.6.bb} (88%)
 rename meta-python/recipes-extended/send2trash/{python3-send2trash_2.1.0.bb => python3-send2trash_2.2.0.bb} (42%)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb => apache2_2.4.71.bb} (99%)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.6.bb => nginx_1.30.8.bb} (45%)

