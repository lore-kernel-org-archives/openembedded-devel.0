Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71283.1797931781948092702
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=B/WnbFq6;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=dUxAHu9d;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BKhb3259980
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OU+bDAAVUFr
	SNuIKYpyya43NUtgDh26mit1AsXXIOFY=; b=B/WnbFq6Tfu54Woqtf5B6WpjKq1
	RXxKuXFKIgpbLZUgv5gv8A+JEmwCeAmzuJXQ3CajAWFAtd5Q1cNYHgYv8jUorj7W
	b1sLnDaHaKYAy3NadbHj+rAy3ELp1GC1M/NFohSM5/kucRM3TUEXh0TtRLfySz59
	SC+d7MpNvs0V82X0JFMNs7ZT10tGl5a8Q3YyvXZBRQvvvfGAV2GuCmsfXPwVQfXn
	kaqVauWrgIhRDDJGFPTyifV+RznbBIc3onK1mDlAcfyIK0C0imgOkNMpKLmuGedB
	5TWCUOSLJWgslQ8uFJO/DFECn68d17+R1mygnaEpDRVo6hBFhh6UDLZr3fQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga51s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:41 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso805988c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931781; x=1798536581; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OU+bDAAVUFrSNuIKYpyya43NUtgDh26mit1AsXXIOFY=;
        b=dUxAHu9d4DvEiena3csPjgSFray33qSynj6he7Z8VS0Kn6lZP0wjLwEpp3xK81nOkf
         r4fXRAWRTwyjI3uKY/BirFZ0/PK4ZR8Ov/q/wErhhpp2I7bdQO5rCWFWV3Sz1HrNZM6A
         2gitC5P41ACh+GxlFc9Vyh2+gwO65Y1qbpADSEPSn4W2tFiDfkc7H5OJPcNogUKM7Uz5
         0ZG8iAOGfmdw0AUKer1bUG1q3YyLesuYst6iAtUmBGIunvbpPbJBNKhoFXG1GZnJfha5
         QZzbYvkshR5DiTUy1Zjb/XDfZUBC6EbgjR0ziUQzLPrcf1jFJKY/VlQyX7E6XkDgJZCl
         MFTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931781; x=1798536581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OU+bDAAVUFrSNuIKYpyya43NUtgDh26mit1AsXXIOFY=;
        b=1mPgfsZiKjuQTk33HSS3Xupdy9RhEfrgzX0tehBwvQ6mkAfKN6EDxrymOZVlupsmNf
         Y1l+YZVtfBJlZn+NSh4DvtZltT8XpX1SzRYwg/OMp4BV4X+X8IbNxN8Fza8KDFP6l5NN
         kDfyDfHvzbfibtTs9LQyp/0Nz1v6bvRbCneVxtXn9MsSUbmyKqdeXUBwd4BbQAZ4IGCQ
         JyRsk7kot9a1LKLx/7E74dCjB3BabizznBycTgz6OkuVu/i0VmLDNlRRSnr0cMUddSam
         oJQ0IxMAcg+XcJvaOLcES0XKT/4ApR8E+rBYT/eBOu0LAiGfVNHhSC5rwK3JmIHa57Za
         E0kA==
X-Gm-Message-State: AB4q+uGLDr32+MYxkGy9L25fNea1GswfU6wa8xDOMbsrR64ZYXXUX1hm
	fPeeqzmA3IDXdBRIRcW1FYUJxHPdhR2LMb99HG7YK6/+avlH/+6kPenRtBk9/S6TvY95GgR/pmj
	EgFLcomwFNagvWeDL1okltEoA2Bxi2mpG0FWMuPXNakkHEMQJ1VasZiZn3H5ZGFu3+hEuFWhgiC
	+yqMKs6ebEZHsOwNinF7wJuA==
