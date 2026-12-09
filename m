Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1093.1796781082180226699
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 17:51:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=DSwJ3pDl;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=L8Gqu3MW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk7p43325477
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 01:51:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ou4x2GFFcqxIei24I8iKwx
	aplw/zQLLDp6RaHuabOJE=; b=DSwJ3pDluegCfP0G81EvPFMHt3StQ4v6TGkAK8
	y1CqEarGciNy0WOIA35Ez8xb0oBdplej6vEY+4G+7p15C696Jv+ep8Wd40oTFi4d
	3czhOF5qH6SLuSZp+KwwVJ6KHoKbD3MibsE5aJRrT8OeXHoBfZatECX4QjcqdOkN
	EQ0qFEVAdRKqRPZOWL17H6BIvGNs+Xs96sak9dKGa6TTvcIzhcJBRhf7ZizaiFTD
	oUg21Ahi6aWmSRwpX1boyQoBsbXEbVdsgRAjZszdRjOSwn60Jv43GVPcJQgPMDRa
	jrPyQEV8BV5yFZjeI034RoeSuRDXtJjzXBpfxhqm8/UIfF7A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh14nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 01:51:20 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so667234c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 17:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796781080; x=1797385880; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ou4x2GFFcqxIei24I8iKwxaplw/zQLLDp6RaHuabOJE=;
        b=L8Gqu3MWYvdoCAqg1LkSeUMYRLw0YNZnwSAxJDEq2Tmfz0KCZaAPxQTC+VO2BPb2Mi
         NIuu4R79l61dnVzBoFHUCIoMiLPX71IInGH+xMrT0YwEXpk9rEkoklXSneEWMiZ7/R/0
         U6UyMiwvS6bsTJ4HguuLSgflkHzgS2DMQGXcp8DBnsEzjwxtoijkLlU8oeZX/6DFPxIq
         slPILduvsNWVnXA3dmoqenI5EU654Zzah9Zsg3zeaUIODwbBZBE48NV8pyRKXswdxWj5
         OTA9HxOmJX/0Jy/KBjCaNc2wtgMDRv61Ql4eGR88SpcovQSKbioXIK4d4rp3ePtuRtjT
         /0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781080; x=1797385880;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ou4x2GFFcqxIei24I8iKwxaplw/zQLLDp6RaHuabOJE=;
        b=mqiF5B/7SgBnqb+76TYg8gwVlifiWrQELGRgvS3qq1qg9sseaz9/Jy3CP6gMor655W
         guJi5xMqVcaGw1EQfQFR8t5/JkXknvj0RIxC/Fp0M/RwYXQ5Ng+TqEAjaqk5VEZBXOkP
         i426rXvy/OlEIsFC95yz3kcJLJ4W5zP012QHuN3dOU5pjsQSDz9VTn7KOP/OrPYpyq0U
         zTdJkeaVifyB/tsIBBS7B47CQlksQsJvvymxDwH3CJ+NVacwCJJb/t2XbrNiZG3JWfVO
         t41TCM2Drk/pGHQgHs04SuxJ8Bg/Yepq2ePpKnl+eFpgtZYDXk9YMl5DBtjMTvnMX/Wc
         b+RQ==
X-Gm-Message-State: APuU4Z9iICLRlmT0YWWkOHF6ouCGl+/D5o2oLS0Pka97iTVNbIq3kr5t
	jpNkSfIIeKqZsLax36JPYnZhDoftvqq6Me0AaKZzLYNSp4dLwp8IpkiPcMjgZyTZEYfVtLfWrrr
	oxAxRzxPwdWiMUuyS5klg83DkkueQTjuza6LYGMbGV/L5JNtXu2HJF3/OFQeyJm/vW6rVeuPAA0
	Cgg//ol9K0JYMuhrtmFH2HnA==
