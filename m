Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71293.1797931802278476583
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=TapTyBkC;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=DDub3I5N;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BoJ62187716
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fLn9UbBs4mH
	/l1OZRY9r1Kici4C4kVjotbrTx4N7RZk=; b=TapTyBkCzpE9bfNWhxrRiqJ6jkk
	Pyh13TWJWB8vPW5oCkg2oGv5Bkf0rN+Fbc71n99ISZ7SL6c6P9iux3/ouJy2qPkq
	My0KvplKhvD5JIPzyTqVX76B8ZcKuhrZsCTByA4rN49Vy91BhyJH6jWMlienA+8k
	KJcck4eYpFg/ZczfyDyMBU1uC7ddvXHFrOL4XdJko9uJRt1KdkFZw2shNYGCRObo
	9rh+yYXkqZwtAmKn8EOYIkIuTNLV84E6Ve2wjBwZy5V/Tycs56YpPfehLKaoDhSb
	NX5CQCVBEBUxgVCBN0kvdto/HbrfhOifdlfsQdiyu8JnmR8HVxpHDaw7BMg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4023c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:01 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f5190fso270185c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931800; x=1798536600; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fLn9UbBs4mH/l1OZRY9r1Kici4C4kVjotbrTx4N7RZk=;
        b=DDub3I5NPpJhvV2U5xU8hu1IhSgTICtsf6W4ttv8nhuL8gDmKNBseGQYbVOIshuSrj
         Jfy/fb0GFZF1imKdrFa9WBAU1616gVJRPShZd++dGeR0rZDJu6on7CZXohKadaCxVhCh
         vjjeZbecEkb+xYBE+FHKfPnGLU9Z4nLU0yXV0BYAI/ANv5cNApDtVzUFcy2zfvg/oGdY
         G1zovLP/P5v9VBLZIFrNJF609y4WS1Y1Uuig1ukiJmHO6x0mEHbR9Y9Bpo4saRGMCh5T
         sFrS5o/wq3z8JFpaUPQtI02HYc5sGxU/o/4CDNMBGDvMBSmr6+jZk/muJfKHFK5B0YwC
         sOBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931800; x=1798536600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fLn9UbBs4mH/l1OZRY9r1Kici4C4kVjotbrTx4N7RZk=;
        b=0MoKmyMuUNY4PeUzy+4mPap+K/fnJCOn847Io9Qfm+/+Ongpvx6osMZJPr5QiCuXBe
         WMnHcgGWwTq7CSK8Tlp/nO/51LGZ4JYFQdhLcKBxbRiEc8+ZOiPLfSUvH3yFJsJNxdhQ
         dPi78WHP5BCc6DLRGMW9/BI7VpH/VhKtK49KIv8jDZkkat7MFuN3p99emoimECrA8Bmz
         5xa5Ie7R+wfGVztSZYNckxIxZwjdjyYlGwE6SiZ5kQ58QNjMH7HivlCk2bFoDFCORoVW
         VS84el8+1cdjRFWaIV9YULHA57fjFr+kn+NdPhCoyw7JQhsM62yiS3/9q0apixgABcMT
         O+9g==
X-Gm-Message-State: AB4q+uE3CX059lZQ43yLbiYvMhHuueTpPgPqm1EyV2TmvI4DjJQLjUPF
	E3USTSSsxmjKo44SfJZ2DMV8I8/v64bnAyW7hnoE/ApLP0OPRo7XhbK5DdB6YweAkJQs2ioN5Kt
	GzP7N+Lu+psEMwfLu4gL5b48Atjkd1UYALOcJGYDWoIAgyKoryEq9zwSfsScL0HWKBaLmNVFife
	I7WAPkseLHzyOxzG+9bLslzg==
X-Gm-Gg: AZFdTZcOEvo6CBsBHd3vSeYEyJ/euco4SdIGT61ond5x93RwAlCUJhP0FxAK5RYZpfn
	N9ggYgFZS2/2xJyL3k5gXbN1LCST4J4heUxPkLSvXi1GPLfm2YaNf531+5gzhnc7lWYC1SXamRk
	CKpGXDscG7lS/vBtLoKDQYlOVfD43QHVZ9OYPvKv8nScu7TKtAlbCd4xpjfaRc7nbMpoYNosMwh
	ZQDn4GrPXBvGZsWEiKPkYdKXJeoIG8lTrmzsKsMyS0JLbofTDAHVi0m0H7wRSAYRHC+9vumOTH9
	YqdKqf/VmapnPnZR+CrjFbqYHwUckr90pPcPY68n/irvIywM/SmQTeSy8UkmZVKwAY8rUAIHeig
	Rw2P45KHTeFtRrdB93Jpyr9uQ1T0AHFqy48DMozxpdJIW9Frn38gJ1/QR+yePBIoY66vNjh/L+Y
	HrqnElg6WNS4ekCME=
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr1331509c88.21.1797931800056;
        Tue, 22 Dec 2026 01:30:00 -0800 (PST)
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr1331490c88.21.1797931799422;
        Tue, 22 Dec 2026 01:29:59 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:59 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 42/56] libopus: fix build on ARMv8 AArch32 with GCC
