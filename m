Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71290.1797931794433603666
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=pHZC6/V0;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=DikR4wAw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BH6l3322466
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=aWGwH74JUyR
	BHVAOewPhTS0rnu674ymPlm82kLFNuyw=; b=pHZC6/V09dvL4ZBStPa+YfRjbbG
	wfPGGiwYMuJi8rinkWqH0jNd9VwJLq0SEUXqCJ3E+HVfqJJBLvC7h2/WbKJ5LLtl
	bTdLlyLc1Kp9RjUqwUw8+tT29Gvidu8e74g0Y/X/3wPAVEGNhOTp54kBpL+4Zcyi
	2BnIQKJcq191wmxhgcLy/VbInv5Q6fW/HIr96zU0lM5aZnaXMTf5XtL05G2zA6dQ
	uj/dDjsFSdrnlEe/rG3aKHMHujLbhgPM9aaRciFG4xWRw+Nc2XIZ+NBUepTkWqAD
	Bw0282J/cDaGWDII9lERqTGNvrdWsX/g4rNMSDAZBTo4E+wrlUCdtzEADAA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec90h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso812465eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931792; x=1798536592; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWGwH74JUyRBHVAOewPhTS0rnu674ymPlm82kLFNuyw=;
        b=DikR4wAw/JiDHodwg9GxNxKDBxhgTA0CvoE/ZbozYwl0elMt6TFpOrz86QXL+YhnqD
         nyS03cdVBdJW/c8fz0Q+0nduLcSKMO7zJlyhXLFtbmdtB3X9obvM7Ut/OdO53+pS7qb7
         4anT16d//om2Nc1+dXIMwK72hSwcjjLsfbk/Rov+U8/IVXQVVl0KWrL1NKM9Dm3UxBGZ
         Y4/30y4k1gVC+TuhlGlI9MGv2DKfRT4UDQhdUJ2twU/GUIYN5OwDhr3wIRLSKPfyPb+W
         nf36svULCYyd4CaZfA95hqLhQZ66NhVETHBvQdHucrdOmwglqgLXLVxKRAItvGC5ztfl
         zgBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931792; x=1798536592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aWGwH74JUyRBHVAOewPhTS0rnu674ymPlm82kLFNuyw=;
        b=fyrt/zZY+/sA4VGrlQmoQqlpMg6sj917Gdc2M2O14BXVsJey1imb775YmNqYu0RCIq
         bOWZfpwhRbGEu3HROZ29SqC6DlntwqKyU6HfVVxxG3lX2BwbKyVuMo6IzScVKI1awGuu
         xiST1xzzpJIc7jczawVW8pCQOyhF8WlFmQNRGLGCVbi4tzuhhnsUzdwgmcta26unFa3v
         nyMv6CEYhk6vlszyACO0vr50ExFMzTHDvWKGOKF5e7VTgF86NBuU/guEg4GSIC7fbJeT
         pNeZvdXp26in338M+auqCp2WQVMRXJuzOICxVw0FiGUPK9gRvcru4S6fYezJ4qm2GpqL
         Z49A==
X-Gm-Message-State: AB4q+uE1RSLpjjDf4wsoLcB5/23T3q3JBfjKHESSCGuJUfDSpkaJMgwp
	8e77sv/WvoXMW8BlvxyA0dLdP1pxDJT3z2CAE4n11sHD874EcUiWacdqKCv7zXSusADdcp60ses
	hVvHqa5Sxnzj8U+jusCtPsAgBSaMmiBe9CfagTsWwXun8pM00L52OHI4N9RPlp7yMM2WB45l+yZ
	PTz0V/1s2ZkTRNqcuwEbrCFw==
X-Gm-Gg: AZFdTZdHHr7I1MP7hojcFRQ89z15DJWF4tbd/NEjbtQ05HlnTMtDGZZDqH99/UPx0Xq
	YCMWKGYE4YzJ4jT98guNhh5ZxzcXF83Ph2ZQq/Wg+XeX4xBOCtFRSExx8fVEksOUa/lUdrdxFHP
	poIhO4rKlZLfx4LX6nk1PJBDPVS5TY3L5A00i5vkdAmHWB9KZUGHsWH8tyl2q8i1dzcaJVn8xdV
	bWZrxmQh/5jIFc7qcYY8Du0z7WFGidRA6RnwyYSMGfkzAdrjv3u+xJknTHodMyW3A+u4nhywtDA
	IDNFhmHAMMqR0w4thmCdsAKRFYZ+seHOmWHVj0XXpmADZl0gbAkm8dl2lLiuiFGsmke9P0jOySv
	Z07TnpM7o2kvY+5jDxZYNuZn/UjnOET3wvsFe4Nfc5HL+44vZRzC6rm7wZ25qGneyu764Zprx4l
	tTlVx0pU5Ho5agOtg=
