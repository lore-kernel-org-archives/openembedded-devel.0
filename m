Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5869.1796107483927895461
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=K2cRwaOF;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=UjJuFEai;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L5wM1239074
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qvUL+aM89ME
	0/KQtBQRcbkpgFcK+bRBm/UoEDGLKXzU=; b=K2cRwaOFZNduaAOsm0atEsvcipx
	ecFrqsZrNiHw5ecgMCJ+ozcwA6avoO1E6UxM6KKOoKMWHOXNjDBAwbmWRamm/CAt
	17v0PDiQWUBpt3ld345VtR1/TScIMPpmvJ9UH6IzwULU+/wXmAOHVQmIKqV7MOKv
	COekxTl+OBryq9Y/u5SaL/rbu37F9WhXiQ+oPnxQVrUNa37r0XgCLzXCQcmbLAlm
	YiFMHuR5haypsQkvCXjXF8Jok5O7hvyk9+vWmqf6PcZLrZDqAc+sq/ARafqsAkDU
	W1FxQScZ2eKRZXNT6TkJjTcCp5dxWVpFQWyhQQJj+G146V3anqk6C4eNOxA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60ukh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:43 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so12605045eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107483; x=1796712283; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qvUL+aM89ME0/KQtBQRcbkpgFcK+bRBm/UoEDGLKXzU=;
        b=UjJuFEai47/+O/Lsz7ma3bL3W4zNzUXZ0frsEeyGd700rkqePXDevQIONkOkylsCFf
         +ksMGgGesz6PJ3983l7uP57XgJQXlv5v7h4wBX2YJLlVJySlG3+WB8jhEhUVW9u03P9n
         hzz2CEg6vqUYkgwvm+8vJf+xCysVkLXPtXTkxvKErK1bYKnRwvqrgtWz/j/Vxzjbceb8
         Z8Ith9Dp9zQiLDSADFht/Od8ESQGaaeEGzc1RwB32mYo5WR/DvEnTm9EmrlBI/awG5p3
         qcIiE8edlEOI94pMwxEmBXwqqZdIrKQhym0x6pz1B/cfSxspx6yE3q0zmSsFSkREGmNf
         xzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107483; x=1796712283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qvUL+aM89ME0/KQtBQRcbkpgFcK+bRBm/UoEDGLKXzU=;
        b=ogV9NYKMuaENAfU3i++B7AYTtd0WQB698RXVS+bEGVX6//U/pyIwXy3pX4ddh7rush
         ZJAySLNdnmeayQLboWnYHBU0xrdO809m3RyFl/pYDDDPUWop+eCdmYduHVElKT52K4Wl
         mS3tzD0pqrdeaIG+p8V2bFe7CXt8VPrEa8gZCXHMxC+rsF8hFW7gOR0BqpbTbKrOO8h9
         Puabcs0S9IYtvFJBeAUY6UKPpXVKeNaPYjjvss2SO1rKM3/udJcyskce/ISvhL9nQnbd
         eW72WToUhhrqYK+SP/FkiXttZwKlohufvzPiV17ZePW4JHs79FOUTeGPHJThoY2QmTYJ
         Fa6g==
X-Gm-Message-State: APuU4Z+UssaOuGTLaDKF3pzEn0nrc6tFEeP+Ea/iXl8h5uNxZI5gLees
	SosPCL1kaxPmMD4SAzx/BeB3ES+Nm6nBmFq2WgM5g/Bm5JT1O6F6Zk2K2V6KhV87x4gpi0VOU7t
	btGtf3DSSTcEdqASZwDokVFBmrXcYDCvSYIBQoRrzkgp9U/ecu7scQxXJDP7o6pnW+A9otYndP4
	ZkEr8nK6RTOHuRgri48PlS5A==
X-Gm-Gg: AZFdTZfYuyPomnWvx6mVeoXVB93oHKJpHtXWqwEecOE+sDY0xXSlbW6EHrNHr3jY4oD
	Q4aeRdlp16AaV+FvE8Hk2GCKnUWQNKd/WYI//GC9Fbq5P2HMnkFKEyu6OxBFuK23r8oWQ/9YYtj
	5eahuw4xc2gCeOaZct4kJGaQ32H/0rIS14EJP6lzqKLWb3zuC1G7l7m44Nm4MlUBNPc4IJoECMZ
	9lg0QyxyOYV8ZO0Yu5IdkBKyw1/+SU4zFxwdrn6zqbrPJI31ShTE2v1zkkOVe7vy+JKykDCzjMm
	REcClgHvkPVs1yhQ70QtNoMYz6xlDf30PiIL4ZRV4YLRwn89TvA1XY0bxDoAC4oowqFyMDOd4P2
	W0doNDH0ELvLpUR7xB/t883ieIbE9m8ODWOXMMW7PSrovRQNB1isPmenO8q6/M4+X/Jm/7fgY+B
	7UpbMM
X-Received: by 2002:a05:7301:152f:b0:376:203e:7d7b with SMTP id 5a478bee46e88-3856c6b35b5mr38869772eec.2.1796107482704;
        Mon, 30 Nov 2026 22:44:42 -0800 (PST)
