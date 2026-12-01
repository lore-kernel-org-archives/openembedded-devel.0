Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5886.1796107516834407808
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=kdQEWKog;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=HGV3i+gC;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L5wW1239073
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=nVqFkU5s4wR
	fGWvuw7hyypMvBYEw5wJ0gl5lwrq0Ii4=; b=kdQEWKog5LGZiLT25InEiDHlgmQ
	hyvK0WHpWdCoQLr7ucd3g6cqiqlFBT+U/ljgR2YoAHARSwVYVniHgF5UxsY18gu3
	Xw2XvS8LD8UyB/qEM6Y8b6GF8EXORmchkZs5iop3RqeSnaUmaKyb9CPNk4UTlK7r
	ctuItZFPwEwLXYp4h1wHF+iVpAU6pZPJKPBEmSZH9AgIlGHRftYvCJ5LkcZv3Tt7
	awI2VRZ3PIlmhLrweeGJ5cK8mHDoDa3lfdKnFN+IE1BR84b4eNOqCWZfJDZix1Lm
	KW4f7R7+uGn/8XcR9yEd33HzRtpa1zcip4ToS23W/V4cx3caFudXQwaN34g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60unw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13287839eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107516; x=1796712316; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nVqFkU5s4wRfGWvuw7hyypMvBYEw5wJ0gl5lwrq0Ii4=;
        b=HGV3i+gCCqETR/u3VwDdjup0LHLdP4B5e8pSs8Hi0MxAXri2nRWUkxVP7D5luNfJgi
         hfl00Bt+7qbY2JAfZzFCOHNpQkGuGh0kPKCcaTDoiFRkU689CosB8QwsJd5sVAqrTrC+
         AFqxil1S5Kc/oiLS0hXjwBhbDscwT8OHVu8J36hQfWUYEPcahUKfC8crj1pXq/niKTuv
         +YhXxD5oylP8WCm7hN06KwTNDP8H9Act6Zom6bW5ElYHgvsMR4rU4a6fapzbIXoAMM1H
         DxO6k3t218j1ZjqYdyttMTM8Ue1mkJz6lc8trkpZ5F/0UrrkTn42Iwp7UPSoZ77kdmgE
         p/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107516; x=1796712316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nVqFkU5s4wRfGWvuw7hyypMvBYEw5wJ0gl5lwrq0Ii4=;
        b=ByURDnlvsTwtxhjpJptkQyf8zexfi+ttipUMZdeGtV3P6WZ43gilTHMzGZpkyR04bA
         EwusUyDARF0Ns0oMYEemt1xa9F3DUMX0h8+5dU7WPaGOGS3QauN3uZwQSgrAC5DpWuaD
         PP5WmrtCx9yrqtMItsNMuaNbL3OQDfrO3NimZu/9K3CcvuurX6pdWF14P5fUq/2sov64
         LktNIqRUDGY+E+gomVyAgHirreufYlQhna3wZDx24WXD1yAqX1F8aDh5ijTx0pq/l0ao
         fjqrQ7iaNeG18i3RZbeVj48pBamJFO3AS3GphiMhoSn4YQwrWiPsaLUdAY5+096I8LzN
         BdQg==
X-Gm-Message-State: APuU4Z+WlGGT0/NJcLpvckjuXRzAHwltVu0ZBXb28sgd9z6rLXSEfh7L
	IcU4XkPdpHy9pvoK06ml7XyTtKoEGWaEhNBvdvc7gQcTvnqHjmtli8HBp+2W0wbLYQADDoPiPAd
	m7vYMKhyLwd44an8mAkZ9g75k+940yD3K4UP+to5wyJlkoc8ngHHWevo1D3TO1g3D+PEM3HRAyX
	MBaw1vDe7wgwEK2XrpEezifA==
X-Gm-Gg: AZFdTZd/5OCdKqsPHhQtS2F5lz9Ef+lc8jTgcERCMqFFA7iRNF2c7E0nAtjor0ymVHC
	i1m8uspkiG+gYN87WLMaPOWKEcbmGYT0wl1ltQh2/fIPE8fiznChcpkregJ7QOp+NR7hZFWQzHb
	aVG6fLIMf884Xkxseki3Gp6EaNdPWM2y1inMkuSFP+DrtK/bwJMhhrSRTaIz6ozxX8VrXMvWUkQ
	OOZ3HCZ5Nr5o0oOFZg/a7c3VEgeMF4X0+MEmIQS/WcnoNv8MtfU7thp3G8iUdtZ87Jc5C7oTEsU
	Zy3+ewW1Gr8vU9ogjob43Zx6c7qKNRAcSRCKDv5m+oYP3NFckGtQWrpQIGj45EjHNuHgXmstCJV
	XacTeLS71BcHa+6zn2p8k0H1mmoptacL2msnkgyJVw6eNG7DbBL8GifqpmfpaKEC3R4RGNZIKnI
	15NMje
