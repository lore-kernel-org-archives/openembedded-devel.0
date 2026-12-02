Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28220.1796180703562937560
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 19:05:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=KD0Ps5xm;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=izB2DprN;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uIHp3158890
	for <openembedded-devel@lists.openembedded.org>; Wed, 2 Dec 2026 03:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nhG/NJRSgstRfYDPAj+sGR
	f8RbzGC6g6gd0IX1X/jfg=; b=KD0Ps5xmR9/ujFHCgQ1+wr7qFACogtqOMenp+n
	Ea8GjfM0Ce4DLKOgPwv37PfybuYPL+J6y8gV58TAtDTSKDNSHgr7+hULlexxwwIG
	3vuNX4o/mIZ1hoPVC6i9/inBAJs1NuGixqNP3Cl9MO/tT2gcOsA/ijB4icls3aK2
	trAF6fhh3s7E0Y+vaMRK2yaq/CYsxH24erZBryoMfB5THQOCdyStGeUvSkBhnDtk
	xlCjBPtGusBBUXajOgmkL2m1NRk4Zu6HXTp5VzGAdRaaLZUjydyfMEBrYUuOckDF
	ZH7rb/XJOlWVaMSpeHRk9YLd0qX6Uc3c9Dtus7aoE56BPJIw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k19e1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 03:05:02 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so10327870eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 19:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796180701; x=1796785501; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nhG/NJRSgstRfYDPAj+sGRf8RbzGC6g6gd0IX1X/jfg=;
        b=izB2DprNAD8xbNxjcoAkaZI2nsOWCOETW0cRzYVUCt/eGBjNgSZfTmuPeMjg2WIcS7
         HAoYuCYrmNmIjLY5eTLpNrbqfvs/13tpokEdp0Z0eHEBXS0Ds6mBxBX/dPB+2YyxiOer
         7lECERO2pztjeRgBjeJSGCSPoL/Yp4SuXuyShCHBoaRuRO9IKo7UyjFxe13+QagkgjLt
         fJ/Yeef5kHbyvwBY7cRhbi4UmJ5VYupCZK2z8LzfGqO2Bn5Z1Igrx7HtGlNQ1Cr0f5xx
         d2W7eqPhLlOmU2OvitYXNzpo7cbIFiInvmOLyAhrFf6Ku9YcStyl9VbUTPSqfRubPPse
         POYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180701; x=1796785501;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhG/NJRSgstRfYDPAj+sGRf8RbzGC6g6gd0IX1X/jfg=;
        b=AHHAv61TM3p+wte5XNyrK2JGRt87TB6TUp7N9isiv4NuOykZQS8Wkl6AZBmi+Os0qL
         IA+XD2lbdHZJ0a0RdtqawhWMPwHPHIu5alYueTB8LdpMgaR3Y4mI5h6Jlblhs2tDt+ab
         kbfcslf5aZelPVdMaIWadhcQdBI61dAjwYd+cFTeKVcl2xDg3vH58WQT8Ykf9YT7P9Yv
         CVwb/qI02bY4FE8uqfKjJU4/cKWj/Cl0Oh02tyrG6icex/yyAZN2IgMdW2+UqH6eyKhd
         ftvzrQRC6ud920PhgxB4txNdU6N4R63/gjFyFo/DgiN82g80XG/mJ18Ebqic8ti+oS3e
         qtdw==
X-Gm-Message-State: APuU4Z9ACdwy+W3Po2ZZeuZTpV0gR51ln0vMyQc8G5JRwxhdqPxdgJ5C
	9EcGF6SrsfnwLxuXTX00tA1zpCTzTmRx0ZHtsa49+7tArC7ZHwQBoNNyZmNvDneMwLOlcEMd6p4
	GsrVNwU6L4L17fYG3MQqMvRVgUS9AZKZXuLwKG2PqkJjeVF+MFUBt4Nrk/GGK+iVJdFJxBIwqjh
	Vs6msS0guedkhJy8P4tstRWA==
