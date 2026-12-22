Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71307.1797931822785302628
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=mDn82efn;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=iN530w/2;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BB5c3962748
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UesmyLHuGrW
	qFbT4cF1A/Q9+T/6RaIfQ7Wg0j10Qexo=; b=mDn82efnOJu/ZvA7X7bmtCMvL0+
	zJpkqkPxKU98zibNHDaq2Jyy9bgCvEpqglkHaWvbvGWr1dALRJlnvWzAKk/MMA3l
	KTZ24ZMoxN5QaDgkmIdOvtpYYKYYro+8VFNCJ4yyMGDGMa97qmCNLZx2UtpZKxvn
	CCPSZ+9uv+TKKu7sJfTOdgtrWPB4AGkDlKOAAr2Q1QZWKfb5/TSMe2ERIiQkimCv
	1BQ9AfXBBJAQxZYZoXSUjp4IbfjdBAUGCOccVEoEnt3UfNeikVflDM448AqVa7CB
	QPT763L6/gN2dO0SuAVkHQnus4JWjd8hEf9Kg7A/F95djo9db8HH5+Sdjtg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so1641039c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931821; x=1798536621; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UesmyLHuGrWqFbT4cF1A/Q9+T/6RaIfQ7Wg0j10Qexo=;
        b=iN530w/2OnIq3mJAQmbONNMlqDSLsDS4tV2Rktz4RbMz2N7kUPAodxod3LKL0YjRqK
         l1SyA1WHSbSHFXmmpVxHqJiMXiv0jzeKWwUK7PDjL+TUCbFY83CIellDZNjwLJr8DEQn
         OFzh6yRpxqxyRgRZKBHqYguQAZ8Sai1E9L7jgAx217ASd3Ror08Ube3dVoqbLGOx+qcX
         +1L7dssA5eIFk6mV3ud7oAng/r4rjHumYZOdTnruh9sjtAmqPCXxJfyUWFQKGIzInDXa
         KTPeclqKYsFRjfQ9Hbdc1Ov5DFHueP/H6zoHgxI4dTguOa8FEKa9M4+oK1F45RZT3Ob7
         jfGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931821; x=1798536621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UesmyLHuGrWqFbT4cF1A/Q9+T/6RaIfQ7Wg0j10Qexo=;
        b=ag8Zbi0Sl7p26PhiSpylJ8fM++hXR+6rIlEUYCFnSuiBjIkIvrxi2VFp0G22TWJ1w+
         UW/857vFD9MzA0TNv0BHe4BEDZlOCUOuB7T9oOzGWQF0pBIvkQK8+gpAISKTgv+81Z7g
         5vUljtMoycf1TnT0EyM/Nv2JNLca745/FR/K4N6xYNDr0tErEVOWmjFo2I9BvuqMwpRY
         DXLFBGPHc0EXPtoOheuk4tgrMb1maI0N0D1df4GlWyC55Ka9+OOFij5sCuUfx2Kz3X+V
         0FlFqBNiTrJbWgcsKUweU1t+03EMJs5bM9oqMqtGTsEGvtg8W+BEe1LyJUW7AGM5bjnz
         +mVw==
X-Gm-Message-State: AB4q+uGaRLM+f2ZvEXrKzEfln6ftLpb99bohXMRoFcrUgMFh+LQApjd/
	wE0dFqEEkOU7ZRK0bNRxYD8T2GsvEjbEBuFHzEaoKmB1PCylQD167YndT+wSlVj54Gk/UCY7hBJ
	Y03vlFAAYJL1kAoVp7CHha6BCHpGTfFJtqNS1kVoyLxo8CWCnkoYuo3aTr8q35AjOYdPe9KZkh6
	i1vr9d4nhYC5UIh7eKnIFcqA==
X-Gm-Gg: AZFdTZdjGicmw9VQMPCx7Yrz58WgM5zJ3V0VarWWn2WNDsiPeRsS0KOekWKRGoSfoKn
	sln+zrvnXPWeJ67Ron1fHjzMch8h2kvEHhaj+sLMtUja9vtLlploXytMWKWFhv71qq49x1T/faD
	YJB9CASDFsWkepvrfvk3WliuFA1JFmuunvq4VJPK1Sf60L6/09kF+FfX3oi/SOIbcIl8KgOnZWM
	PKdufs4qqohXVAhPeO4XOyV1yoanVAr84Vs+NHyk/UYsf/3AHKpqmZe/p3gz6WW/ISS5rYzJcrm
	IGyIY5DnI/zJ6ALCaB0BM39GiJLx8V5MDO5WUkjyi8kedlHwyeqyaMINHcgD6Y6D/IwtIrm9T+j
	A/Hfrn7VQfDdiX+q/6KQ/H71amwCIkCCykwoCvUTaxw/44x9IDeUX3L1tTPwWcoIe9fWfRYJunN
	BgVareyf5dkLEMeIo=
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr1336511c88.2.1797931821291;
        Tue, 22 Dec 2026 01:30:21 -0800 (PST)
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr1336490c88.2.1797931820711;
        Tue, 22 Dec 2026 01:30:20 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:20 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 56/56] gpsd: fix time_t size on 32 bit kernel
