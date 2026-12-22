Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76577.1797951405261571563
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 06:56:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=AcoWfKRX;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=PIWzC68g;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELYHO2350653
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 14:56:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j2Ay3d/Nvn2JhCSu8DshOz
	IIrorXku7teRzLWZ3s6eI=; b=AcoWfKRXKZlyQYVZEZLqYmAONXpTMSZXSvrPs0
	yRx5LiGzKa8GzFMbQLVCWLhtIOmG1MMaRTvI7s6+4LbczwMl61cb+IguZ2EgsrGs
	HlzLOj3apsuabSRKkeU3sZVQbNrCmyTNJHYTp7gD5kjy+60+P7FsTJ+B6pOWTcGL
	4S8HdLVyMr+91OofKN5eH1/BN/C0Znsn+5JsClQkXaDcLnMS2qYHkS4LNRqAbeJP
	/deh8wNcrLfdCnFHRB2BjOUPibHhGYJxMNg1ChU6eFV/F5nr3GrzISeH2yaKUUf3
	vhtBEkRkRHv5SEnfUueoCY3I2SMaUMJqqAsjOtJxbJgSq/WA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk7g9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 14:56:44 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso852600c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 06:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951404; x=1798556204; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2Ay3d/Nvn2JhCSu8DshOzIIrorXku7teRzLWZ3s6eI=;
        b=PIWzC68gqANOo2JjffyQO6xybcu0tm35yGWDu4A2m6UfNJBDiL8ULTuArgapV1WQU2
         Z6iNDm/4eNlG9oq9y06yUjyLe7ADFZeC+hZYsqmCknmTimZzTm0akV7nfcKvh5b8g7QE
         kxPIjMeXioCkxpgL65TSBiPtZa/wKRlacKPioQqRkMmk5Dn4wLyXBbnkzYE0F5BqrSju
         v1P1scRvDdNAhVGlwWCTDLfd4u1HyPAA5/xy2y9D8GKIIHWjbuEYHttny9rjpxAvCIiR
         tvQ6V8UH8lZ4vwo+2jQxNRriAcBXWuuYYDvhfMMbDnjAY4L28ZsZq1xCjFDEVKYOIcdO
         3DTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951404; x=1798556204;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2Ay3d/Nvn2JhCSu8DshOzIIrorXku7teRzLWZ3s6eI=;
        b=svOciw2NHKZ3kcimuYSrUIu8zPVkH57g2AwelpUeqEYeir/YvNYvYQjqagW7afap3f
         TlsRpjAPDLgchPk+NVnjW0bJYqbHn0l0vc3Q7yb+9Hr0CtMvyzvNw4JflFsTU4gsMEOh
         n1JjBuMhz6wVZQ4uOemeHorD7KNXwOYqwgYq30YcTayCmA4a9F7ze56M8YZOQ3zzg0A8
         klrlFJm//34ePwvreygPI9UVtpkjaQzsy2JFA4+gao7k/Ddfo7rsBgEBBHTHxXlnHQDZ
         w4SCznO36cdM7Hn3j8BKhVYlzdyDqV1XpsgZKTtpYQSUsZIULgOlSjLuyZBzCJ2FWPHp
         CT4w==
X-Gm-Message-State: AB4q+uFtO99MNvYUzfKp0Wf3P46bfsbJy5sier4bU+NjbnNau5pmUmDQ
	z02/Cnu4jo4n0NVSUR8o+eEwKrh5wY5Cqm9JZUNpHuvjxPoAUyVCmWFwsi+qxO1ptpt0/hKlRER
	GsXtdJSwXqgGvM+2LJ6/yr5eVgoqaCxTRTFoEAjyDmEMlVWC+x/MwFUhwL2ETm5aZUSAYLxhChw
	BND8yRSs1TSGHSaJPIzAuQbw==