X-Gm-Gg: AZFdTZdMANFEQDT4seIg9tzF2KXWRdVPhaPEK7Rt5ly8nEAQp8GXPT430WHww1tFzT2
	zlktI4/E2oHo8iHcyXQMqzNr0tGkyBjZ2HecOJbPO4SQP4bC+Na6dD56B4fBgNqwrvIdeTHLbFu
	XwEIpD839XN9IYOMMcn1R7XOYjYBvZP/Xm4YIz+NiCnBwtnKFH41yjOo6xSyfsNQsGLBTFSFOpf
	YAqoDa5LQb5v0d4k9QAfjJSfTdnUJcnLItT1ghO7eimIEUZeoq/xRZNcGPrDKCW2bjQD4KHyadv
	F1RnB/1UvQ9GiKDi2FM2M0JSFuydpk5lsAB6KjQUe+U2r+0/5MIWPVsXabQ7Og+5v5KL2nExrpk
	sLBvsmZZ/Qy144ilrj+iugd7tS5tM2HpnhNWTL2VbDWGPqhsq0m8YuVLvBpWdfZRTTedfNuhXF0
	V64+Pi
X-Received: by 2002:a05:693c:60d4:b0:369:fe81:a575 with SMTP id 5a478bee46e88-3857111f203mr46986466eec.35.1796180700750;
        Tue, 01 Dec 2026 19:05:00 -0800 (PST)
X-Received: by 2002:a05:693c:60d4:b0:369:fe81:a575 with SMTP id 5a478bee46e88-3857111f203mr46986420eec.35.1796180699918;
        Tue, 01 Dec 2026 19:04:59 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm143097368eec.11.2026.12.01.19.04.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:04:59 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 000/108] Wrynose pull request
Date: Wed,  2 Dec 2026 08:34:52 +0530
Message-ID: <cover.1796132396.git.anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 6Js__Oo5loG9cWBXSaajWcf_pQ_xeTp9
X-Proofpoint-ORIG-GUID: 6Js__Oo5loG9cWBXSaajWcf_pQ_xeTp9
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f8ade cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=iGHA9ds3AAAA:8 a=Q4-j1AaZAAAA:8 a=SXzkmgPmAAAA:8 a=NEAV23lmAAAA:8
 a=aiIX5UjjAAAA:8 a=Drt9LFRXxf5WVkQbJrYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=EWLf6cg6Bh5aS0AxDgDu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMSBTYWx0ZWRfX5qj6KjaBYadM
 QdJXwklHdgs9PzHlz9X2RQztT7fZEvBzTHS/dwzM+4rmJGBL17uP1nFJbERh6MzGsa4SFa80Z8t
 PN7in+i3tWkwh9veZHJCAkpQfJSu+Sw0Hev6K+ZnIvOxhZPQZDoLig4c2kdo+iDFwj80aUFTW7o
 m8TOLa5Cd7L9tu2haNd7ytKC5+0wgRoym94iJIzp90en6MeBEy3BChn6oXQ9goGq4YfE34jhPuF
 WdATp5u9pR2hY64tZDcTc1NMCs62hd3og/91wDiCmOroykBvdPS7xMvYysXENztKX2GnUc+OWaA
 0asRGfEqAGomShryfcb1DRklUolrda1YK8A9XMLxhYmE0pF0PCsCjvAtNU3qsMuJeHhvyS9VSkQ
 RKgccP3IqvEHURkYN6q8ZReBObw5mr974CDI9X48VSP7oqcWgHdP9t1NuZgcOGhboG0AQHgISSo
 2TeI2YwkopV5QB65MjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMSBTYWx0ZWRfX+/Bnoz9F/88B
 eM/TwBD85KocVwcgofNHVnrrFuDNxI66Xajw47Ujz2F7agizK9p6bM1cfxgA/+EroxRg08sFJWY
 cMX7h7RteRcSOmFRwzoXiyFmTvA7D4A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020011
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 03:05:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133799

Please merge these changes in wrynose. Tested locally and on autobuilder.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2029

The following changes since commit c0fcd7cca3760ef24e087ac4a31b8f357cb204da:

  pgpool2: 4.6.4 -> 4.6.6 (2026-11-09 11:17:15 +0530)

are available in the Git repository at:

  https://git.openembedded.org/meta-openembedded-contrib anujm/wrynose
  https://git.openembedded.org/meta-openembedded-contrib/log/?h=anujm/wrynose

for you to fetch changes up to e720cf76b3437f106682805e21e9dfcd0558d6ea:

  vboxguestdrivers: fix vboxvideo build on kernels with restore force parameter (2026-12-01 10:37:42 +0530)

