Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71305.1797931819709581299
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OAvUOjA+;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=fsz1g9va;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BYL71973267
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TThQ0s2WfXw
	wK3Z+QQa0wKv7XBeCTSbWMieI57ZVP5I=; b=OAvUOjA+Oy8CiJqhNLpCTAGlJiW
	IyeuINlThCs8jjtKEPqNwAJY4YwuUJSZoDNixizfAw673kAD4yFQxZeK+7FOpFpZ
	tFTMHVRuHogRXO6npZMU9F8qeQknunj3j8CVKzlj25E2mtxt+Ux+XJJAyn0lDXew
	+P5rnrvwxntB5lwNdOmlQX8aYf1gKTdGKzj00G3J/cMY28YCzq/Sl1qo4tHZA++L
	DAcGmpu1wPo9yvUKQHnknbPEzK3zPIhph0/7NWeipkUitc4ig8y6kIj5WPrm/hQv
	AZqTxmpMc0ysQDM7Ht3oSDLKSD/YOwsb3VdmW2AEmnQZgXNHePMNIYLTjJA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s3rm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:19 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso591623c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931818; x=1798536618; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TThQ0s2WfXwwK3Z+QQa0wKv7XBeCTSbWMieI57ZVP5I=;
        b=fsz1g9va2X+2UyaeHDAYHm0gFromKCVm6D0w8pse7jtDXOjvfd3HnPx1ysU7mzluyl
         X2ENWbO42nEkTnPZ8V2Lu3vDNwUJ/N1wHMGqNoIN8Ja4ljwOzKvFzxneHa34bEMDiB1L
         jeqYLpt1MMYHACGBJ7V5s6jJvHaLLFpCSc0PZNJwhNkAdjnsjtg72qjdY1zKHCCd73RT
         3n7dgzjYofGicsqwVYrFEqjJNt1TIkCXcA/yjpHlyfKmZc/7drbFTZa1wi7p10yC5TKS
         iFkcEwQmDwGbiIT5qlrqIv4d/l4PQheGYh7BV9yzcRrz+tAxLXZjzzCSDQAMTL52rbm7
         gsDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931818; x=1798536618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TThQ0s2WfXwwK3Z+QQa0wKv7XBeCTSbWMieI57ZVP5I=;
        b=s1Fn5F62iiJrgZNRDjavp9vL6Zu4+Rw6+dsTl2UWicJmBJgEslWA88AV6JBHgRIiz5
         EESkD4hkIjQWYea7mgBrjw8KfQvhe7bckXBytRhSppI6fmdKJNq4+llvFyTOVj2T8GUa
         CRohbmCKzmp7PLuyZOI4rsGz9XVAgciidJGHKyAud8yfuiD9mBqF1amrdhTlUrsTInrl
         T58L5acOWPKv8GpY74zYvlO1vSA20jN6Kw6TL7JOE6PdK+vVyBg5Rohr9nRYSKRrmVkK
         3siQ9VxFP8IYXAr4yXl9eDWYvk8SSC+6JXPQZ6czt7za0yxwY0sjHfoR+Y++Ke8S40sV
         xrzg==
X-Gm-Message-State: AB4q+uFG0jO9oUNm2nfgwIOuD/aLIAiS70/180B/jiyG8OOg7vfgZ51P
	ICKg6YjKca7vN6ZTQQfk6qOsaa49q6dUNJtQok2u0SIvyNWJEiM2MvOxftFn6PzZhhd8Ivmy9dh
	VapB89noNu8DTUU0dICVB7y8+Bbhdqo4fN5xHnwMgQYkrzRYdzVRHjOwqXjZmLJGOKQZcTqaDjt
	titPDfMlaQrzSUEXpSHsSsAQ==
X-Gm-Gg: AZFdTZd/IN66t/GUG8bZWBYE/697Czpsib6LL+5ou4xrwVpjLY93U4GURhmmeJE/9go
	Sc59c17T2avd6+1uHtrTs7uEXOnwLdq+pEvERC8kQBJShL75F3uXWfVV24jQ5Y1rK3BT2+hUNZb
	jGEjm6A355djXCbzEWiHecSOi8O0dyaLv3yTsU//PMTqJC/Ju+iAzf08OqpFF3P3kwry12Xb1iM
	PbK0KT3RFSiUYfhSgkgBNu6nXKi7aJkD3bLoDjsAGulWyRSOAMkL9Npm8rqdd+jWx8T2BZz5pBG
	YhnN0KTKt5v5vVlax68z88Z5JnH9MXLP0CPVZCMfCjtc1yrPt6Nr023cH99xxKlJgBIGTRpXpMl
	hAF4XUE2/xf+fMN2LduwG+KqOfWM8GFe1h5NRfRKYpv1Tlnzfho9mgGIcB4RaA3adqUR6rySJpc
	Ffn0xEOtwrwwOpnJw=