X-Gm-Gg: AZFdTZefzy1bsTYQyCbndb+zNod1YGKDDY7fkUVk1A5JRb5izON2NELOfQ3K9DWFrAT
	y5IZATLFDuQxzl9yqBd5sfththFyov6lOf26M9BthFHJVe9Ndf7i7XrxqhA4/VtBKzVNJOTNola
	XrfL3UsqjUIMGW0tLdXVcpE+V0VutDk+JkyUWY/gAbii061BolLBDYWuf3b+R0NLP24GqZLdVvg
	AGtdTCKKE2CEpIQHs/YMUScuZvTWvipyGB/PrY+hBlkAqTEuTBrhij9V9TeIMijvs9YuXirozS9
	q4i1IEAyQ8mXxV2OCZOXPHJrJdAIZdT/y2rruxboqoDskzvVFj7lUsmgB1DCY5mjRVfjJ3tn6hX
	Yg9G56j0MULYNAOL3/STzlzix7XHVpmejRBLKwDSfO23bg9YMKkZ0zgIZMbubBCnLjWmtjCc/Z1
	1VHHsW
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b5fe883318mr841912c88.33.1796781079670;
        Tue, 08 Dec 2026 17:51:19 -0800 (PST)
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b5fe883318mr841888c88.33.1796781078811;
        Tue, 08 Dec 2026 17:51:18 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2582717c88.1.2026.12.08.17.51.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:51:18 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [PATCH 00/55] Scarthgap pull request
Date: Wed,  9 Dec 2026 07:21:06 +0530
Message-ID: <cover.1796780490.git.anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX3QVIm3qdYauE
 682Mixg4CMLaa5PEjAfKkeETyryLyM7flMljili0/PeJt54zXS5H3fMRJqwo1e4pJCO+m5jOvXl
 OYrhZQZXCGjEQvuGsEF3TjtEjDSuZhQX3dqAHoPbHdXLqiPVj6QAphG3EC3ccY2+Nov+xhpRM7P
 8nWzaxpuAJoSan3aLeglLzl+krHmOQPbOBD6sqKtOJ42tX8mfRbkZ2avYUx2PweWlR+1a+I4GUB
 +ASEItnnfg5Gafrq2Oe8LEbF+QOyYY8a/JrU2VaXeCRo4gfIebDFiug+Io/YGG2a0rfbo4rdKff
 Zx499863sjtNbrYO8glQRpEcavDY6z092AEMiMIAGwsvkshRhnI/vdRp5X4AFqZFMqTYw0rdAfU
 wUfGmUGTRes8+OS1e7sSAlHXYb4e3h1m6WNTNUZ/8KOMEXjwGyw2YezsSo078rQD4gJQNvGwEYP
 39RovGrQVkv4QObE+ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX6JHdHEyi8cLe
 YRvOObgg2AKOcdXCrsUFVIGfL9x/PUVhMV6p8Y34VrlcT8kOIst4UcyO6kMeW72P/bvpEeHpawj
 Ng7h1xZY4nw2Tb68BT2RFg6VrfcKP0I=
X-Proofpoint-GUID: 3UrlyUiDMln1KOiUo5_5GgKzX3pzT1lI
X-Proofpoint-ORIG-GUID: 3UrlyUiDMln1KOiUo5_5GgKzX3pzT1lI
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18b418 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=iGHA9ds3AAAA:8 a=Q4-j1AaZAAAA:8 a=hbcQwlL09eje5I_RZewA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 01:51:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134234

Please merge these changes in scarthgap. Tested on autobuilder and locally.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/81/builds/2040

The following changes since commit 96c2c78e13ff1b954715ff3c6d26bddd50a02509:

  fftw: Fix planner hang on musl with CLOCK_SGI_CYCLE (2026-11-23 19:47:24 +0530)

are available in the Git repository at:

  https://git.openembedded.org/meta-openembedded-contrib anujm/scarthgap
  https://git.openembedded.org/meta-openembedded-contrib/log/?h=anujm/scarthgap

for you to fetch changes up to 4cfdccb464215941c86909ed2539908d6e264adb:

  ttf-noto-emoji: disable git LFS fetching (2026-12-08 11:25:54 +0530)

----------------------------------------------------------------

Ankur Tyagi (1):
  apache2: upgrade 2.4.69 -> 2.4.70

Anuj Mittal (2):
  ttf-google-fira: disable git LFS fetching
  ttf-noto-emoji: disable git LFS fetching

Bansi Raychura (3):
  samba: Conditionally report CVE-2026-125634
  samba: Conditionally report CVE-2026-125633
  samba: Conditionally report CVE-2026-125627

Darsh Kelaiya (9):
  python3-aiohttp: fix CVE-2026-111750
  python3-aiohttp: fix CVE-2026-111749
  python3-aiohttp: fix CVE-2026-111748
  python3-aiohttp: fix CVE-2026-111066
  python3-aiohttp: fix CVE-2026-111065
  python3-aiohttp: fix CVE-2026-111064
  python3-aiohttp: fix CVE-2026-111063
  python3-aiohttp: fix CVE-2026-69243 and CVE-2026-128129
  python3-aiohttp: fix CVE-2026-69244