----------------------------------------------------------------

Ankur Tyagi (6):
  proftpd: upgrade 1.3.9d -> 1.3.9e
  brotli: set CVE_PRODUCT to "google:brotli"
  tinyproxy: patch CVE-2026-125371
  imapfilter: upgrade 2.8.5 -> 2.8.6
  thin-provisioning-tools: upgrade 1.3.3 -> 1.3.4
  apache2: upgrade 2.4.69 -> 2.4.70

Anuj Mittal (1):
  vboxguestdrivers: fix vboxvideo build on kernels with restore force
    parameter

Ashishkumar Parmar (18):
  python3-msgpack: fix CVE-2026-57585
  python3-h2: fix CVE-2026-71554
  cups-filters: Ignore CVE-2024-47850
  python3-socketio: Fix CVE-2026-48804
  rsyslog: Fix CVE-2026-55556
  rsyslog: Fix CVE-2026-61548
  openldap: mark CVE-2020-15719 as disputed
  python3-aiohttp: fix CVE-2026-123817
  python3-aiohttp: fix CVE-2026-128124
  python3-aiohttp: fix CVE-2026-128125
  python3-aiohttp: fix CVE-2026-128126
  python3-aiohttp: fix CVE-2026-128127
  python3-aiohttp: fix CVE-2026-128128
  python3-aiohttp: fix CVE-2026-128129
  python3-aiohttp: ignore CVE-2026-128131
  python3-aiohttp: fix CVE-2026-128132
  python3-aiohttp: mark CVE-2026-128130 patched
  python3-scapy: fix CVE-2026-128237 and CVE-2026-128238

Awais Belal (2):
  mongodb: fix build with python 3.12
  mongodb: update to 4.4.29

Darsh Kelaiya (5):
  libdbi-perl: fix CVE-2026-78030
  libdbi-perl: fix CVE-2026-111879
  libdbi-perl: fix CVE-2026-88815
  libdbi-perl: fix CVE-2026-88816
  libdbi-perl: fix CVE-2026-108518

Devansh Patel (3):
  jq: fix CVE-2026-40164
  open-vm-tools: Ignore CVE-2026-123894
  tnftp: mark CVE-2004-1294 as fixed

Gyorgy Sarvari (2):
  mongodb: upgrade 4.4.29 -> 4.4.30
  mongodb: ignore CVE-2025-14911

Hetvi Thakar (14):
  python3-oauthlib: fix CVE-2026-49265
  python3-oauthlib: fix CVE-2026-49264
  python3-oauthlib: fix CVE-2026-118669
  python3-oauthlib: fix CVE-2026-49272
  nginx: fix CVE-2026-97205
  nginx: fix CVE-2026-123633
  nginx: fix CVE-2026-123640
  nginx: fix CVE-2026-120967
  nginx: fix CVE-2026-118899
  nginx: fix CVE-2026-123634
  nginx: fix CVE-2026-123007
  nginx: fix CVE-2026-113425
  nginx: fix CVE-2026-121810
  nginx: fix CVE-2026-125283

Jason Schonberg (5):
  nodejs: upgrade 22.23.4 -> 22.23.5
  php: upgrade 8.5.12 -> 8.5.13
  apache2: upgrade 2.4.70 -> 2.4.71
  libmozilla-ca-perl: upgrade 20250602 -> 20260813
  libmozilla-ca-perl: upgrade 20260813 -> 20261020

