Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71306.1797931821023228367
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:30:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=TXanUhv6;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=SgmXSayy;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BNnD3260269
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iUDmnzs9GfS
	PTRHodTasW9DhO3KppwAh2ESM/oGg31M=; b=TXanUhv6VsrxjxFZcHCURsZnulK
	QKjm0IR3Mkau/aL66u1w0XQ1YuDU4UBvIdgPrdChdYooxonbNKOKY3lUnAUNUMpE
	zRAoMydfu/mf89sz0XlBa88IZ3IMYpZfYfjCRahwKPWdpD5+W5XQjPRkJ+AqDzcN
	+WaMJ4l9bphilRsBrgKvHt++yUyf9BUrQywZN/9/U7dgfles/VzdjfKTOcizHDxc
	6Umb6bM6lcQOrtBIxgg560XiNkflGn2duwEOArC6ap3AmUGkfT2e7ZLbpoK/WDL3
	cyigyjwj6qTK9X16VCZOZ+KO6UaaXfiJCFvQ2fSpzZNG2WfJXok1IQQPCVA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbuga55x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:20 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so1214983c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931820; x=1798536620; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iUDmnzs9GfSPTRHodTasW9DhO3KppwAh2ESM/oGg31M=;
        b=SgmXSayysc5m8dP6Q9viZmPZJ2JUIQI56dTMA6oyH6wijBTVuYnYeDx7RPQrJqgBFg
         5F3P3bapT9d4C3oFyGU6CUwWI4aB6VkGz3ZLUQag375O1dNjdDITw2aat7mHJ629jcuH
         IvhYP8z7JETM7KuSRZ4dHdHex30xqQdwo8HNGmrZoyvv8coBi+3yqZ3G2g49/bCy9ynt
         6dgaMzpEu7p12Eoq6n90VK7Vr6AmsS/ir8RNuytMd2LP86+ZEnshglXJEOjJ34a4MHRo
         4O0SLVZKmJeQ+DLf7vNuhiGsxpCzGMXL0vQKYCRutrwcK45vu1veNyezPq37txHcHk4L
         tPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931820; x=1798536620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iUDmnzs9GfSPTRHodTasW9DhO3KppwAh2ESM/oGg31M=;
        b=0P4+/NaxkwSdj1RwyXvG45OiHWJqKRcvkn4eybbLMJD0dGiBtWxgJoc8nex4+Co6dt
         FXoWUE/f9gFDdUZT2RZdTuk9ZqLQAa+w3WbKYlnllb7aHsrvonO0IEAjyk2J+bhTbqvi
         WLD8Vuus42KgqWUvwSCQlTJv5BLY/E6fXxsUnmKuVl3q2fD16upzRQBGI0Ndv19HWVGz
         oQWHsdmwHL02qLXPvMydyGw7GiR/Cfs3Q7fTBAJFR7wcqHJfAQnRLGBytzrDfAXIe11X
         tcvSH3deXF9kmSGkLJ1W4zH6Tm3Xi6wb+Hhd3C5mKMJfEnh53sT03xETOhfx0pSq95mp
         3r6g==
X-Gm-Message-State: AB4q+uH1CYHOK8TWNeCNmo9AnPYVJH6z1j24oA7SsUU+FLpU59cKrYgj
	GEheBznuCiIoNwCEwHaWPYG1uaoFsk/N/yjNVznoczgfokwbo6BVbTUaGUgBkKu+a9FXuOusBPc
	b6U/vu6Xhpo0YJOQGZhQe772Kjyp/rmtgqgYzAaM8/eks5r9cXBB/FcqRq6QBEosdXTcjq3mpnS
	4WO+VGV/1eVWCwKApAwHfi+A==