Devansh Patel (1):
  jq: backport CVE-2026-40164 entropy follow-up

Dickson Wu (4):
  python3-pillow: patch CVE-2026-112398 and CVE-2026-112403
  python3-pillow: patch CVE-2026-112900
  python3-pillow: patch CVE-2026-112400
  python3-pillow: patch CVE-2026-112406

Hetvi Thakar (15):
  python3-virtualenv: fix CVE-2024-53899
  python3-virtualenv: fix CVE-2026-113776
  python3-virtualenv: fix CVE-2026-113732
  python3-virtualenv: fix CVE-2026-113726
  python3-virtualenv: fix CVE-2026-113725
  python3-virtualenv: fix CVE-2026-113715
  python3-virtualenv: fix CVE-2026-113716
  python3-virtualenv: fix CVE-2026-113723
  python3-virtualenv: fix CVE-2026-113720
  python3-virtualenv: fix CVE-2026-113719
  python3-virtualenv: fix CVE-2026-113721
  python3-virtualenv: fix CVE-2026-113722
  python3-virtualenv: fix CVE-2026-102938
  python3-virtualenv: fix CVE-2026-113713
  python3-virtualenv: fix CVE-2026-102930

Hitendra Prajapati (3):
  libdbi-perl: fix for CVE-2026-88815
  libdbi-perl: fix for CVE-2026-88816
  python3-pillow: Fix CVE-2026-55380

Jason Schonberg (1):
  php: upgrade 8.2.35 -> 8.2.36

Joao Marcos Costa (1):
  nginx: fix CVE-2026-97205

Khem Raj (5):
  mbedtls: upgrade 3.6.6 -> 3.6.7
  mbedtls: upgrade 3.6.7 -> 3.6.8
  libgtop: upgrade 2.41.3 -> 2.41.4
  owfs: Register systemd services on the server packages
  phoronix-test-suite: Fetch from GitHub releases

Leon Anavi (1):
  usb-modeswitch: Upgrade 2.6.2 -> 2.6.3

Patrick Vogelaar (5):
  nginx: fix for CVE-2026-123007
  nginx: fix for CVE-2026-123634
  nginx: fix for CVE-2026-123633
  nginx: fix for CVE-2026-121810
  nginx: fix for CVE-2026-113425

Peter Marko (3):
  nss: patch CVE-2024-11704
  zchunk: patch CVE-2026-117556
  mosquitto: upgrade 2.0.22 -> 2.0.23