Date: Tue, 22 Dec 2026 14:58:52 +0530
Message-ID: <20261222092853.1254691-56-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXye/NL28YGsdG
 IpH4ulhhXmheHroh+9unkOKdfTPDuyZzn3NjsRcz8m2Sk1RYk0cpzf4ytsf8+DI0FF3I+hjHYL+
 XdBtiJXGx+oMwORu5s6BtLyyu2aWZ2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX1MSoXvz1/RbV
 ClVzPalLYgPoc7nABh8IsRjjlgwYhqh+ENhiD6IEOGkp0bDTVkGKZkzsPRXzFRtaGkix9wFFgEf
 F85xhpVB0OzRZAId2aEBXtFVHpTvBiFlPyvatCCoa/QeZEDEsewInCBRrXo2YN8e0X+6FbH23Ny
 fm+z77reuVSlyfdukI0pD7Jrbejez9uqX8Ulua0XVVg14T1monoCHA1jp4cAzgZK+BGW1UuT2v3
 JGxfsaYqix3pMLB6p07vwHBdXqfjlUYVx7QzbfEJ5Abva5oQC57N9/DDthHi0YNZ59qMe4XBZBl
 zMXL1LblHhE0DnnZIBKFWotisdZrKMvAFuAtmtmGeH43jIFvKauk3OUyrvziMYI+LKrDuZmmN8L
 OLs8cj9lS+SL0Je0tFvKxVfBpbnVXcmksMgWFBrUND/KZRgQRPOcih+1jQ4OkIFplR3coEaKa9F
 ICmNS3v1stYalsRxD9Q==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a432e cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=p0WdMEafAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=92nO639oAAAA:8 a=cdjls_O-I4mVjWdaA1MA:9
 a=vr4QvYf-bLy2KjpDp97w:22 a=pN20C1INMN7QP9mcRVHm:22
X-Proofpoint-GUID: LWteBPFuRyMXQhGMp1SERwM2unn4_gXZ
X-Proofpoint-ORIG-GUID: LWteBPFuRyMXQhGMp1SERwM2unn4_gXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134852
Content-Type: text/plain; charset="utf-8"

From: Krzysztof Kaszubski <sympthicode@gmail.com>

Partially revert upstream 42309b8f, that includes:

"include/gpsd.h: revert shmTime Sec fields back to time_t"),
which restores the 96-byte struct shmTime layout on 32-bit architectures
built with -D_TIME_BITS=64 and fixes SHM compatibility with chrony.

Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...e-ntpshm.h-Partially-revert-42309b8f.patch | 53 +++++++++++++++++++
 .../recipes-navigation/gpsd/gpsd_3.27.5.bb    |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch

diff --git a/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
new file mode 100644
index 0000000000..9f707e7869
--- /dev/null
+++ b/meta-oe/recipes-navigation/gpsd/gpsd/0001-include-ntpshm.h-Partially-revert-42309b8f.patch
@@ -0,0 +1,53 @@
+From 8f7a59f768a87d45f546643ec7ea0546be4e0dbf Mon Sep 17 00:00:00 2001
+From: "Gary E. Miller" <gem@rellim.com>
+Date: Tue, 30 Jun 2026 20:32:13 -0700
+Subject: [PATCH] inclide/ntpshm.h: Partially revert 42309b8f.
+
+Armian uses 64 bit time_t on 32 bit kernel, but does not
+set _TIME_BITS.
+
+Upstream-Status: Backport [https://gitlab.com/gpsd/gpsd/-/commit/8f7a59f768a87d45f546643ec7ea0546be4e0dbf]
+Signed-off-by: Krzysztof Kaszubski <sympthicode@gmail.com>
+
+---
+ include/ntpshm.h | 18 +++---------------
+ 1 file changed, 3 insertions(+), 15 deletions(-)
+
+diff --git a/include/ntpshm.h b/include/ntpshm.h
+index c8d5128ad..1c118525d 100644
+--- a/include/ntpshm.h
++++ b/include/ntpshm.h
+@@ -1,5 +1,5 @@
+ /*
+- * This file is Copyright 2015 by the GPSD project
++ * This file is Copyright by the GPSD project
+  * SPDX-License-Identifier: BSD-2-clause
+  */
+ 
+@@ -39,23 +39,11 @@ struct shmTime
+                  *       clear valid
+                  */
+     volatile int count;
+-#if defined(_TIME_BITS) && 64 == _TIME_BITS
+-    /* libc default time_t is 32-bits, but we are using 64-bits.
+-     * glibc 2.34 and later.
+-     * Lower 31 bits, no sign bit, are here. */
+-    unsigned clockTimeStampSec;
+-#else
++    // time_t may be 32 or 64-bit, depending
+     time_t clockTimeStampSec;
+-#endif
+     int clockTimeStampUSec;
+-#if defined(_TIME_BITS) && 64 == _TIME_BITS
+-    /* libc default time_t is 32-bits, but we are using 64-bits.
+-     * glibc 2.34 and later.
+-     * Lower 31 bits, no sign bit, are here. */
+-    unsigned receiveTimeStampSec;
+-#else
++    // time_t may be 32 or 64-bit, depending
+     time_t receiveTimeStampSec;
+-#endif
+     int receiveTimeStampUSec;
+     int leap;                   // not leapsecond offset, a notification code
+     int precision;              // log(2) of source jitter
+
diff --git a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb b/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
index ed16ee4fc1..b63a6c43c7 100644
--- a/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
+++ b/meta-oe/recipes-navigation/gpsd/gpsd_3.27.5.bb
@@ -13,6 +13,7 @@ SRC_URI = "${SAVANNAH_GNU_MIRROR}/${BPN}/${BP}.tar.gz \
            file://CVE-2026-58459-3.patch \
            file://CVE-2026-60122.patch \
            file://gpsd.init \
+           file://0001-include-ntpshm.h-Partially-revert-42309b8f.patch \ 
            "
 SRC_URI[sha256sum] = "409873f5048462ef1ac413a51ab35caa8b50b31be62b3347bee1cc2994e7c649"
 
-- 
2.55.0