Khem Raj (35):
  tiobench: Allow large file support with musl
  mongodb: Fix build with current python, SCons, clang and OpenSSL
  mongodb: Backport fix for SERVER-49099
  mongodb: Keep build paths out of buildInfo
  frr: Fix build with bison rejecting paths in output directives
  wireshark: upgrade 4.6.9 -> 4.6.10
  power-profiles-daemon: Fix configure without systemd
  python3-execnet: Fix test_remote_exec_module_is_removed ptest
  bpftool-native: Fix build on arm64 hosts with linux-libc-dev 7.3
  wvstreams, wvdial: Build with gcc
  caps: Build with gcc
  python3-zstandard: Fix RDEPENDS override syntax
  khronos-cts: Add leading space to SRC_URI appends
  ttf-sazanami: Set RPROVIDES on the font packages
  owfs: Register systemd services on the server packages
  python3-freezegun: Add missing zoneinfo ptest dependency
  libcdio-paranoia: Enable linker version script explicitly
  musl-nscd: Fix parallel build race on generated sources
  libsmi: Fix a parallel build race between bison and flex
  cjson: Install CMake package files with relative paths
  libsdl3-image: upgrade 3.4.4 -> 3.4.8
  libgtop: upgrade 2.41.3 -> 2.41.4
  proftpd: upgrade 1.3.9e -> 1.3.9f
  imapfilter: upgrade 2.8.6 -> 2.8.7
  opengl-es-cts: upgrade 3.2.14.0 -> 3.2.14.1
  arno-iptables-firewall: upgrade 2.1.2a -> 2.1.3
  mosquitto: upgrade 2.1.2 -> 2.1.4
  libstatgrab: upgrade 0.92.1 -> 0.92.2
  libmozilla-ca-perl: upgrade 20261020 -> 20261105
  libuser: Fetch from codeberg.org/libuser/libuser
  mailcap: Fetch from github.com/InfrastructureServices/mailcap
  phoronix-test-suite: Fetch from GitHub releases
  relayd: Fetch over https
  libubox: Fetch over https
  libchamplain: Fetch from gitlab.gnome.org

Leon Anavi (4):
  python3-httplib2: Upgrade 0.32.0 -> 0.32.1
  usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
  python3-cloudpickle: Upgrade 3.1.2 -> 3.1.3
  python3-reedsolo: Upgrade 2.1.0b1 -> 2.1.1b1

Marek Vasut (1):
  overlayfs-tools: Inhibit tests on configure

Peter Suti (1):
  conserver: only inherit useradd with systemd

Vaibhav Jindal (1):
  tiobench: update to latest upstream version

Wang Mingyu (1):
  7zip: upgrade 26.00 -> 26.01

Wolfgang Meyer (1):
  fbida: opengl is not required in DISTRO_FEATURES

