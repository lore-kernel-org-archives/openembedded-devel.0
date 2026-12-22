Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71919.1797931767664023800
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=QPs90cnB;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=R9pcxDU6;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BAa23322336
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WNfLPCxbBQe
	IE5bOUu5fqmHNcEEBVINJXFPh/0RdkfI=; b=QPs90cnBNTMFcextwp4zoBK0L92
	Fe0Nv5b/jSspulbMVbwsswRJNawre8j94ckuGxSKdhVFVMBpREdMyZTyYALyPTqY
	dnKnUm6WPuBW+p0F/Ti8O1hRRxkj4nyXbehc+QV7uwWmcFpS0voihFW9FzA4JqKg
	n+cpl4ofVRURe0TIiTB0O+HPwYK15qLCQCvGyOAF+nBx8aD7S3+hLux8wQqGHADz
	bNglPM/up73PtvDO63WXvo510eVn7blScbw42Vrz0N5XSFrndV9OvFgj0ajoRysD
	AQCNgsgMOG/MyVbCGuRmTxrt3CRWW08iQCPMTHLUnywyNxpQiq6tgLyqUsg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1269618c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931766; x=1798536566; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WNfLPCxbBQeIE5bOUu5fqmHNcEEBVINJXFPh/0RdkfI=;
        b=R9pcxDU6O+Y4yp/b33Gg8UJpcR8fJa4uGmwXnnbRA92PFZBFrsn5jxSc21EWlS8RCD
         zLWCQoC0HC8W6flAe6Ybht7um0S5BbJ/zvsUuwdhg2O83acP1LR4tw87sHSKqfZj99Sn
         Lp78TRxTdvd2AZVa4Vpzq5JatKsqspaxMBHKHMSfUObhN9L9jiOD5YXuefZL8YXgz971
         R3Nt1XJqccFMd6m+eaC5CUpcUt40xzrb2X1UlvGMsmuLZ3uf5S1jF4HItnIAbuwx679U
         qpW7OXo/sIQExYjrSI+M/KXC59MRzkKMBULbXINSRNhmL1WPq4328Xihk/zGe3HtMjAK
         c6uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931766; x=1798536566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WNfLPCxbBQeIE5bOUu5fqmHNcEEBVINJXFPh/0RdkfI=;
        b=UmE4l9pyy1v7FekQefZII/MnbK8tLAZuSQvBr6ttTcNSDYLJniN21N9kdDVvfvRk8m
         o0muPMpTJNq6+7WMzv3ttqg1FCQ0dV7qAyM7xrow2FFgD8jtsCvrznSJvsdCsJmHuLyl
         rAZUxcggkk3/DymM/o3KacIq6kg3iqVvvlA1QKpIVW3yHKG4L9dI7TOK3nqNPXZRTrBo
         7zmfj/KlNFdKKDKwqQTE+qk6vhrPyNUgJcbPxYfevpl/7yKlzvYfYjl63Wf6hTwSnQkF
         Vnje0wNdOh/kaAnPxroNt6yGyoFbaP58c6Zxw/LusXPpQxkgFjnL7fVR7KnHKsSVHDY1
         b0VA==
X-Gm-Message-State: AB4q+uGC/L0JqnsxjM80rAOujZypFDyBCGZ494D3N99egwu7oJukgXk/
	+CzwsAaPOcPHBpkGx8Kj8kDraMDMSOl0gJ0M1iHLCXmHK8MJy8Pt1dnHeYiUowpTD+vqNxPaV1t
	zlI4y/2Yc77RRANCmhTCEmEguIZuMGl0KCf4WBU3c8gabPy3jc6dWUU9hr2EaJFkHA45C0f0+Vg
	1/Jeh/Tokm6zlxauYM5H+mFw==
