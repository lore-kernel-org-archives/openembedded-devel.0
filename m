Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5870.1796107487769236033
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=LIRIPEd1;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=TIojNjcr;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Ktsn2784484
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4mOoQdNvOsz
	7wazGL8zYfU+3/7FME5nk0fdmP/GiDT4=; b=LIRIPEd15VWPCLQTcSGkhR0Fsgt
	+etBowl0yk+mwEMGGTGpmkPmdl2cUjPxLYsYErjcUuwf8adkSaGhkEJcl03SwaSi
	f87yAliG65SY4GfdyteoBtp/aUrH7D/8BaitxEKeeHAh8Uu0t4/9nKuqtpLUyzyv
	IrkiUd8EPazHu1bJd8ghWwejgSuD/6HcaZty7oN3uPmbjOX7g0tmus4Y4kHgaz16
	O+ydTM8d0eNvDA1RVDiZX9QPz8ZLQlE4s623vv/tA6AlxFZC3qOGlaU80LuvC0kn
	XhmuTbLD7fFNWoRbT9Ogy8NQ45HsXyhqi5OCqXif2lQIUDzS8vfLrsLjheQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx29mj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso13287320eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107486; x=1796712286; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4mOoQdNvOsz7wazGL8zYfU+3/7FME5nk0fdmP/GiDT4=;
        b=TIojNjcrjetHXYOXG3bztPqO3yndLtZ5MnU5jtaaB4sOBljIuN5LMH5sPFD2qp7mrx
         OdBFZVQOUd5v/gDboSqVhlooBXwNeZVdsBO7Oj5kUlgHsRRaYk3VzqwDlqwNOnE89tDs
         Y8JPcM+7HT/gs17bGf20bKALx/ETlxBiVnLBut1T8wvI3ODXWWEDP9luIAzrHd+IBsQ0
         ssOohVVmMmov9qvuxmnj9EmgURd9o4I0uFBZ748ubn+Otmsr8EKDq1SJlMUkCecG/Ff+
         l7By/B04aj9F6w25VoZbZcyB8QF9kduBPMwZvl8vWyfYT6+KC5YQsjiBYmmBc/n1T+eW
         czsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107486; x=1796712286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4mOoQdNvOsz7wazGL8zYfU+3/7FME5nk0fdmP/GiDT4=;
        b=vRh5b/quTTe6bMqWdxabA52ktGfvop8XmAM/WaOQXw1CukGv94e5c01SR9/fS+Mg5y
         wWK7h+olCzIC1Wi90P2TZNeZd2fPtN/1bpseLtXwvUsYHRBWN5D6uqG+MJDG59a5kl+K
         JAYlLSqbZ5uwflXxSoOfNc0YBW5EYG5hpACvKvnDZuD/j7x/+ZIYxorn9iKDn0SkvQZj
         X/8SP4KvLeeUUS9eDI0jhw0LfaP1g/ydxMgUUnwD0rsk5kVnLd1oaJThbTPLrwE6L/KR
         T+l7z2EI7pYiRUal7LPrTFrwPLulkUb71XYZfuCdVmhcAuobz64LPlOfPHnfLzbY1Mf0
         0nig==
X-Gm-Message-State: APuU4Z+dW+m2fuu27LjskusG291UAQkB99VYALiJKhB7wsm9QCwVDMOd
	+bDDEnSKEtcUtWurtLcldLzmBOIOr78iqUjJuxqkwvmiMV0sek+wooPBPSCtFkTN4wwtcXubPNs
	/gDFBr8AlOUuOxRRxBph1fscInnVu6NwN8uGKH8IDyp2ze86xz/Pk32eyLuyVsa8mCFZNnnteR4
	+bbovYdILYXmbSF5TiLYwKww==