Date: Tue, 22 Dec 2026 14:58:38 +0530
Message-ID: <20261222092853.1254691-42-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: M20W_HUrkRauWU8tpySLwPWTLOTOM5sU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX45FC4PAJgMXO
 A3fTFJHHNh1FUdlMZcVk0/29bLOnMN++MJN7fPlJX0u6aCTZxBUWxnfBLsADT9TIbhWn9XyqOeV
 lPuF7q9W0gmCSV0/OII8iMjwPIJPMgiO5UKiBXwEw+STVUcTk4df8aqCF6OuUnDZIDRpJHDP1He
 kzBtHbPBu6jIqh5FZXyT/SLom2vWmhWWBt8VW7KBPhXZY0bFPgC+KcSH7T/ZU71fHIN/gNY/MIu
 PSaDEvwrdGyILiCc6m3fJIcZmp4lH2alq3zNt7vvuEReY/dvkbsMHvdFCrx0tSUGl1cJu391dGJ
 j/jk0sGISTYMoby3xXZdmElDvvz2TGssTZIq+uQdqU28TxznRAlruJsEiwVY/dhMA0lXABn0uZ/
 UAclLZyniO2aHjuEiYVRSiM1cn+sMkROIwLDmn+3yRYONQYroVpy00h06PP6q0EGgt1B89/gIxX
 mLfwxuF6lzmhNC+Uoxw==
X-Proofpoint-ORIG-GUID: M20W_HUrkRauWU8tpySLwPWTLOTOM5sU
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a4319 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=L2IpWlmwAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ifUNwL5NAAAA:8 a=N48p1IVngA43RUK5WWoA:9
 a=Fk4IpSoW4aLDllm1B1p-:22 a=yxSZtuE-OvTTNxukw10G:22 a=qS9Kuk6iI_iifmvc2s9q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXxJVac15CsLXL
 RKS8vqy6hhRwbk67rxbOqcc8FrNkM6t1Qn9ypaF0TCVfuYnQFr7stDZKB9AKR7khFuxclCPozLp
 Mxv4XkxXr0l2spO4qDTmsWMzERQ1ck4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134838
Content-Type: text/plain; charset="utf-8"

From: Alex Kiernan <alex.kiernan@gmail.com>

opus 1.6.1 uses vcvtaq_s32_f32 on any ARMv8 target, as ACLE allows, but
GCC's AArch32 arm_neon.h lacks the float32 vcvta intrinsics, so an
ARMv8-A AArch32 tune fails to build with GCC. Take the fix submitted
upstream.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 024fa86f2b84fc196f23c5bc28bfaf4b678e5f68)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...1-Use-vcvtaq_s32_f32-with-clang-only.patch | 32 +++++++++++++++++++
 .../libopus/libopus_1.6.1.bb                  |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch

diff --git a/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch b/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch
new file mode 100644
index 0000000000..526c8a0004
--- /dev/null
+++ b/meta-oe/recipes-multimedia/libopus/libopus/0001-Use-vcvtaq_s32_f32-with-clang-only.patch
@@ -0,0 +1,32 @@
+From 395ca7f1475f9516dbe1732b32ef0dd3054eb922 Mon Sep 17 00:00:00 2001
+From: Michele Comignano <mcdev@playlinux.net>
+Date: Tue, 16 Jun 2026 00:37:05 +0200
+Subject: [PATCH] Use vcvtaq_s32_f32 with clang only
+
+While intrinsics vcvtaq_s32_f32 is present according to ARM docs,
+gcc doesn't make it available.
+The fix, ensure its only used when compiling with clang which is
+known to propertly make it available.
+
+Upstream-Status: Submitted [https://gitlab.xiph.org/xiph/opus/-/merge_requests/193]
+Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
+---
+ celt/arm/mathops_arm.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/celt/arm/mathops_arm.h b/celt/arm/mathops_arm.h
+index b1f91699..3be61b23 100644
+--- a/celt/arm/mathops_arm.h
++++ b/celt/arm/mathops_arm.h
+@@ -37,7 +37,7 @@
+ 
+ static inline int32x4_t vroundf(float32x4_t x)
+ {
+-#  if defined(__aarch64__) || (defined(__ARM_ARCH) && __ARM_ARCH >= 8)
++#  if defined(__aarch64__) || (defined(__ARM_ARCH) && __ARM_ARCH >= 8 && defined(__clang__))
+     return vcvtaq_s32_f32(x);
+ #  else
+     uint32x4_t sign = vandq_u32(vreinterpretq_u32_f32(x), vdupq_n_u32(0x80000000));
+-- 
+GitLab
+
diff --git a/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb b/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
index 14c1cbe0cd..13469e15ee 100644
--- a/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
+++ b/meta-oe/recipes-multimedia/libopus/libopus_1.6.1.bb
@@ -8,7 +8,9 @@ SECTION = "libs/multimedia"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=4b365c2155d66e550e1447075d6744a5"
 
-SRC_URI = "http://downloads.xiph.org/releases/opus/opus-${PV}.tar.gz"
+SRC_URI = "http://downloads.xiph.org/releases/opus/opus-${PV}.tar.gz \
+           file://0001-Use-vcvtaq_s32_f32-with-clang-only.patch \
+           "
 SRC_URI[sha256sum] = "6ffcb593207be92584df15b32466ed64bbec99109f007c82205f0194572411a1"
 
 S = "${UNPACKDIR}/opus-${PV}"
-- 
2.55.0