X-Gm-Gg: AZFdTZe0T0qeHNxEnUm4WqsGA2GHaDMFkF9wresr0i/aUamsVMLHjLan5PrTjHhVF6Z
	TxOJhSWG77WihftlXiva5Tx63Okdub8IGXf6/z56gRVDAv7/CRxGMG8rHm0IEZV6FGFnqfX/XnC
	1ee5u12x/fIhlAfaXTUd34mUcTLn4Ap0AU6Jn9PZBI+ig2MgL/PMDSRFtUKUfu2TYuPov+vK7wB
	YXidOYnxqFhiSQahiOlcexX7VQWkyN5zVU3AybMNEdMOfwM9Ql1nAdBkxBhA9JXcFIKv90MY6F5
	bu0I6mPW+W/YA2MCFLpFdPBAHJt8xr7BUzVqatxX9cjFB4cWvBcAWbiDCbpShLT4biTS3+aMTCB
	5x6K0gxWbd4nqeL3sTSLG+HiccZjC7WNdyQb0IK2be0jWqq51Ctk31EkRih3V2QpTl/LqhmQgiF
	2WDNplEtCkxtqGFz4=
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr1400270c88.12.1797931780823;
        Tue, 22 Dec 2026 01:29:40 -0800 (PST)
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr1400249c88.12.1797931780308;
        Tue, 22 Dec 2026 01:29:40 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.39
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:40 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 29/56] jwt-cpp: upgrade 0.7.2 -> 0.7.3
Date: Tue, 22 Dec 2026 14:58:25 +0530
Message-ID: <20261222092853.1254691-29-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: r1XVCiyD50zmXnVN8BoXC4-g4rbepvj1
X-Proofpoint-ORIG-GUID: r1XVCiyD50zmXnVN8BoXC4-g4rbepvj1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8DUnNVHYnQcA
 xFuOBvmIhbtnYrPbvxfoegVUu7Pnotf7+dBypUKN5vsSAbv2SkbGRuuO2mdMgR7TPCwlqA4t68B
 A+fubbsohrf0Rcr/pc4D9uUAvD45j5o=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a4305 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=c-DjkHwbdms8B9ZFihwA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8z9UYQFgd/Ou
 hQX6PXHqSEulkt2l8L4qPyM8QJDjUpJYxI+dWiUPXBhcQxPOnfGJst6A+HdkXfyhD/liJTQ/qn2
 TF53XDLnXyzWtis0bo+75clC769sj1F2a0LXOPyxFrZLQC8Sy46mtHNzBbt8z96463GXgrivDP5
 pmaH8MwbvXw/qN8aNRUl3ChMA2rxCMU/RdpowMc30Vg2eyByhYNVG3INL/SL7vR++WMHMbc96qh
 ZB+MXJj+HVfES4BhtM2B0SA8RREMhXs2ENbjXwppPzVbpJUZ6GlNBwwI2xrE0QXXNj5ZP50CriW
 VfvD2MeukS60XSV9Z0Oaf8gCgGuK9UzZOzkL2Qbn/pdNowsI4NP1u3oo3qb8Yf47s07aI2jXjLn
 mtbvlLFpxDDh6vXOtbKUd75wezbE53cWI2YUDhWlfUa1s7yThNW0sLJy+gf4RhPTLk5fTSZVB9r
 fNFFmZA/7OmDDbjs51Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134825
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Fix unbounded recursion in count_padding (base64 decoding).
- Cast data size to unsigned int to avoid a narrowing warning.
- Support Ed25519 with LibreSSL 3.7.1+.
- Add JSON traits for Glaze and reflect-cpp.

Add UPSTREAM_CHECK_GITTAGREGEX so only release tags are considered.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 7bab88311bb44518f725493f144bc2e9645c9bb1)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../jwt-cpp/{jwt-cpp_0.7.2.bb => jwt-cpp_0.7.3.bb}             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/jwt-cpp/{jwt-cpp_0.7.2.bb => jwt-cpp_0.7.3.bb} (82%)

diff --git a/meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.2.bb b/meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.3.bb
similarity index 82%
rename from meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.2.bb
rename to meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.3.bb
index fa4698b2b3..b15b9667c5 100644
--- a/meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.2.bb
+++ b/meta-oe/recipes-devtools/jwt-cpp/jwt-cpp_0.7.3.bb
@@ -7,8 +7,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=8325a5ce4414c65ffdda392e0d96a9ff"
 SRC_URI = "git://github.com/Thalhammer/jwt-cpp.git;branch=master;protocol=https;tag=v${PV} \
             "
 
-SRCREV = "b0ea29a58fc852a67d4e896d266880c2c63b0c4c"
+SRCREV = "f573f993c9a85cd919a430a5a7a2b7bbb9036a93"
 
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 DEPENDS = "openssl"
 
-- 
2.55.0