X-Gm-Gg: AZFdTZdUt2hvS9HYAXXuUJLrzlPdkAnrQTiAv6e22z2xfhVtpJ64muJ13jKxBkMH0tN
	dqA+Ky81exUd6C8V6tJqG1+JmIi2WYWnIHorDPACgZ9sg1S8cxK8zd2Qm17GdTJqpvEouT+4qNI
	I+33Lh523vTPh4Zvo5ztv0Rrm7gHKGOz/OVI25qzGQtmhQV9o+DJMYU9CJ8gd5j8/2fjPJPYjN6
	oqft9AkcAguNs9DWZ+thr+rO+HbVy6/3PfIv82I0YxuOS7yUtU7tw6Aem6mhDbDl6uKfUeyK+v2
	jeL8mE7Oit14TQWaC5/CCZEpLhdy60mpAfZ+HTxws8MueOY+Uf7Qyb6z/OZJQhoM9IQQySWDF1c
	iCPaYAH/zToQPpmIY7Ea24TyXJwfXBy27D49bVXfUC2ninZ5twfFk9R4IDsYipvZ33jReBF8j14
	SzimHzpSSwAhtYgRs=
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr1958767c88.4.1797951403534;
        Tue, 22 Dec 2026 06:56:43 -0800 (PST)
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id a92af1059eb24-1c9b26d24a6mr1958737c88.4.1797951402881;
        Tue, 22 Dec 2026 06:56:42 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm32895213c88.15.2026.12.22.06.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:56:42 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: raj.khem@gmail.com
Subject: [PATCH 00/74] Wrynose pull request
Date: Tue, 22 Dec 2026 20:26:31 +0530
Message-ID: <cover.1797932471.git.anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-ORIG-GUID: APQwTKjWsv3OLI08QY7buLhvpTZtDFvM
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8fac cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=iGHA9ds3AAAA:8 a=Q4-j1AaZAAAA:8 a=HPv-lYqbeHMEj9X4u48A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX1Ou1wqI+CJL/
 RDx1jd9+Aq4AcGymEI18QhuNDh5g0oHHhQmhXB8ZfaqwDYKVf/aV2AQA6L0h0C7L6rgLelFb/zf
 72KxD9pz//IkMQmBinqlRkw4Y9psT2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX9swm2/0r5QFx
 S65Vhl4cXq8abtr4yxJ0GkEfFrNPlvelb5mUCIZDZf8penzvxxKdRk/p+Mf1dM8Ks2iIAefOHa0
 XpR4GIPwr0g739RdtIPaLCvNWs1+LkLK/AiTQ06Z5wDtA85aYjrNnQLlOg+lHrvkGFJ1QOSwk0m
 NWQ06I8KYrveYxhMPXzyoE3nCYXzIhSiZdwA+xD2LKGY9TmL2ZkOtUtYl8cGmlyZZ4NnIho3n39
 vDKQdoLJkhPBmJSnudI076MevpdL03m7jkPp8l+gZcbGCFd+KTMrz12HNZN8c7sNA0mq3Q1eDZT
 Imshp/NzGxjfwo4x6hG9EUQy6STUuLhbMvreQascuf/7znWk4y2E2bZ4LzoKUPGgZABHea8rp3a
 DuBtVFptW/6lV9jfkqSbp8k+be6B8fTuhrnCKBc03IURoFfI4k+lpn2oUjM+waehnTCrxd4nLlf
 Exk/M6DSDe007uIQlGA==
X-Proofpoint-GUID: APQwTKjWsv3OLI08QY7buLhvpTZtDFvM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220043
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BMELYHO2350653
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 14:56:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134855

Please merge these changes in wrynose. Tested locally and on autobuilder.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2047

The following changes since commit e720cf76b3437f106682805e21e9dfcd0558d6=
ea:

  vboxguestdrivers: fix vboxvideo build on kernels with restore force par=
ameter (2026-12-01 10:37:42 +0530)

are available in the Git repository at:

  https://git.openembedded.org/meta-openembedded-contrib anujm/wrynose
  https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Danujm/w=
rynose

for you to fetch changes up to bb4179b4cd0fb7ad7774db3c3cf3e1faac2ce915:

  gpsd: fix time_t size on 32 bit kernel (2026-12-22 14:26:51 +0530)

----------------------------------------------------------------

Alex Kiernan (1):
  libopus: fix build on ARMv8 AArch32 with GCC

Anuj Mittal (3):
  php: fix build of the bundled xxHash with -Og
  ttf-google-fira: disable git LFS fetching
  ttf-noto-emoji: disable git LFS fetching

Ashishkumar Parmar (1):
  python3-paramiko: fix CVE-2026-44405

Babanpreet Singh (1):
  libsdl3: add alsa-lib to PACKAGECONFIG rdepends