X-Gm-Gg: AZFdTZdUaisrc8GA//XIRKVZO9CEumFtJqjYJDQH3aKZcDRheNlvFpR3pvXG3OifbKn
	m9zDQXX5SbEuXGvsGdHDVlahEomOmx1+ceqArbTE0JY1NLW8LZpDJwlLYotLDrbUCdkQ3Bn4sPA
	P3f1tRAzp0PISvYwYs+Dlo03/mxCmuAxTiOw+OcKGlhP7kKPmtOP4N51N3xnAKpjwZc9dLe6W23
	FTzMdgfaclHABzscEt6s6s8uyc0aOxlJiFrVl9z9mCV/a+74E0J9J03tA/u/k9NuW/FOPerOdvg
	MRGdyJGCE0rmZ1lVEK89zuV8CoGst9ad7QIJajMIzjBRlr/1PeLH/2cSNb3Uho9op4P2UwHNsMo
	RzlZ1xV1xUI25hFD7IoBoLvsWOVP71oNwbvz7s9+JwDEiIKWURVPfS+5zrvcymX0rAiLHxouwjf
	qgU1dPP2O8y3z2Z24=
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr1479377c88.4.1797931819849;
        Tue, 22 Dec 2026 01:30:19 -0800 (PST)
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr1479353c88.4.1797931819254;
        Tue, 22 Dec 2026 01:30:19 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.30.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:30:19 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 55/56] ttf-noto-emoji: disable git LFS fetching
Date: Tue, 22 Dec 2026 14:58:51 +0530
Message-ID: <20261222092853.1254691-55-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MAr9SfjTTbZkv1rbBIuzf09kCfTed8Mt
X-Proofpoint-ORIG-GUID: MAr9SfjTTbZkv1rbBIuzf09kCfTed8Mt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/TxRHxSM649y
 pj/+gcPLTSQCLWKfJUzImU9VF8tZdYuYffgITuPNrWlXYIXpTDx0YXMTdoqknU7quDC82LX6kdM
 7wNjz8F8Ui/iObCZL2K0p+Gc9Rsj9Vc=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a432c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=mqJmHQUiaPaRmLyODSMA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX/3e/jKBsS2L1
 +tou9dBh5/Dk+0H0axRHMuwUo2BnwlC2HfKZNhoreBYz08vG+UmcV5v7TbUV3s3SHquZ5YYjRkL
 5uecdkmD9/cKHeXZKn3a2zP8/8s+9X5byxVqirmjXhGrm2h/1NwUvz9lfRSqt+xxbRZcEfMSSTk
 Bj6qdJ7k0d57i8mNzlzsTdmHftyha8nMPpfWjPH7kpLSXhyqgrzMD57KegNqdaVQBJHOFWOkC6/
 GffADQgNAJ7idwetq63Djm1lYWdEQJmpB0VGO7S9E9Js+9aXlMhWniEBiUd1XZDK0yIKvCoS3Nc
 MS6dcMSKXUqFBbyWh4mV+G2zVrGCHhNcw0rB8Hu38jMgQ39x+taC17XMr7Ru3RkS2jzP+fYM4qC
 RFbCgmYn379IxcFLPDBhX+Kk7q12afJpMlhKj5l3tLPpI815fgQDyYWzAJJzxyiwMD/fa0TE/Jf
 fPSvhNkB9Y3ikAzcvbQ==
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:30:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134851
Content-Type: text/plain; charset="utf-8"

From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>

The noto-emoji repository stores its 3D emoji fonts in Git LFS
(3D/fonts/*.ttf filter=lfs). On hosts without git-lfs, do_fetch then
fails:

  git: 'lfs' is not a git command.

The 3D fonts aren't packaged, so set lfs=0. This matches what master
does since 5ca9a90bcc ("ttf-noto-emoji: upgrade 2.051 -> 2.057").

Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
(cherry picked from commit 4cfdccb464215941c86909ed2539908d6e264adb)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
index b5dae22a9d..9661455d06 100644
--- a/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
+++ b/meta-oe/recipes-graphics/ttf-fonts/ttf-noto-emoji_20200916.bb
@@ -5,7 +5,7 @@ HOMEPAGE = "https://github.com/googlefonts/noto-emoji"
 LICENSE = "OFL-1.1"
 LIC_FILES_CHKSUM = "file://fonts/LICENSE;md5=55719faa0112708e946b820b24b14097"
 
-SRC_URI = "git://github.com/googlefonts/noto-emoji;branch=main;protocol=https"
+SRC_URI = "git://github.com/googlefonts/noto-emoji;branch=main;protocol=https;lfs=0"
 SRCREV = "aac7ccaa4d1dea4543453b96f7d6fc47066a57ff"
 
 PACKAGES = "${PN}-color ${PN}-regular"
-- 
2.55.0