Yogita Urade (8):
  python3-twisted: Fix CVE-2026-83813
  python3-twisted: Fix CVE-2026-115877
  python3-twisted: Fix CVE-2026-115774
  python3-twisted: Fix CVE-2026-115776
  python3-twisted: Fix CVE-2026-115778
  python3-tornado: Fix CVE-2026-123535
  python3-tornado: Fix CVE-2026-123534
  python3-tornado: Fix CVE-2026-126347

 .../recipes-filesystems/owfs/owfs_3.2p4.bb    |    8 +-
 .../overlayfs/overlayfs-tools_v2025.01.bb     |    4 +
 .../libchamplain/libchamplain_0.12.21.bb      |    4 +-
 .../{libgtop_2.41.3.bb => libgtop_2.41.4.bb}  |    2 +-
 .../recipes-support/libuser/libuser_0.64.bb   |   10 +-
 .../recipes-multimedia/caps/caps_0.9.26.bb    |    3 +
 ...{mosquitto_2.1.2.bb => mosquitto_2.1.4.bb} |    5 +-
 .../recipes-connectivity/relayd/relayd_git.bb |    2 +-
 .../{proftpd_1.3.9d.bb => proftpd_1.3.9f.bb}  |    2 +-
 .../CVE-2026-128237_CVE-2026-128238.patch     |  269 ++
 .../python/python3-scapy_2.6.1.bb             |    1 +
 ....2a.bb => arno-iptables-firewall_2.1.3.bb} |    2 +-
 ...ths-in-bison-output-defines-directiv.patch |   54 +
 .../recipes-protocols/frr/frr_10.6.1.bb       |    1 +
 .../open-vm-tools/open-vm-tools_13.0.10.bb    |    4 +
 .../tinyproxy/tinyproxy/CVE-2026-125371.patch |   70 +
 .../tinyproxy/tinyproxy_1.11.3.bb             |    1 +
 .../recipes-support/tnftp/tnftp_20260211.bb   |    3 +
 ...wireshark_4.6.9.bb => wireshark_4.6.10.bb} |    2 +-
 ...stead-of-pkg_resources-for-version-p.patch |   51 +
 ...001-free_mon-Include-missing-cstdint.patch |   28 -
 ...econfig.py-python-3.12-compatibility.patch |   57 +
 ...call-to-CheckLibWithHeader-as-a-keyw.patch |   56 +
 .../0003-boost-Fix-build-with-clang-23.patch  |  176 +
 .../0004-ssl-Fix-build-with-OpenSSL-4.patch   |  117 +
 ...ove-the-Node-swap-function-in-Biggie.patch |   58 +
 .../mongodb/mongodb/oe-buildinfo.vars         |   11 +
 .../recipes-dbs/mongodb/mongodb_git.bb        |   20 +-
 .../phoronix-test-suite_10.8.4.bb             |    2 +-
 ...rc32-function-to-fix-build-using-GCC.patch |   30 -
 .../0001-Specify-printf-formats.patch         |   49 -
 .../tiobench-0.3.3/avoid-glibc-clashes.patch  |   57 -
 .../tiobench-0.3.3/tiobench-makefile.patch    |   49 -
 ...1-Allow-large-file-support-with-musl.patch |   90 +
 .../tiobench/tiobench_0.3.3.bb                |   28 -
 .../tiobench/tiobench_0.4.2+git.bb            |   25 +
 .../conserver/conserver_8.3.0.bb              |    7 +-
 .../wvdial/wvdial_1.61.bb                     |    3 +
 .../wvdial/wvstreams_4.6.1.bb                 |    3 +
 ...ake-Install-to-relative-destinations.patch |  122 +
 .../recipes-devtools/cjson/cjson_1.7.19.bb    |    1 +
 .../jq/jq/CVE-2026-40164-follow-up.patch      |   61 +
 .../jq/jq/CVE-2026-40164.patch                |   91 +
 meta-oe/recipes-devtools/jq/jq_1.8.1.bb       |    2 +
 .../recipes-devtools/libubox/libubox_git.bb   |    2 +-
 ...object-directories-before-generating.patch |   34 +
 .../recipes-devtools/musl/musl-nscd_git.bb    |    1 +
 .../{nodejs_22.23.4.bb => nodejs_22.23.5.bb}  |    2 +-
 .../perl/libdbi-perl/CVE-2026-108518.patch    |   72 +
 .../perl/libdbi-perl/CVE-2026-111879.patch    |  195 ++
 .../perl/libdbi-perl/CVE-2026-78030.patch     |  268 ++
 .../perl/libdbi-perl/CVE-2026-88815_p1.patch  |   85 +
 .../perl/libdbi-perl/CVE-2026-88815_p2.patch  |   40 +
 .../perl/libdbi-perl/CVE-2026-88816.patch     |   69 +
 .../perl/libdbi-perl_1.647.bb                 |    6 +
 ...re.ac-don-t-include-build-libtool.m4.patch |    9 +-
 ...har-Makefile.frag-Fix-phar-packaging.patch |    9 +-
 .../php/php/0003-iconv-fix-detection.patch    |    6 +-
 ...004-pear-fix-Makefile.frag-for-Yocto.patch |   13 +-
 ...enerate-phar.php-during-cross-compil.patch |    5 +-
 .../php/{php_8.5.12.bb => php_8.5.13.bb}      |    2 +-
 .../7zip/{7zip_26.00.bb => 7zip_26.01.bb}     |    2 +-
 .../recipes-extended/brotli/brotli_1.2.1.bb   |    2 +
 ...atgrab_0.92.1.bb => libstatgrab_0.92.2.bb} |    8 +-
 .../rsyslog/rsyslog/CVE-2026-55556.patch      |   72 +
 .../rsyslog/rsyslog/CVE-2026-61548.patch      |  101 +
 .../rsyslog/rsyslog_8.2512.0.bb               |    2 +
 meta-oe/recipes-graphics/fbida/fbida_2.15.bb  |    9 +-
 ...-image_3.4.4.bb => libsdl3-image_3.4.8.bb} |    2 +-
 .../ttf-fonts/ttf-sazanami_20040629.bb        |    3 +-
 .../vk-gl-cts/khronos-cts.inc                 |    4 +-
 .../vk-gl-cts/opengl-es-cts-sources.inc       |    2 +-
 ..._3.2.14.0.bb => opengl-es-cts_3.2.14.1.bb} |    2 +-
 .../bpftool/bpftool-native_6.16.bb            |    1 +
 ...s.h-Add-128-bit-integer-types-for-ar.patch |   47 +
 .../libcdio/libcdio-paranoia_10.2+2.0.2.bb    |    2 +
 .../cups/cups-filters_2.0.1.bb                |    2 +
 ...mapfilter_2.8.5.bb => imapfilter_2.8.7.bb} |    3 +-
 ...the-scanners-after-the-bison-headers.patch |   41 +
 .../recipes-support/libsmi/libsmi_0.5.0.bb    |    1 +
 .../recipes-support/mailcap/mailcap_2.1.54.bb |    8 +-
 .../openldap/openldap_2.6.13.bb               |    4 +
 .../thin-provisioning-tools-crates.inc        |  446 +--
 ....3.bb => thin-provisioning-tools_1.3.4.bb} |    2 +-
 .../upower/power-profiles-daemon_0.30.bb      |    2 +-
 ...witch_2.6.2.bb => usb-modeswitch_2.6.3.bb} |    2 +-
 ...-build-decide-if-drm_fb_helper_alloc.patch |   27 +-
 .../vboxguestdrivers_7.2.8.bb                 |   11 +-
 ...0602.bb => libmozilla-ca-perl_20261105.bb} |    2 +-
 .../python-h2/python3-h2/CVE-2026-71554.patch |   37 +
 .../python-h2/python3-h2_4.3.0.bb             |    1 +
 .../python3-aiohttp/CVE-2026-123817_p1.patch  |  120 +
 .../python3-aiohttp/CVE-2026-123817_p2.patch  |  317 ++
 .../python3-aiohttp/CVE-2026-128124.patch     |  118 +
 .../python3-aiohttp/CVE-2026-128125.patch     | 3115 +++++++++++++++++
 .../python3-aiohttp/CVE-2026-128126.patch     |  599 ++++
 .../python3-aiohttp/CVE-2026-128127.patch     |  291 ++
 .../python3-aiohttp/CVE-2026-128128.patch     |  206 ++
 .../python3-aiohttp/CVE-2026-128129.patch     |  677 ++++
 .../python3-aiohttp/CVE-2026-128132.patch     | 1242 +++++++
 .../python3-aiohttp/CVE-2026-54273_p2.patch   |    2 +-
 .../python/python3-aiohttp_3.13.5.bb          |   17 +
 ..._3.1.2.bb => python3-cloudpickle_3.1.3.bb} |    2 +-
 ...hed-remote-module-in-test_remote_exe.patch |   38 +
 .../python/python3-execnet_2.1.2.bb           |    2 +
 .../python/python3-freezegun_1.5.5.bb         |    1 +
 ...2_0.32.0.bb => python3-httplib2_0.32.1.bb} |    2 +-
 .../python3-msgpack/CVE-2026-57585.patch      |  267 ++
 .../python/python3-msgpack_1.1.2.bb           |    9 +-
 .../CVE-2026-118669-dependent.patch           |  237 ++
 .../python3-oauthlib/CVE-2026-118669.patch    |  602 ++++
 .../python3-oauthlib/CVE-2026-49264_p1.patch  |  200 ++
 .../python3-oauthlib/CVE-2026-49264_p2.patch  |   50 +
 .../python3-oauthlib/CVE-2026-49265_p1.patch  |   51 +
 .../python3-oauthlib/CVE-2026-49265_p2.patch  |  129 +
 .../python3-oauthlib/CVE-2026-49272_p1.patch  |  817 +++++
 .../python3-oauthlib/CVE-2026-49272_p2.patch  |  263 ++
 .../python/python3-oauthlib_3.3.1.bb          |   11 +
 .../python3-socketio/CVE-2026-48804.patch     |  117 +
 .../python/python3-socketio_5.16.3.bb         |    2 +
 .../python3-tornado/CVE-2026-123534_p1.patch  |  268 ++
 .../python3-tornado/CVE-2026-123534_p2.patch  |  425 +++
 .../python3-tornado/CVE-2026-123534_p3.patch  |   59 +
 .../python3-tornado/CVE-2026-123535_p1.patch  |   83 +
 .../python3-tornado/CVE-2026-123535_p2.patch  |   30 +
 .../python3-tornado/CVE-2026-123535_p3.patch  |   31 +
 .../python3-tornado/CVE-2026-126347.patch     |  220 ++
 .../python/python3-tornado_6.5.7.bb           |    7 +
 .../python3-twisted/CVE-2026-115774_p1.patch  |   55 +
 .../python3-twisted/CVE-2026-115774_p2.patch  |   26 +
 .../python3-twisted/CVE-2026-115776_p1.patch  |  111 +
 .../python3-twisted/CVE-2026-115776_p2.patch  |   79 +
 .../python3-twisted/CVE-2026-115778_p1.patch  |  105 +
 .../python3-twisted/CVE-2026-115778_p2.patch  |  286 ++
 .../python3-twisted/CVE-2026-115778_p3.patch  |  108 +
 .../python3-twisted/CVE-2026-115778_p4.patch  |   36 +
 .../python3-twisted/CVE-2026-115877_p1.patch  |   71 +
 .../python3-twisted/CVE-2026-115877_p2.patch  |   30 +
 .../python3-twisted/CVE-2026-115877_p3.patch  |   78 +
 .../CVE-2026-83813-regression.patch           |   62 +
 .../python3-twisted/CVE-2026-83813_p1.patch   |   62 +
 .../python3-twisted/CVE-2026-83813_p2.patch   |   36 +
 .../python3-twisted/CVE-2026-83813_p3.patch   |   35 +
 .../python3-twisted/CVE-2026-83813_p4.patch   |   28 +
 .../python/python3-twisted_25.5.0.bb          |   16 +
 ...2.1.0b1.bb => python3-reedsolo_2.1.1b1.bb} |    2 +-
 .../python3-zstandard_0.25.0.bb               |    2 +-
 .../{apache2_2.4.69.bb => apache2_2.4.71.bb}  |    3 +-
 .../files/CVE-2026-113425-dependent.patch     |   88 +
 .../nginx/files/CVE-2026-113425_p1.patch      |   40 +
 .../nginx/files/CVE-2026-113425_p2.patch      |   83 +
 .../nginx/files/CVE-2026-113425_p3.patch      |   67 +
 .../nginx/files/CVE-2026-113425_p4.patch      |  112 +
 .../nginx/files/CVE-2026-118899_p1.patch      |   43 +
 .../nginx/files/CVE-2026-118899_p2.patch      |   37 +
 .../nginx/files/CVE-2026-120967.patch         |   42 +
 .../nginx/files/CVE-2026-121810.patch         |   64 +
 .../nginx/files/CVE-2026-123007.patch         |   90 +
 .../nginx/files/CVE-2026-123633.patch         |   49 +
 .../files/CVE-2026-123634-dependent.patch     |   71 +
 .../nginx/files/CVE-2026-123634.patch         |  135 +
 .../nginx/files/CVE-2026-123640_p1.patch      |  121 +
 .../nginx/files/CVE-2026-123640_p2.patch      |   61 +
 .../nginx/files/CVE-2026-125283.patch         |   35 +
 .../nginx/files/CVE-2026-97205.patch          |  153 +
 .../recipes-httpd/nginx/nginx_1.28.3.bb       |   17 +
 .../recipes-httpd/nginx/nginx_1.29.7.bb       |   17 +
 167 files changed, 15932 insertions(+), 558 deletions(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (85%)
 rename meta-networking/recipes-connectivity/mosquitto/{mosquitto_2.1.2.bb => mosquitto_2.1.4.bb} (94%)
 rename meta-networking/recipes-daemons/proftpd/{proftpd_1.3.9d.bb => proftpd_1.3.9f.bb} (99%)
 create mode 100644 meta-networking/recipes-devtools/python/python3-scapy/CVE-2026-128237_CVE-2026-128238.patch
 rename meta-networking/recipes-filter/arno-iptables-firewall/{arno-iptables-firewall_2.1.2a.bb => arno-iptables-firewall_2.1.3.bb} (97%)
 create mode 100644 meta-networking/recipes-protocols/frr/frr/0001-lib-Don-t-use-paths-in-bison-output-defines-directiv.patch
 create mode 100644 meta-networking/recipes-support/tinyproxy/tinyproxy/CVE-2026-125371.patch
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.9.bb => wireshark_4.6.10.bb} (97%)
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-Use-packaging-instead-of-pkg_resources-for-version-p.patch
 delete mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-free_mon-Include-missing-cstdint.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0001-moduleconfig.py-python-3.12-compatibility.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0002-SConstruct-Pass-call-to-CheckLibWithHeader-as-a-keyw.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0003-boost-Fix-build-with-clang-23.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0004-ssl-Fix-build-with-OpenSSL-4.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/0005-SERVER-49099-Remove-the-Node-swap-function-in-Biggie.patch
 create mode 100644 meta-oe/dynamic-layers/meta-python/recipes-dbs/mongodb/mongodb/oe-buildinfo.vars
 delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/0001-Drop-inline-of-crc32-function-to-fix-build-using-GCC.patch
 delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/0001-Specify-printf-formats.patch
 delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/avoid-glibc-clashes.patch
 delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench-0.3.3/tiobench-makefile.patch
 create mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench/0001-Allow-large-file-support-with-musl.patch
 delete mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench_0.3.3.bb
 create mode 100644 meta-oe/recipes-benchmark/tiobench/tiobench_0.4.2+git.bb
 create mode 100644 meta-oe/recipes-devtools/cjson/cjson/0001-CMake-Install-to-relative-destinations.patch
 create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-follow-up.patch
 create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164.patch
 create mode 100644 meta-oe/recipes-devtools/musl/musl-nscd/0001-Makefile-Create-object-directories-before-generating.patch
 rename meta-oe/recipes-devtools/nodejs/{nodejs_22.23.4.bb => nodejs_22.23.5.bb} (99%)
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-108518.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-111879.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-78030.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815_p1.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815_p2.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88816.patch
 rename meta-oe/recipes-devtools/php/{php_8.5.12.bb => php_8.5.13.bb} (99%)
 rename meta-oe/recipes-extended/7zip/{7zip_26.00.bb => 7zip_26.01.bb} (98%)
 rename meta-oe/recipes-extended/libstatgrab/{libstatgrab_0.92.1.bb => libstatgrab_0.92.2.bb} (77%)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-55556.patch
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-61548.patch
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.4.bb => libsdl3-image_3.4.8.bb} (90%)
 rename meta-oe/recipes-graphics/vk-gl-cts/{opengl-es-cts_3.2.14.0.bb => opengl-es-cts_3.2.14.1.bb} (94%)
 create mode 100644 meta-oe/recipes-kernel/bpftool/bpftool/0002-tools-linux-types.h-Add-128-bit-integer-types-for-ar.patch
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.5.bb => imapfilter_2.8.7.bb} (90%)
 create mode 100644 meta-oe/recipes-support/libsmi/libsmi/0001-lib-Makefile.am-order-the-scanners-after-the-bison-headers.patch
 rename meta-oe/recipes-support/thin-provisioning-tools/{thin-provisioning-tools_1.3.3.bb => thin-provisioning-tools_1.3.4.bb} (97%)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb} (91%)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20250602.bb => libmozilla-ca-perl_20261105.bb} (88%)
 create mode 100644 meta-python/recipes-connectivity/python-h2/python3-h2/CVE-2026-71554.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-123817_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-123817_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128124.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128125.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128126.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128127.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128128.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128129.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-128132.patch
 rename meta-python/recipes-devtools/python/{python3-cloudpickle_3.1.2.bb => python3-cloudpickle_3.1.3.bb} (86%)
 create mode 100644 meta-python/recipes-devtools/python/python3-execnet/0001-testing-Drop-cached-remote-module-in-test_remote_exe.patch
 rename meta-python/recipes-devtools/python/{python3-httplib2_0.32.0.bb => python3-httplib2_0.32.1.bb} (84%)
 create mode 100644 meta-python/recipes-devtools/python/python3-msgpack/CVE-2026-57585.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-118669-dependent.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-118669.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49264_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49264_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49265_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49265_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49272_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-oauthlib/CVE-2026-49272_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-socketio/CVE-2026-48804.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123534_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-123535_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-tornado/CVE-2026-126347.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115774_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115774_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115776_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115776_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115778_p4.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-115877_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813-regression.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p3.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-twisted/CVE-2026-83813_p4.patch
 rename meta-python/recipes-devtools/python3-reedsolo/{python3-reedsolo_2.1.0b1.bb => python3-reedsolo_2.1.1b1.bb} (77%)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb => apache2_2.4.71.bb} (99%)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425-dependent.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p2.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p3.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-113425_p4.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-118899_p2.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-120967.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-121810.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123007.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123633.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123634-dependent.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123634.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123640_p1.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-123640_p2.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-125283.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch

-- 
2.55.0