Bansi Raychura (6):
  samba: Conditionally report CVE-2026-125634
  samba: Conditionally report CVE-2026-125633
  samba: Conditionally report CVE-2026-125627
  python3-gunicorn: fix CVE-2026-134820
  python3-gunicorn: fix CVE-2026-134821
  open-vm-tools: Ignore CVE-2026-123918

Colin McAllister (1):
  python3-gcovr: Add missing runtime dep

Devansh Patel (1):
  iperf3: fix CVE-2026-102253

Harish Sadineni (1):
  bcc: Add python3-pyelftools to RDEPENDS

Jason Schonberg (2):
  nodejs: upgrade 22.23.5 -> 22.24.0
  php: upgrade 8.5.13 -> 8.5.14

Joao Marcos Costa (1):
  ntpsec: fix CVE-2026-121506

Johannes Schneider (2):
  discoverable-disk-image: drop do_unpack deptask
  discoverable-disk-image: stage systemd-repart below WORKDIR

Jo=C3=A3o Marcos Costa (Schneider Electric) (2):
  ntp: add CVE-2016-1548 to CVE_STATUS_NTP
  ntpsec: add CVE_STATUS for CVE-2016-1548

Kalmath, Roopa (1):
  python3-pillow:fix CVE-2026-112403 CVE-2026-112398

Khem Raj (40):
  mbedtls: upgrade 3.6.6 -> 3.6.7
  ledmon: Fix LICENSE
  ostree: Fix LICENSE to LGPL-2.0-or-later
  gcr3: Fix LICENSE
  gtkperf: Fix LICENSE to GPL-2.0-only
  evemu-tools: Fix LICENSE
  log4c: Fix LICENSE to LGPL-2.1-only
  cxxtest: Fix LICENSE to LGPL-3.0-only
  libyui: Fix LICENSE to LGPL-2.1-only OR LGPL-3.0-only
  gnome-settings-daemon: Fix LICENSE
  libpanel: Fix LICENSE
  gupnp-dlna: Fix LICENSE to LGPL-2.0-or-later
  gupnp-igd: Fix LICENSE to LGPL-2.1-or-later
  libesmtp: Fix LICENSE to LGPL-2.1-or-later
  python3-pylint: Fix LICENSE to GPL-2.0-or-later
  python3-python-vlc: Fix LICENSE to LGPL-2.1-or-later
  python3-blivet: Fix LICENSE
  lmdb: upgrade 0.9.35 -> 0.9.36
  volume-key: Fetch the release tarball from Debian
  mbedtls: upgrade 3.6.7 -> 3.6.8
  fswebcam: Fetch from codeberg
  file-roller: upgrade 44.7 -> 44.8
  xl2tpd: upgrade 1.3.16 -> 1.3.20
  cryptsetup: upgrade 2.8.8 -> 2.8.9
  jwt-cpp: upgrade 0.7.2 -> 0.7.3
  openfortivpn: upgrade 1.24.1 -> 1.24.2
  xl2tpd: upgrade 1.3.20 -> 1.3.21
  memcached: upgrade 1.6.45 -> 1.6.46
  libsdl3-image: Upgrade 3.4.8 -> 3.4.10
  python3-qface: Add missing python3-coloredlogs dependency
  libao: Fix the PulseAudio plugin build
  python3-pyhsslms: Upgrade 2.0.0 -> 2.0.1
  python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
  python3-humanfriendly: Upgrade 10.0 -> 10.1
  gupnp: Keep events that arrive before the SUBSCRIBE response
  libgtop: Upgrade 2.41.4 -> 2.41.5
  apache2: Upgrade 2.4.71 -> 2.4.72
  python3-aenum: Upgrade 3.1.17 -> 3.1.18
  python3-pid: Upgrade 3.0.4 -> 3.0.5
  paho-mqtt-c: Upgrade 1.3.16 -> 1.3.17

Krzysztof Kaszubski (1):
  gpsd: fix time_t size on 32 bit kernel

Leon Anavi (2):
  libmspack: Upgrade 0.11alpha -> 0.12alpha
  mimic: Fix HOMEPAGE

Poornima Lokesh (1):
  python3-pillow: fix CVE-2026-112900

Thomas Roos (1):
  python3-orjson: drop maturin and mypy from RDEPENDS

Thomas Vandenabeele (1):
  syslog-ng: use /run in the tmpfiles.d drop-in

Virendrasinh Chauhan (1):
  rsyslog: fix CVE-2026-129837