X-Received: by 2002:a05:7300:50c4:b0:386:121c:c275 with SMTP id 5a478bee46e88-386121cc3c8mr34562592eec.10.1796107515365;
        Mon, 30 Nov 2026 22:45:15 -0800 (PST)
X-Received: by 2002:a05:7300:50c4:b0:386:121c:c275 with SMTP id 5a478bee46e88-386121cc3c8mr34562568eec.10.1796107514892;
        Mon, 30 Nov 2026 22:45:14 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.13
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:14 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-gnome][PATCH 39/45] libuser: Fetch from codeberg.org/libuser/libuser
Date: Tue,  1 Dec 2026 12:13:55 +0530
Message-ID: <20261201064402.3934788-39-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+QMRnI35Z5Ni
 t7vWbmNUbGP3QKGzX5NliyNzEx6a/HKpKYDOwugL61DiEPFWN6LK1UT2jOd7yw2QsbsJxCrSXj7
 TZ7kmIlSfd6ra46DkGl+VPC+H29XjfI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX8zxyrC31cR2f
 B2HOw/tbAwSHIGRebZvFrnQNipTnPm/FaBROImxZJZjeaz445v2bKXpe7ViVbVUJC4jl542ssZU
 Dkaj4DWwH0B8ddcQKb4ziH0SGsIiZzcSEl6XhYdrNEutTJmu8GCIyeJh9YORCEQgvpGY32LB6tE
 xueuuD8c/K1IMth9/TR5Rcqcm0w6jiYva4ghSmWOZvsQK9NmYieo3Mx1pWuAc0LWich1MNMOapX
 Z8/3HGZsXl2YD9kxA8d3YYdWOo+SYFniTQ/iyUY2XHU8MtRCa0Z7vodxCR8BkJfjWv+CRAmYThQ
 clpibJMhWaKxDHbbTNuN7sTA8brYfA40LDwtjtt2j/gcI80Ro+z6RYf5JjpuiXOmBiMUPXyIEhq
 9r+iq8lUrs3WQR6K0Psy/8CtE/VPK7VAg/zbQfOeRSyHzjlRH095zwnKJrFvBvp9Y43Dfp8DByP
 GuHV+fy1c1xEzxNKS+g==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e6cfc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17 a=SXzkmgPmAAAA:8
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=lViJMyulAAAA:8
 a=XEQRnViFAAAA:8 a=EUspDBNiAAAA:8 a=Ws3W2d_Xak6M0Qx9fQ8A:9
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=EWLf6cg6Bh5aS0AxDgDu:22 a=gb9IC-u5QvZuJU0a8fSk:22
 a=1XHicvQM08eBGpD5cucn:22
X-Proofpoint-ORIG-GUID: a23ykT2K5F3Pnfekfc94H5k74YDsuCBs
X-Proofpoint-GUID: a23ykT2K5F3Pnfekfc94H5k74YDsuCBs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133733
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

releases.pagure.org is gone and upstream moved to Codeberg. The old
tarball was a plain git archive; the libuser-0.64 tag has the same tree
apart from .gitignore. Fetch it with git and check upstream versions
from the git tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit bad3a61515d1db2a381ba8ff493e7cd9eb1aca9e)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-gnome/recipes-support/libuser/libuser_0.64.bb | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/meta-gnome/recipes-support/libuser/libuser_0.64.bb b/meta-gnome/recipes-support/libuser/libuser_0.64.bb
index 27cbb43486..fbece79f12 100644
--- a/meta-gnome/recipes-support/libuser/libuser_0.64.bb
+++ b/meta-gnome/recipes-support/libuser/libuser_0.64.bb
@@ -1,8 +1,8 @@
 SUMMARY = "user and group account administration library"
 DESCRIPTION = "The libuser library implements a standardized interface for manipulating and administering user \
 and group accounts"
-HOMEPAGE = "https://pagure.io/libuser"
-BUGTRACKER = "https://pagure.io/libuser/issues"
+HOMEPAGE = "https://codeberg.org/libuser/libuser"
+BUGTRACKER = "https://codeberg.org/libuser/libuser/issues"
 
 LICENSE = "LGPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=5f30f0716dfdd0d91eb439ebec522ec2 \
@@ -11,14 +11,16 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=5f30f0716dfdd0d91eb439ebec522ec2 \
 
 SECTION = "base"
 
-SRC_URI = "https://releases.pagure.org/libuser/libuser-${PV}.tar.gz \
+SRC_URI = "git://codeberg.org/libuser/libuser.git;protocol=https;branch=master;tag=${BP} \
            file://0001-docs-Disable-building.patch \
            file://0002-remove-unused-execinfo.h.patch \
            file://gtkdoc.patch \
            file://0001-configure.ac-update-version-to-0.64.patch \
            "
 
-SRC_URI[sha256sum] = "ea6094c72cb9e60a42fb53509dc98d124a340f1c9222783b503208adc16a0a8f"
+SRCREV = "ce81277cb5cd5235e22be453aa496e3f4190724c"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^libuser-(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "bison-native popt libpam glib-2.0 python3"
 
-- 
2.55.0