X-Gm-Gg: AZFdTZfAP+NQY88J8E8jnZyz9cxgHCjZbJW0SJ+hE2N7svWdq/UWEwrrgsqHnrB4WtW
	9u/yID/ia4SsYvRIuTaockkxxeCXNQIB7+VaVOXkL5VraN8RqsW+rGGLSLFkaWaJGu4yAXHBi1A
	SdDbYPIGWI8dx8b9sqDYv1fFnaX4dkbIlWeYFLghP9p/skUq5cOdTQ0OtuZLk1/WCEAVh+hpWfb
	+D50AiKzVaS3YzcgBUsa/sBYwz6jhp7MgCzXLLanLkPkGjcrcbDsO0OMSOJgT2JpXwhziGegA7m
	Kr5Yhdenkd6OtMkLw9clt9QEYjibpswvvudBJoPUwYkTeGNhefJ8HA7hcERGs4uBFzNQX1DfsxE
	t11qnw7opbCew4zB98/1yGdq2qrr6OoNzfdTkypvCoX/rQfGBBGQe+cvhX2t+GIWk8oX1SUo3AW
	pqLYvg
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-385cbc595acmr31028090eec.15.1796107485965;
        Mon, 30 Nov 2026 22:44:45 -0800 (PST)
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-385cbc595acmr31028073eec.15.1796107485415;
        Mon, 30 Nov 2026 22:44:45 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.44
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:45 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 21/45] imapfilter: upgrade 2.8.5 -> 2.8.6
Date: Tue,  1 Dec 2026 12:13:37 +0530
Message-ID: <20261201064402.3934788-21-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e6cde cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=AnrmMjnc_sTcoXJXVk0A:9
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: NQs9TVzVCHZ0crXmRwJcle9Bs4LUjbbn
X-Proofpoint-GUID: NQs9TVzVCHZ0crXmRwJcle9Bs4LUjbbn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7XnC/PY867V7
 uoHLMCKTiEa9UKoVZGX1iseQHU3Pa6j8bPb7UXYcYWL5a7RBfnUpVHMACwROi8JvyUJuPA9jH3G
 7eK6ch1k4YIKr4pmDxUTxaXMGdLlbtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0nE/WhoznzGX
 AN2nQI7Op4UddlIdi6qyrWpFISO2dyB/V+X39jsLlDttD7QbkrVcCbVVYAdcSq388xruA1tV4pE
 gXcBVfiizca4NGSyHc7M2b51I8nRYZkgxqtzKlcOBW0HthClZXhegjYDKIWo8cjU0qIdJs2u16A
 69S5P77agqNj8JdWT9rEGOqEON1/QmOy3I66cPVwJd2B+U0jeFbPGcknC4YBIQxPc3LSzGznPWe
 3UuuW9oD2Dj8N4l2xf8px8nOY1uFBu7H/JELFtPFVt0uOL0xF4BWz9quwEvLrr7kpGjLjgpJc+d
 0Phlq0hZLvry+Ac2brk8UUyS7KAaGzPi8Vj1OaoXvTntLmFbcQyoTVQxC04ixTqKpEnhpCEVv1m
 1UK6BPWBe8aVP6SED2+Xurrxn+vF8NEXkxqdiLVdc/YGP4+AxAueXc0kBbnHxeNVjvXR47MnZK9
 KWmOKJkAYiTU9GYww5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133715
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Dropped patch that is part of the upstream version.

Changelog:
- Support building with OpenSSL 4.0.0 and later.
- Bug fix; UTF-7 encoding mailbox conversion problems.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0476d9b84a6171e8bbafdf54a8ff201057777171)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../imapfilter/{imapfilter_2.8.5.bb => imapfilter_2.8.6.bb}    | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
 rename meta-oe/recipes-support/imapfilter/{imapfilter_2.8.5.bb => imapfilter_2.8.6.bb} (90%)

diff --git a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
similarity index 90%
rename from meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb
rename to meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
index 754e793faa..6485316a23 100644
--- a/meta-oe/recipes-support/imapfilter/imapfilter_2.8.5.bb
+++ b/meta-oe/recipes-support/imapfilter/imapfilter_2.8.6.bb
@@ -2,8 +2,7 @@ SUMMARY = "IMAPFilter is a mail filtering utility that processes mailboxes based
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c9e8d74e78283c6319317d3cb15eded4"
 
-# v2.7.6
-SRCREV = "23b693f7f7cad8b459beb5cf748078f9cc0e5dc8"
+SRCREV = "e9a00548a6d56030b99ffde2985c4af32cb8aff7"
 SRC_URI = "git://github.com/lefcha/imapfilter;protocol=https;branch=master;tag=v${PV} \
            file://ldflags.patch \
 "
-- 
2.55.0