Wang Mingyu (1):
  dash: upgrade 0.5.13.2 -> 0.5.13.3

Yogita Urade (3):
  python3-tornado: set status for CVE-2026-137540
  python3-sqlparse: Fix CVE-2026-84305
  python3-sqlparse: Fix CVE-2026-112307

 ...ile-roller_44.7.bb =3D> file-roller_44.8.bb} |   2 +-
 .../gnome-settings-daemon_49.1.bb             |   2 +-
 .../{libgtop_2.41.4.bb =3D> libgtop_2.41.5.bb}  |   2 +-
 .../recipes-gnome/libpanel/libpanel_1.10.4.bb |   2 +-
 .../gupnp/gupnp-dlna_0.12.0.bb                |   2 +-
 .../gupnp/gupnp-igd_1.6.0.bb                  |   2 +-
 ...ep-events-that-arrive-before-the-SUB.patch | 167 ++++
 .../gupnp/gupnp_1.6.10.bb                     |   4 +-
 .../fswebcam/fswebcam_20200725.bb             |   4 +-
 ...issing-include-warning-for-nanosleep.patch |  24 +
 .../recipes-multimedia/libao/libao_1.2.0.bb   |   6 +-
 .../recipes-multimedia/mimic/mimic_1.3.0.1.bb |   2 +-
 .../{mbedtls_3.6.6.bb =3D> mbedtls_3.6.8.bb}    |   2 +-
 ...tivpn_1.24.1.bb =3D> openfortivpn_1.24.2.bb} |   2 +-
 .../samba/samba_4.23.11.bb                    |   3 +
 .../xl2tpd/0001-Fix-build-with-GCC-15.patch   |  39 -
 .../{xl2tpd_1.3.16.bb =3D> xl2tpd_1.3.21.bb}    |   6 +-
 .../libesmtp/libesmtp_1.1.0.bb                |   2 +-
 ...emcached_1.6.45.bb =3D> memcached_1.6.46.bb} |   2 +-
 .../recipes-support/ntp/ntp_4.2.8p18.bb       |   1 +
 .../ntpsec/ntpsec/CVE-2026-121506.patch       |  52 ++
 .../recipes-support/ntpsec/ntpsec_1.2.4.bb    |   3 +
 .../open-vm-tools/open-vm-tools_13.0.10.bb    |   1 +
 .../classes/discoverable-disk-image.bbclass   |  15 +-
 .../recipes-devtools/bcc/bcc_0.36.1.bb        |   2 +-
 .../iperf3/iperf3/CVE-2026-102253.patch       |  63 ++
 .../recipes-benchmark/iperf3/iperf3_3.21.bb   |   1 +
 meta-oe/recipes-bsp/ledmon/ledmon_1.1.0.bb    |   5 +-
 ...mqtt-c_1.3.16.bb =3D> paho-mqtt-c_1.3.17.bb} |   3 +-
 ...ryptsetup_2.8.8.bb =3D> cryptsetup_2.8.9.bb} |   5 +-
 .../lmdb/{lmdb_0.9.35.bb =3D> lmdb_0.9.36.bb}   |   5 +-
 .../{jwt-cpp_0.7.2.bb =3D> jwt-cpp_0.7.3.bb}    |   3 +-
 .../oe-npm-cache                              |   0
 ....23.bb =3D> nodejs-oe-cache-native_22.24.bb} |   0
 .../{nodejs_22.23.5.bb =3D> nodejs_22.24.0.bb}  |   2 +-
 .../php/{php_8.5.13.bb =3D> php_8.5.14.bb}      |   5 +-
 .../recipes-extended/ostree/ostree_2026.1.bb  |   2 +-
 .../rsyslog/rsyslog/CVE-2026-129837.patch     |  96 +++
 .../rsyslog/rsyslog_8.2512.0.bb               |   1 +
 .../volume_key/volume-key_0.3.12.bb           |   7 +-
 meta-oe/recipes-gnome/gcr/gcr3_3.41.2.bb      |   2 +-
 .../recipes-graphics/gtkperf/gtkperf_0.40.bb  |   2 +-
 ...image_3.4.8.bb =3D> libsdl3-image_3.4.10.bb} |   4 +-
 .../recipes-graphics/libsdl3/libsdl3_3.4.8.bb |   2 +-
 .../libyui/libyui-ncurses_4.6.2.bb            |   2 +-
 .../recipes-graphics/libyui/libyui_4.6.2.bb   |   2 +-
 .../ttf-fonts/ttf-google-fira.bb              |  10 +-
 .../ttf-fonts/ttf-noto-emoji_20200916.bb      |   2 +-
 ...1-Use-vcvtaq_s32_f32-with-clang-only.patch |  32 +
 .../libopus/libopus_1.6.1.bb                  |   4 +-
 ...e-ntpshm.h-Partially-revert-42309b8f.patch |  53 ++
 .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |   1 +
 .../{dash_0.5.13.2.bb =3D> dash_0.5.13.3.bb}    |   2 +-
 .../libmspack/CVE-2026-110602.patch           |  41 -
 ...ck_0.11alpha.bb =3D> libmspack_0.12alpha.bb} |   6 +-
 .../evemu-tools/evemu-tools_git.bb            |   5 +-
 meta-oe/recipes-support/log4c/log4c_1.2.4.bb  |   2 +-
 .../syslog-ng/files/syslog-ng-tmp.conf        |   2 +-
 meta-oe/recipes-test/cxxtest/cxxtest_4.4.bb   |   2 +-
 ...i_1.10.10.bb =3D> python3-a2wsgi_1.10.11.bb} |   2 +-
 ...enum_3.1.17.bb =3D> python3-aenum_3.1.18.bb} |   2 +-
 .../python/python3-gcovr_8.6.bb               |   1 +
 .../python3-gunicorn/CVE-2026-134820_p1.patch |  95 +++
 .../python3-gunicorn/CVE-2026-134820_p2.patch | 106 +++
 .../python3-gunicorn/CVE-2026-134820_p3.patch |  79 ++
 .../python3-gunicorn/CVE-2026-134820_p4.patch | 112 +++
 .../python3-gunicorn/CVE-2026-134821.patch    | 217 +++++
 .../python/python3-gunicorn_25.3.0.bb         |   5 +
 ..._10.0.bb =3D> python3-humanfriendly_10.1.bb} |   2 +-
 .../python/python3-orjson_3.11.8.bb           |   2 -
 .../python3-paramiko/CVE-2026-44405_p1.patch  | 769 ++++++++++++++++++
 .../python3-paramiko/CVE-2026-44405_p2.patch  | 187 +++++
 .../python3-paramiko/CVE-2026-44405_p3.patch  | 108 +++
 .../python3-paramiko/CVE-2026-44405_p4.patch  | 250 ++++++
 .../python3-paramiko/CVE-2026-44405_p5.patch  |  60 ++
 .../python3-paramiko/CVE-2026-44405_p6.patch  |  60 ++
 .../python/python3-paramiko_4.0.0.bb          |   9 +
 ...hon3-pid_3.0.4.bb =3D> python3-pid_3.0.5.bb} |   2 +-
 .../CVE-2026-112403_CVE-2026-112398.patch     |  80 ++
 .../python3-pillow/CVE-2026-112900.patch      |  59 ++
 .../python/python3-pillow_12.2.0.bb           |   2 +
 ...lms_2.0.0.bb =3D> python3-pyhsslms_2.0.1.bb} |   4 +-
 .../python/python3-pylint_4.0.5.bb            |   2 +-
 .../python/python3-python-vlc_3.0.21203.bb    |   2 +-
 .../python/python3-qface_2.0.13.bb            |   1 +
 .../python3-sqlparse/CVE-2026-112307.patch    |  98 +++
 .../python3-sqlparse/CVE-2026-84305.patch     | 119 +++
 .../python/python3-sqlparse_0.5.5.bb          |   2 +
 .../python/python3-tornado_6.5.7.bb           |   1 +
 .../python-blivet/python3-blivet_3.13.2.bb    |   5 +-
 .../{apache2_2.4.71.bb =3D> apache2_2.4.72.bb}  |   2 +-
 91 files changed, 3014 insertions(+), 154 deletions(-)
 rename meta-gnome/recipes-gnome/file-roller/{file-roller_44.7.bb =3D> fi=
le-roller_44.8.bb} (92%)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.4.bb =3D> libgtop_=
2.41.5.bb} (85%)
 create mode 100644 meta-multimedia/recipes-connectivity/gupnp/gupnp/0001=
