Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71908.1797931749080550491
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=mI9/4oKW;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=YNqGr3CT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BoF52187708
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6gERzoLTpaN
	hy8qEo3mFSZa8oAgrWGoKKH6btR5V6ZE=; b=mI9/4oKW3cRRo1CMUX6+Jkz78FG
	y09e28cj4en+cgfYVSKt38ic2wK91wTh3ghEJ276u7cdzPVv3L5UaTWZKf90DUqg
	6ZSaWpzYgZg7Bo84TczZyebsRbwrVxCQxTwLgedTMhaWA17TuKe1ES7MiJyNy1jW
	Wi2d8c4Fok8rEfXVY6JyISrGaWw+ptZfzt2VGKAjm1JbhDSzZC790e6cJ9QBkhMQ
	FImmMQGdgB/+QVIqn57cyqhXQ2umiEmBmXPuyG2vnCPaPZIYQeNrqgu58jCv1c+U
	blrgC/pXvTobdXrcI+dEXtTwaSJH7ydlVhaqlcqdqqNHS5QrbuaOUfMLryw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4020j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:07 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd000so1336376c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931747; x=1798536547; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6gERzoLTpaNhy8qEo3mFSZa8oAgrWGoKKH6btR5V6ZE=;
        b=YNqGr3CTd+Eu8cVJZCweL7lhkurPeR2pG5n26xGTbsRcs59vnsRGuwqJaeMNMoZBlc
         X4CENedkQHS5Mv2i03fGVdWnmkCzJAXlhb7+JMpcs80ZRvByK2DXMxcxeiOIbb8AEUlW
         JSaaXBTF1RuaBlbjq5o9unk+ZJlPFONBxatN1ESY//lx+iA43C7XtYqLuFBet5fBNyG/
         R37L5VEk2RS3dSajeyu/g2aFg3NDMptRtCHIXxDb3f7PAv6RjOEq+bREkLHFvMwYzrVL
         xmzG+MgX/izWVjA9hAPC/hMvqkyXmZmbzNxzNH+SAINWyS6Vc2wDqiRPsgFoLSMP06si
         +cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931747; x=1798536547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6gERzoLTpaNhy8qEo3mFSZa8oAgrWGoKKH6btR5V6ZE=;
        b=Vm3yXGAYmihfUYx2gLRm5g174Gm/0RAJ7b65QEQrycduPgeMeK7HhvpCSuZnV0Rnn9
         bGxKDfZRHwnwO/VZQqdG72Q8pQhBhVM3ZrpZgf59qX7G3Zgu+ObXF/TBBE3Rfsqm1/g5
         IFqbeKYGrler3Jdplr9R+DSMfclQWBBUzaBtMPpy0xxTPmTNOrWHCygsVeCAfZ8gCW1m
         Z5Kp8bCwOjTm6Z0Zht6FleyQSa2Bk9j9+9nNn87wxPSFYJZHsVbVIjJOEm1sQCtDqSJQ
         SqXB2RnsGLYTixl/syqHfuivP5qR8U5b1ARsT9O+njXfFfm0a030ZCyjr/PhrHhNpK1k
         +Qiw==
X-Gm-Message-State: AB4q+uF9AUQDpCZH6ECRWdc4C+aHdyfdfV+Xy1GItGO7ZMy07nDVDJaX
	qNEpzs1nRJNK1QMmPr1TV2Y9pv5ALK5wo2ElaaQ3ajtHDFejEmqO7OxMWls4tPulSGfvkzzhJI2
	9sU2M40i7JHYaD9psZRBclg3fIAfQdjhdHy7sM5krSUYEtFRvPuI9Mm6+bU5BEnIjb29pIDRmR1
	uGotRcJilMiu8xiYKybCSLhQ==
X-Gm-Gg: AZFdTZfZcAcwDt5k1oMCtpSRRhd6T38VifP2gG1UsZ4fIV7h97JPlm3SJxqq5khL9wh
	QKO/HsFxtsKwVFYw6X8VT53x8VU1FUmIfEtyzDZMmUwFtGzN28rwlWiWRAo+tVTrOT+VPaPHw+i
	kRGaCIpxsdwJX4gG6bddVk/JJon99u5BbTLDMSyiP1dv8muut0y+pQA8u7pJCAHtKPmBss4UQKG
	5+8uwp36v2ptioUy8UBzFEpWqhcxszmp4wLqQZ0x7CHDYRERohsbTzs3aJ7shQ3wSrotHJrQbGd
	T4h4MkbfIH5oAlTPQEOHE7vPtPN4kSWMkHBw5X841FR5vqDfxJF3/RTV7LgBrj5EgwbdpRW6hAN
	wwUHG8nOiIsPQxBHTSxXbZGVaEQNheee9DrEeF39/MdHZT8JbshF7f9FJPhLRtaO1Pgl0NmpDp5
	ZXn+A5DzR8uM2ef6g=