Virendrasinh Chauhan (1):
  rsyslog: fix CVE-2026-129837

 .../recipes-filesystems/owfs/owfs_3.2p3.bb    |   8 +-
 .../{libgtop_2.41.3.bb => libgtop_2.41.4.bb}  |   2 +-
 .../{mbedtls_3.6.6.bb => mbedtls_3.6.8.bb}    |   2 +-
 .../mosquitto/files/2895.patch                |  38 -
 ...osquitto_2.0.22.bb => mosquitto_2.0.23.bb} |   5 +-
 .../samba/samba_4.19.9.bb                     |   3 +
 .../phoronix-test-suite_10.8.4.bb             |   2 +-
 .../jq/jq/CVE-2026-40164-follow-up.patch      |  61 ++
 meta-oe/recipes-devtools/jq/jq_1.7.1.bb       |   1 +
 .../perl/libdbi-perl/CVE-2026-88815.patch     |  68 ++
 .../perl/libdbi-perl/CVE-2026-88816.patch     |  59 ++
 .../perl/libdbi-perl_1.643.bb                 |   2 +
 ...o-inline-XXH3_hashLong_withSecret-to.patch |   5 +-
 ...ext-opcache-config.m4-enable-opcache.patch |   7 +-
 ...d-php.m4-don-t-unset-cache-variables.patch |  11 +-
 ...-host-specific-info-from-header-file.patch |  11 +-
 ...re.ac-don-t-include-build-libtool.m4.patch |   9 +-
 ...005-pear-fix-Makefile.frag-for-Yocto.patch |  13 +-
 ...har-Makefile.frag-Fix-phar-packaging.patch |   8 +-
 ...pi-cli-config.m4-fix-build-directory.patch |   9 +-
 ...ext-imap-config.m4-fix-include-paths.patch |  13 +-
 ...p-don-t-use-broken-wrapper-for-mkdir.patch |   9 +-
 .../php/php/0010-iconv-fix-detection.patch    |  11 +-
 .../php/{php_8.2.35.bb => php_8.2.36.bb}      |   2 +-
 .../rsyslog/rsyslog/CVE-2026-129837.patch     | 109 +++
 .../rsyslog/rsyslog_8.2402.0.bb               |   1 +
 .../ttf-fonts/ttf-google-fira.bb              |  10 +-
 .../ttf-fonts/ttf-noto-emoji_20200916.bb      |   2 +-
 .../nss/nss/CVE-2024-11704.patch              |  30 +
 meta-oe/recipes-support/nss/nss_3.98.bb       |   1 +
 ...witch_2.6.2.bb => usb-modeswitch_2.6.3.bb} |   2 +-
 .../zchunk/zchunk/CVE-2026-117556-01.patch    | 150 ++++
 .../zchunk/zchunk/CVE-2026-117556-02.patch    | 329 +++++++++
 .../zchunk/zchunk/CVE-2026-117556-03.patch    | 150 ++++
 .../recipes-support/zchunk/zchunk_1.4.0.bb    |   7 +-
 .../python3-aiohttp/CVE-2026-111063_p1.patch  | 122 ++++
 .../python3-aiohttp/CVE-2026-111063_p2.patch  | 257 +++++++
 .../python3-aiohttp/CVE-2026-111064.patch     | 398 +++++++++++
 .../python3-aiohttp/CVE-2026-111065.patch     | 171 +++++
 .../python3-aiohttp/CVE-2026-111066_p1.patch  | 397 +++++++++++
 .../python3-aiohttp/CVE-2026-111066_p2.patch  |  59 ++
 .../python3-aiohttp/CVE-2026-111748_p1.patch  | 410 +++++++++++
 .../python3-aiohttp/CVE-2026-111748_p2.patch  | 259 +++++++
 .../python3-aiohttp/CVE-2026-111749.patch     | 197 +++++
 .../python3-aiohttp/CVE-2026-111750.patch     |  84 +++
 .../CVE-2026-69243_CVE-2026-128129.patch      | 673 ++++++++++++++++++
 .../python3-aiohttp/CVE-2026-69243_p1.patch   | 300 ++++++++
 .../python3-aiohttp/CVE-2026-69243_p2.patch   |  93 +++
 .../python3-aiohttp/CVE-2026-69244.patch      | 248 +++++++
 .../python/python3-aiohttp_3.9.5.bb           |  14 +
 .../CVE-2026-112398_CVE-2026-112403.patch     |  37 +
 .../python3-pillow/CVE-2026-112400.patch      |  30 +
 .../python3-pillow/CVE-2026-112406.patch      |  26 +
 .../python3-pillow/CVE-2026-112900.patch      |  28 +
 .../python3-pillow/CVE-2026-55380.patch       |  66 ++
 .../python/python3-pillow_10.3.0.bb           |   5 +
 .../python3-virtualenv/CVE-2024-53899.patch   | 427 +++++++++++
 .../python3-virtualenv/CVE-2026-102930.patch  | 285 ++++++++
 .../python3-virtualenv/CVE-2026-102938.patch  |  59 ++
 .../python3-virtualenv/CVE-2026-113713.patch  |  36 +
 .../python3-virtualenv/CVE-2026-113715.patch  | 107 +++
 .../python3-virtualenv/CVE-2026-113716.patch  | 117 +++
 .../python3-virtualenv/CVE-2026-113719.patch  | 141 ++++
 .../python3-virtualenv/CVE-2026-113720.patch  | 135 ++++
 .../python3-virtualenv/CVE-2026-113721.patch  | 294 ++++++++
 .../python3-virtualenv/CVE-2026-113722.patch  | 207 ++++++
 .../python3-virtualenv/CVE-2026-113723.patch  |  96 +++
 .../python3-virtualenv/CVE-2026-113725.patch  |  76 ++
 .../python3-virtualenv/CVE-2026-113726.patch  |  97 +++
 .../python3-virtualenv/CVE-2026-113732.patch  |  66 ++
 .../python3-virtualenv/CVE-2026-113776.patch  | 148 ++++
 .../bash-prompt-escaping-prerequisite.patch   |  42 ++
 .../bash-prompt-state-followup.patch          | 160 +++++
 .../ensure-within-prerequisite.patch          | 107 +++
 .../fish3-multibyte-quoting.patch             | 165 +++++
 .../powershell-curly-quotes.patch             | 103 +++
 .../seed-isolate-pip-install.patch            | 104 +++
 .../seed-isolate-wheel-cache.patch            | 287 ++++++++
 .../seed-pypi-verified-https.patch            | 178 +++++
 .../seed-record-exclusive-write.patch         |  48 ++
 .../seed-require-wheel-digests.patch          | 205 ++++++
 .../seed-verify-wheels-before-caching.patch   | 359 ++++++++++
 .../python/python3-virtualenv_20.25.3.bb      |  30 +-
 .../{apache2_2.4.69.bb => apache2_2.4.70.bb}  |   2 +-
 .../nginx/files/CVE-2026-97205.patch          | 156 ++++
 .../nginx-1.26.3/CVE-2026-113425-01.patch     |  94 +++
 .../nginx-1.26.3/CVE-2026-113425-02.patch     |  44 ++
 .../nginx-1.26.3/CVE-2026-113425-03.patch     |  87 +++
 .../nginx-1.26.3/CVE-2026-113425-04.patch     |  72 ++
 .../nginx-1.26.3/CVE-2026-113425-05.patch     | 116 +++
 .../nginx/nginx-1.26.3/CVE-2026-121810.patch  |  70 ++
 .../nginx/nginx-1.26.3/CVE-2026-123007.patch  |  95 +++
 .../nginx/nginx-1.26.3/CVE-2026-123633.patch  |  52 ++
 .../nginx-1.26.3/CVE-2026-123634-01.patch     |  75 ++
 .../nginx-1.26.3/CVE-2026-123634-02.patch     | 139 ++++
 meta-webserver/recipes-httpd/nginx/nginx.inc  |   1 +
 .../recipes-httpd/nginx/nginx_1.26.3.bb       |  14 +-
 97 files changed, 9994 insertions(+), 126 deletions(-)
 rename meta-gnome/recipes-gnome/libgtop/{libgtop_2.41.3.bb => libgtop_2.41.4.bb} (80%)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb => mbedtls_3.6.8.bb} (98%)
 delete mode 100644 meta-networking/recipes-connectivity/mosquitto/files/2895.patch
 rename meta-networking/recipes-connectivity/mosquitto/{mosquitto_2.0.22.bb => mosquitto_2.0.23.bb} (95%)
 create mode 100644 meta-oe/recipes-devtools/jq/jq/CVE-2026-40164-follow-up.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88815.patch
 create mode 100644 meta-oe/recipes-devtools/perl/libdbi-perl/CVE-2026-88816.patch
 rename meta-oe/recipes-devtools/php/{php_8.2.35.bb => php_8.2.36.bb} (99%)
 create mode 100644 meta-oe/recipes-extended/rsyslog/rsyslog/CVE-2026-129837.patch
 create mode 100644 meta-oe/recipes-support/nss/nss/CVE-2024-11704.patch
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb} (91%)
 create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-01.patch
 create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-02.patch
 create mode 100644 meta-oe/recipes-support/zchunk/zchunk/CVE-2026-117556-03.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111063_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111063_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111064.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111065.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111066_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111066_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111748_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111748_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111749.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-111750.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_CVE-2026-128129.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_p1.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69243_p2.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-aiohttp/CVE-2026-69244.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112398_CVE-2026-112403.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112400.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112406.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-55380.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2024-53899.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102938.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113713.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113715.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113716.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113719.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113720.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113721.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113722.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113723.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113725.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113726.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113732.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-113776.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/bash-prompt-escaping-prerequisite.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/bash-prompt-state-followup.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/ensure-within-prerequisite.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/fish3-multibyte-quoting.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/powershell-curly-quotes.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-record-exclusive-write.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.69.bb => apache2_2.4.70.bb} (99%)
 create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-01.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-02.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-03.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-04.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-113425-05.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-121810.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123007.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123633.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123634-01.patch
 create mode 100644 meta-webserver/recipes-httpd/nginx/nginx-1.26.3/CVE-2026-123634-02.patch

-- 
2.55.0