-service-proxy-Keep-events-that-arrive-before-the-SUB.patch
 create mode 100644 meta-multimedia/recipes-multimedia/libao/libao/0001-p=
ulse-fix-missing-include-warning-for-nanosleep.patch
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb =3D=
> mbedtls_3.6.8.bb} (98%)
 rename meta-networking/recipes-connectivity/openfortivpn/{openfortivpn_1=
.24.1.bb =3D> openfortivpn_1.24.2.bb} (93%)
 delete mode 100644 meta-networking/recipes-protocols/xl2tpd/xl2tpd/0001-=
Fix-build-with-GCC-15.patch
 rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.16.bb =3D> x=
l2tpd_1.3.21.bb} (92%)
 rename meta-networking/recipes-support/memcached/{memcached_1.6.45.bb =3D=
> memcached_1.6.46.bb} (95%)
 create mode 100644 meta-networking/recipes-support/ntpsec/ntpsec/CVE-202=
6-121506.patch
 create mode 100644 meta-oe/recipes-benchmark/iperf3/iperf3/CVE-2026-1022=
53.patch
 rename meta-oe/recipes-connectivity/paho-mqtt-c/{paho-mqtt-c_1.3.16.bb =3D=
> paho-mqtt-c_1.3.17.bb} (90%)
 rename meta-oe/recipes-crypto/cryptsetup/{cryptsetup_2.8.8.bb =3D> crypt=
setup_2.8.9.bb} (96%)
 rename meta-oe/recipes-dbs/lmdb/{lmdb_0.9.35.bb =3D> lmdb_0.9.36.bb} (89=
%)
 rename meta-oe/recipes-devtools/jwt-cpp/{jwt-cpp_0.7.2.bb =3D> jwt-cpp_0=
.7.3.bb} (82%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-22.23 =3D> nodej=
s-oe-cache-22.24}/oe-npm-cache (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs-oe-cache-native_22.23.bb =
=3D> nodejs-oe-cache-native_22.24.bb} (100%)
 rename meta-oe/recipes-devtools/nodejs/{nodejs_22.23.5.bb =3D> nodejs_22=
.24.0.bb} (99%)
 rename meta-oe/recipes-devtools/php/{php_8.5.13.bb =3D> php_8.5.14.bb} (=
98%)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129=
837.patch
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.8.bb =3D> lib=
sdl3-image_3.4.10.bb} (81%)
 create mode 100644 meta-oe/recipes-multimedia/libopus/libopus/0001-Use-v=