X-Gm-Gg: AZFdTZeBI7vL/+2911aK5Ph/9r7aiE/ZEl8RG6pLtFG62gz00KKLg3s8zMG5yKLs/is
	85xb3os4VfHq1Gu8XyetKtyMaLwuX/kHsNjK0X+B4QtxS+YCGqjxAHPmEJJkCdkw5zjcztXCJJc
	LxYmMEuvXMfr4kS3JoTrpZlA6BeT6La7zIgnYoJf4O3H/eUbCymd7eUyDWBqvGR2uk0Fk0JbDjb
	W6kyzOtaSflMWXKiu9Fld4a3XBkIeAyZx2uKHXFYwFPrAlXGFHNsLNXtsoOhbhdQilZjZ9asbpk
	F984XA+Ed/ugM/cO7yoHsPTjVTeO8eDOy8V7tCgfSKupfYFflzmYgmG3B9zAI1FuHapyoS8xm4a
	6nSwChN14pjoJrVBMNiN2UT/kzjqfQrc9p13EzAXRJeMO0XCCFE5bLRLmyhLhms7VLLmeTHkSPB
	Dwxf7CuB4c9Risqf8=
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr1334733c88.2.1797931765621;
        Tue, 22 Dec 2026 01:29:25 -0800 (PST)
X-Received: by 2002:a05:701a:8152:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1c9b373832dmr1334719c88.2.1797931765059;
        Tue, 22 Dec 2026 01:29:25 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.24
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:24 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 19/56] python3-blivet: Fix LICENSE
Date: Tue, 22 Dec 2026 14:58:15 +0530
Message-ID: <20261222092853.1254691-19-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: kpdsSLE6hRv6YSh59ikuEikwi4KbOzf7
X-Proofpoint-GUID: kpdsSLE6hRv6YSh59ikuEikwi4KbOzf7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3iUfXY0te0XQ
 BgUVuUwvMvcVdlE2SGj/dw9dQxZ5lPLbyhvGK8a6s/x+SdadbNo6995JDXPY0Aqhm+EKUUv2ym1
 p7t4ltFmyUbhpGuQaH0AHE104KPa6yW2Cf3yOalndOVPzGl5EEFnAxF5UL1pAnfe0f0P3AyFTqs
 OwTsb0kM3CkKHh8VEsUx3Fafnk5uWITMy00GMlhJ3r4968GmUEAHRe6PNPt003X84fNx0nkNZ2A
 gaj3F9Mwhu8gnrwUyQE3WfHNwys9W4qr5JmzP3FOS3JGAG9MSNEzPMJJ2wcWBGkk9KL9Xqj0lKS
 HmSHSPk1lGXOUhSCYVzdPS549DtExQS7JEBv6Cr09+7eP91QB8OtyYQeqPNOUWk/47NAEgwFt/U
 HoV6wz++2p2heYFqsxPcaoA3ofdlPWf1mM3YRx5FrRXx6pXu11yrMbRNMP9VHUqE1bLQ84SUVrP
 SRSf1lxbKZRZdKcePdA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42f6 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=vTr9H3xdAAAA:8
 a=EUspDBNiAAAA:8 a=sedP2heTpF80rIIuvv4A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX0JxVy6K8Q/eI
 LbOWg+XrvOnEP4KRAEMwBqdD5MJXxCZcompy/EnhhJaIjjJiTBZodkHpVIgXi4Albm5zcbXaPmV
 VWRSbsQ4xqT9wsJ2UYJLwcp54rmQlKw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134815
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The python-blivet.spec says LGPL-2.1-or-later and COPYING.LESSER is the
LGPL-2.1 text, while several modules (e.g. zfcp.py) are
GPL-2.0-or-later with COPYING being the GPL-2.0 text. Track both files.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 85cb5e39faa632cef9e7a0c684fcc1a22cf0a7ff)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../recipes-extended/python-blivet/python3-blivet_3.13.2.bb  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta-python/recipes-extended/python-blivet/python3-blivet_3.13.2.bb b/meta-python/recipes-extended/python-blivet/python3-blivet_3.13.2.bb
index 69ec8c0487..e4a6d9aaa6 100644
--- a/meta-python/recipes-extended/python-blivet/python3-blivet_3.13.2.bb
+++ b/meta-python/recipes-extended/python-blivet/python3-blivet_3.13.2.bb
@@ -1,9 +1,10 @@
 DESCRIPTION = "A python module for system storage configuration"
 HOMEPAGE = "https://fedoraproject.org/wiki/blivet"
-LICENSE = "LGPL-2.0-or-later"
+LICENSE = "GPL-2.0-or-later & LGPL-2.1-or-later"
 SECTION = "devel/python"
 
-LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
+LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
+                    file://COPYING.LESSER;md5=4fbd65380cdd255951079008b364516c"
 
 SRC_URI += "\
            file://0002-run_program-support-timeout.patch \
-- 
2.55.0