X-Received: by 2002:a05:701a:cc01:20b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1c9b8c2a1b2mr1449295c88.22.1797931746822;
        Tue, 22 Dec 2026 01:29:06 -0800 (PST)
X-Received: by 2002:a05:701a:cc01:20b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1c9b8c2a1b2mr1449274c88.22.1797931746202;
        Tue, 22 Dec 2026 01:29:06 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.05
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:05 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 07/56] evemu-tools: Fix LICENSE
Date: Tue, 22 Dec 2026 14:58:03 +0530
Message-ID: <20261222092853.1254691-7-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: tP3owMEHcl4SGxaWCczYCFNdCjGpCwtK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+TKvlvU5sKGE
 yfnYbUdx35XXelVX9uAthqKwlHabI5MDKMfWA0BpOLOrYwzxzfV0QIodqokMsKr7gPP3Di4dCQG
 aGlwxAxBlowuuHV2QZ2Jwx6afb48ZG8+AWkS1WjcF4twGaZHJR47wMPyVJaqYFJJeUxnSgNtYdZ
 dAlio2Z485C7Oa5yOFjV18CoBVtst+q4FOXdc2G5yUgrmOJr8xkasNH4CggWN1GxRDHkiwfZkq5
 4J1rusRLsaIComlh6JqqjetZoofAMyEi6UZEDeSoFoqfiu2XBlauEiE/ejSeeCZAZQOmiUXL6UJ
 8KtBuk/V2SjEbJWvFvCf39sTnib/HHo0/btNHV3xL7WgH8/QZwS6FNiFMUvmFYADzQUrUqG3aeM
 dduHcLKdAr0lESrxJT1gvJY1Dz5qX+4T2JDZx2mZNQPUqHukxHNBP6n4n6NbhWg0GmDaLra4qdT
 tI1zRxitf4+/0CY7kkw==
X-Proofpoint-ORIG-GUID: tP3owMEHcl4SGxaWCczYCFNdCjGpCwtK
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a42e3 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=EUspDBNiAAAA:8 a=DYYJBMwK4I6O0tdYw2oA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwceORkFA5fH1
 CgCx/Cy9uznSU9EGujoAklw2+MOO/l2QP/Qc/LiDN4H70TKaUQoLw4LVOT/2VlK2wdsd1mS/bYo
 V795V0+jTO0sOXLM3AgS4/cPovzgaqI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134803
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The evemu library is LGPL-3.0-only (COPYING is the LGPL-3.0 text) and
the tools are GPL-3.0-only. Add COPYING.GPL3 to LIC_FILES_CHKSUM.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ada0616c5a9ace57bfde746ccb312c74e33e6464)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-support/evemu-tools/evemu-tools_git.bb | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-support/evemu-tools/evemu-tools_git.bb b/meta-oe/recipes-support/evemu-tools/evemu-tools_git.bb
index 225d15cc7f..81903180e5 100644
--- a/meta-oe/recipes-support/evemu-tools/evemu-tools_git.bb
+++ b/meta-oe/recipes-support/evemu-tools/evemu-tools_git.bb
@@ -2,8 +2,9 @@ SUMMARY = "Kernel evdev device emulation"
 DESCRIPTION = "The evemu library and tools are used to describe devices, record data, create devices and replay data from kernel evdev devices."
 HOMEPAGE = "https://www.freedesktop.org/wiki/Evemu"
 
-LICENSE = "GPL-3.0-only"
-LIC_FILES_CHKSUM = "file://COPYING;md5=e6a600fd5e1d9cbde2d983680233ad02"
+LICENSE = "GPL-3.0-only & LGPL-3.0-only"
+LIC_FILES_CHKSUM = "file://COPYING;md5=e6a600fd5e1d9cbde2d983680233ad02 \
+                    file://COPYING.GPL3;md5=f27defe1e96c2e1ecd4e0c9be8967949"
 
 DEPENDS = "libevdev"
 
-- 
2.55.0