cvtaq_s32_f32-with-clang-only.patch
 create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntp=
shm.h-Partially-revert-42309b8f.patch
 rename meta-oe/recipes-shells/dash/{dash_0.5.13.2.bb =3D> dash_0.5.13.3.=
bb} (90%)
 delete mode 100644 meta-oe/recipes-support/cabextract/libmspack/CVE-2026=
-110602.patch
 rename meta-oe/recipes-support/cabextract/{libmspack_0.11alpha.bb =3D> l=
ibmspack_0.12alpha.bb} (78%)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb =3D=
> python3-a2wsgi_1.10.11.bb} (87%)
 rename meta-python/recipes-devtools/python/{python3-aenum_3.1.17.bb =3D>=
 python3-aenum_3.1.18.bb} (77%)
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/=
CVE-2026-134820_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/=
CVE-2026-134820_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/=
CVE-2026-134820_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/=
CVE-2026-134820_p4.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-gunicorn/=
CVE-2026-134821.patch
 rename meta-python/recipes-devtools/python/{python3-humanfriendly_10.0.b=
b =3D> python3-humanfriendly_10.1.bb} (86%)
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p4.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p5.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-paramiko/=
CVE-2026-44405_p6.patch
 rename meta-python/recipes-devtools/python/{python3-pid_3.0.4.bb =3D> py=
thon3-pid_3.0.5.bb} (79%)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CV=
E-2026-112403_CVE-2026-112398.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CV=
E-2026-112900.patch
 rename meta-python/recipes-devtools/python/{python3-pyhsslms_2.0.0.bb =3D=
> python3-pyhsslms_2.0.1.bb} (77%)
 create mode 100644 meta-python/recipes-devtools/python/python3-sqlparse/=
CVE-2026-112307.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-sqlparse/=
CVE-2026-84305.patch
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.71.bb =3D> apac=
he2_2.4.72.bb} (99%)

--=20
2.55.0