X-Received: by 2002:a05:701b:4506:20b0:1b7:8652:9ea7 with SMTP id a92af1059eb24-1c9b6886085mr1317167c88.5.1797931818343;
        Tue, 22 Dec 2026 01:30:18 -0800 (PST)
X-Received: by 2002:a05:701b:4506:20b0:1b7:8652:9ea7 with SMTP id a92af1059eb24-1c9b6886085mr1317151c88.5.1797931817853;
        Tue, 22 Dec 2026 01:30:17 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:17 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 54/56] ttf-google-fira: disable git LFS fetching
Date: Tue, 22 Dec 2026 14:58:50 +0530
Message-ID: <20261222092853.1254691-54-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX+tATdXBqkhHL
 4fBFKHtTqPKLcNg9WxpwiaUI1L0JvWuxMVO3lMDxXyCo93Rc7OE3UT6tEj0vZv4oK5A8biPQSeo
 4FYpdHt1cs5qcKK0RmrjrVU3j+TEROcRhcmKWnVDo8KRtP5UidrVCcXEGGrF5dgiSzc13lcay1f
 BsoQIMrnFbV3UWB6epH7x0kr3e2hSgLCthyYmOvcPfVQDHdLUZM0qfV/2uopCpRajjy4+fyVTNw
 O4NEWieL99OUUsoU1JM7eE2u0QGdwvaCtlgM5eQV7YWO0ZXVQ2Z/fuQAI3/c7WdjnIxGsRdssXF
 0PX+KNxtn0ETYdfKYTYmIKEVvYCftOqBTxELL9/9+fXdLsYKj4JROEQCbtirew7+f2fXg6JY0tQ
 lqHANXY7mBZ2rjIWltO0jGQl0rzAyqBhZpGK7/S3iolPboHB8UV6CC4nSqWqlTFs4CT3S8Apq68
 xYdCiSYF6F10OWgANnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX99i6lHd05im+
 Ystad+3f/lENA7FQNiCYNqdjb2yj5OIKI6iX5/YeRjzTV1u2rUgls6XkFA2muAWK5oo7WpcMb8f
 CGm2a9ijxloKuAmA3ccoZrEfNjwalWM=
X-Proofpoint-ORIG-GUID: cdlGaANs7-sOB-bZ1ayuFryQm9VpZxVo
X-Proofpoint-GUID: cdlGaANs7-sOB-bZ1ayuFryQm9VpZxVo
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2a432b cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=6eumNDdyU6ien7pTT-oA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134850
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

The google/fonts repository declares LFS content in .gitattributes
(*.db filter=lfs). On hosts without git-lfs, do_fetch then fails:

  git: 'lfs' is not a git command.

None of the packaged Fira fonts are stored in LFS, so set lfs=0.

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit bba73f30d815e3a0bf8ad252d90f80275bfd2f47)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
index 0697e69399..0c4d1c29e8 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-google-fira.bb
@@ -17,11 +17,11 @@ SRCREV_firasans = "701bd391b1a4b3238de193a8523009ecef1be42c"
 SRCREV_firasanscondensed = "701bd391b1a4b3238de193a8523009ecef1be42c"
 SRCREV_firasansextracondensed = "701bd391b1a4b3238de193a8523009ecef1be42c"
 
-SRC_URI = "git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firamono;name=firamono \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firacode;name=firacode \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasans;name=firasans \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasanscondensed;name=firasanscondensed \
-           git://github.com/google/fonts.git;protocol=https;branch=main;subpath=ofl/firasansextracondensed;name=firasansextracondensed"
+SRC_URI = "git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firamono;name=firamono \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firacode;name=firacode \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasans;name=firasans \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasanscondensed;name=firasanscondensed \
+           git://github.com/google/fonts.git;protocol=https;branch=main;lfs=0;subpath=ofl/firasansextracondensed;name=firasansextracondensed"
 
 S = "${UNPACKDIR}"
 
-- 
2.55.0