X-Received: by 2002:a05:7301:152f:b0:376:203e:7d7b with SMTP id 5a478bee46e88-3856c6b35b5mr38869753eec.2.1796107482159;
        Mon, 30 Nov 2026 22:44:42 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.41
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:41 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 19/45] fbida: opengl is not required in DISTRO_FEATURES
Date: Tue,  1 Dec 2026 12:13:35 +0530
Message-ID: <20261201064402.3934788-19-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX3L/QSQzJclgj
 iRLEZfdt57HE+sCfHGYRtHnyHvIrjp7FxaIyXg0HtQ2DH1Tf4ZxYorW1kY67N7rZ1xCacPmpqCd
 SG7p9NQLZGOYIZt+ljzvfHLJBy1AfVw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwIaSEAtJQhfl
 welKfO+y7x2jvWkdaW2GUV7JpLffo1ZMcNl7e7tSGyojEhYnEr/GMpuTBZurp3oeV4qHiCw1cXv
 r28LNFS6GzGVZu4Y3vzdyt9+8ZxTfTCrIxnotDFjWZlGYIFPvt7f32MEv/jX0m01VzOXWDuJ7tz
 qoa/OsLoSk36wszVObS3Ktfz/m9zVHwbyrABhzrUBqlrhyDALOvtd4Wuayvfzr4L80bwrWlJUQ3
 dyuhRX9zHatB4xhFzDi0+LV/SJ0WXkH0Xg+rwAZNxh/Wg7dwPguGuQliWfpQYOCfxAkvW0+Rdyj
 Gceu9CVd6LfFa/A1ujC/u0bKbUZKOKRXtGCyw1YUpodX2a2ntjNx7iel7gdvQuYuy/0uz1WY+qM
 fWO1Q4gwilS69uSKb5lGkjZXSi8vRKhZ70O6h2tXG4mzZ+S5vWPjpdJ4PFGtqNnTOd13AppD13X
 X/L9bIwmcMZaO9wO63A==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6cdb cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=vNoADM80AAAA:8
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=7HnLChBbmdKbbo5knS0A:9
 a=scEy_gLbYbu1JhEsrz4S:22 a=hsIqKTg09djGFXzEOQvq:22
X-Proofpoint-ORIG-GUID: C9OCaD3yTJkdi3SUv5JpluvD4o1ln62Z
X-Proofpoint-GUID: C9OCaD3yTJkdi3SUv5JpluvD4o1ln62Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133713
Content-Type: text/plain; charset="utf-8"

From: Wolfgang Meyer <Wolfgang.Meyer@gossenmetrawatt.com>

Dependency on libepoxy / egl has been dropped in upstream for 2.15.

Signed-off-by: Wolfgang Meyer <Wolfgang.Meyer@gossenmetrawatt.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9f8da17e903e788226e0da7ba096b33911cae568)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/fbida/fbida_2.15.bb | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/meta-oe/recipes-graphics/fbida/fbida_2.15.bb b/meta-oe/recipes-graphics/fbida/fbida_2.15.bb
index 99beccb274..cde4fa5d7d 100644
--- a/meta-oe/recipes-graphics/fbida/fbida_2.15.bb
+++ b/meta-oe/recipes-graphics/fbida/fbida_2.15.bb
@@ -16,10 +16,7 @@ SRC_URI = "git://github.com/kraxel/fbida;protocol=https;branch=master;tag=${GITT
 "
 SRCREV = "a0d75fbab3ea01bf5b36f813f0ec0d1bfa2db745"
 
-inherit meson pkgconfig features_check
-
-# Depends on libepoxy
-REQUIRED_DISTRO_FEATURES = "${@bb.utils.contains('PACKAGECONFIG', 'pdf', 'opengl', '', d)}"
+inherit meson pkgconfig
 
 PACKAGECONFIG ??= "gif png pdf"
 PACKAGECONFIG[gif] = "-Dgif=enabled,-Dgif=disabled,giflib"
@@ -27,8 +24,6 @@ PACKAGECONFIG[png] = "-Dpng=enabled,-Dpng=disabled,libpng"
 PACKAGECONFIG[tiff] = "-Dtiff=enabled,-Dtiff=disabled,tiff"
 PACKAGECONFIG[motif] = "-Dmotif=enabled,-Dmotif=disabled,libx11 libxext libxpm libxt openmotif"
 PACKAGECONFIG[webp] = "-Dwebp=enabled,-Dwebp=disabled,libwebp"
-PACKAGECONFIG[pdf] = "-Dpdf=enabled,-Dpdf=disabled,poppler libepoxy"
-
-CFLAGS += "${@bb.utils.contains('DISTRO_FEATURES', 'x11', '', '-DEGL_NO_X11=1', d)}"
+PACKAGECONFIG[pdf] = "-Dpdf=enabled,-Dpdf=disabled,poppler"
 
 RDEPENDS:${PN} = "ttf-dejavu-sans-mono"
-- 
2.55.0