X-Received: by 2002:a05:701a:cc9b:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1c9b6885de6mr1452375c88.17.1797931792391;
        Tue, 22 Dec 2026 01:29:52 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1c9b6885de6mr1452351c88.17.1797931791826;
        Tue, 22 Dec 2026 01:29:51 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.50
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:51 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 37/56] libao: Fix the PulseAudio plugin build
Date: Tue, 22 Dec 2026 14:58:33 +0530
Message-ID: <20261222092853.1254691-37-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: qGoQi5I5NrYo4I4TFcd2gR8dETn4Eu0O
X-Proofpoint-GUID: qGoQi5I5NrYo4I4TFcd2gR8dETn4Eu0O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX2CJ5UhJYHCHg
 Uu0zdbJoO2J2QOCLLbajcTTnp1gLnXFpYG1LcIQRh0OzvmKLeu0gBr59x79rZsJcCRWMMOIu9qy
 LnB1h/tV1OlFMZv6Akb6rsPR5OkVFDl6JVPJyx2XbnI/4ZL+yeyknVSvnjf/jGSFV+Ax4E0Xatj
 dNnbI9SAUu5SNCuutNc0v2fEITM7GeMi9MaNNp9T+9sHDcUB3xYSa7++HC0YLQ8Ool0nrEcoFJT
 Rhxo3CwL9sZn/Ww6VvKkKZ1zM9+GXYr+FHkmf2XW0OodRjz49BrDLgEhh33KlptgOaVJcLszgTJ
 yVpOsc/RSS+jgFRvJ0HZqMILEiL3OsL+0r/yHzCMkUfeBOT5uiD0JAAD2bzkQDNyubdU+KxYSVm
 tUbkCHf26lv5KeLFb1IfDse/IqYslEiJX2J18ojv+/auVpi0R4skvgaEpHNXBfjpaS7F2Gs9nbC
 xL1Fzx4UyzR73trUnPQ==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a4311 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=L2IpWlmwAAAA:8
 a=EUspDBNiAAAA:8 a=NIfUrUhfAAAA:8 a=BGpL55bXpZHY1I8pzDUA:9
 a=PxkB5W3o20Ba91AHUih5:22 a=yxSZtuE-OvTTNxukw10G:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3KRPyGc1ib+I
 wqya6+7mOX6w6gMhvw/GNtkuh7AlL9MS58IztYR0ve0gPH7ETnagqjk8AQJgO59lyexlbetq/JH
 7yRinfn/8yf0+TB05ob/9CKCHJNaYUQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134833
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

configure finds the PulseAudio plugin's libpulse-simple with
PKG_CHECK_MODULES, but the recipe did not provide pkg-config, so the
check always failed ("checking for pkg-config... no") and the plugin
was silently left out even with the pulseaudio PACKAGECONFIG enabled.
Inherit pkgconfig.

With the plugin built, ao_pulse.c fails with clang because nanosleep()
is undeclared. Backport the upstream fix that includes <time.h>.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 067d6c9065ec013bc0eb45a19df5d0564d24d5f2)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...issing-include-warning-for-nanosleep.patch | 24 +++++++++++++++++++
 .../recipes-multimedia/libao/libao_1.2.0.bb   |  6 +++--
 2 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch

diff --git a/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch b/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch
new file mode 100644
index 0000000000..569110bf19
--- /dev/null
+++ b/meta-multimedia/recipes-multimedia/libao/libao/0001-pulse-fix-missing-include-warning-for-nanosleep.patch
@@ -0,0 +1,24 @@
+From 1f998f5d6d77674dad01b181811638578ad68242 Mon Sep 17 00:00:00 2001
+From: Tristan Matthews <tmatth@videolan.org>
+Date: Sun, 15 Jan 2017 12:15:07 -0500
+Subject: [PATCH] pulse: fix missing include warning for nanosleep
+
+Upstream-Status: Backport [https://gitlab.xiph.org/xiph/libao/-/commit/1f998f5d6d77674dad01b181811638578ad68242]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ src/plugins/pulse/ao_pulse.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/plugins/pulse/ao_pulse.c b/src/plugins/pulse/ao_pulse.c
+index 9835273..2d10d57 100644
+--- a/src/plugins/pulse/ao_pulse.c
++++ b/src/plugins/pulse/ao_pulse.c
+@@ -30,6 +30,7 @@
+ #include <assert.h>
+ #include <string.h>
+ #include <signal.h>
++#include <time.h>
+ #include <limits.h>
+ 
+ #include <pulse/pulseaudio.h>
+
diff --git a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
index 42c0934b2e..f6af83cda1 100644
--- a/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
+++ b/meta-multimedia/recipes-multimedia/libao/libao_1.2.0.bb
@@ -7,11 +7,13 @@ HOMEPAGE = "https://www.xiph.org/ao/"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
-SRC_URI = "http://downloads.xiph.org/releases/ao/${BP}.tar.gz"
+SRC_URI = "http://downloads.xiph.org/releases/ao/${BP}.tar.gz \
+           file://0001-pulse-fix-missing-include-warning-for-nanosleep.patch \
+           "
 SRC_URI[md5sum] = "9f5dd20d7e95fd0dd72df5353829f097"
 SRC_URI[sha256sum] = "03ad231ad1f9d64b52474392d63c31197b0bc7bd416e58b1c10a329a5ed89caf"
 
-inherit autotools
+inherit autotools pkgconfig
 
 PACKAGES += "${BPN}-ckport"
 PACKAGES_DYNAMIC += "^${BPN}-plugin-.*"
-- 
2.55.0

