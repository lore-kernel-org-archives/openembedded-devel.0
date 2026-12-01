Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5863.1796107467865426892
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=U1ujQNu7;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=WkMqJrUS;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L4w2024548
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Jn3Pib45b1n
	kkAUutvL/wxsl0tksisBU6OJStRUGALc=; b=U1ujQNu77lSTSLVZgcVJF9ob3mC
	52zyTTLULxzlhbT2koLHtKB/nZbDlOpYHaOWEqRwiAFJh5+40sosQcG+FHwuBfY9
	CqD3FbKSgj4uYoDiljhKWA7Crwfk2bn8nIEsXsdJi4kxu9f5pIUnib0JZJpvGsYz
	WI9z4M7p3jzo6gJTWkiiXTNs2kL0hr5YftA6sy7UzGen9E9qBi+KPIn237OBvwZ9
	h49Nmys4mkj51TWGL/hj7m4WuziEYWsbZUWQAq+naa14hFKu/1lezzIhWwaxlNvt
	gfWAofYsQaffzlvn+rCW4jI0t3MS4xOVgrnNg1S985KDrO5L5lZ5pr7B0CA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt3sk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386177b0516so3298440eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107465; x=1796712265; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jn3Pib45b1nkkAUutvL/wxsl0tksisBU6OJStRUGALc=;
        b=WkMqJrUSQbUqkfJmE7tiqOg75eAptgIa6zI2RSmO8m2m9EsdTsdtpuhyUpTHRoy46p
         qqi4RMiezkLBjPxDR6eQieuKB95WuJXxgqXDSJasyS5Ut4KgqMBzuF/V7GXXbDioduU2
         6jZVZFgJ2ZHetwBAe+bZfjQnWG2rV79ustrbLLGYp4kbXTI03UE9Y1vL2OD4dsSpM/BZ
         MhjxYiWxK215Wpv5RlxYC51a7+jAa8jwtBoyYbnAqhdwj4uyo+iNC9c3ce7FUJ+15Gsx
         dl93fVMnIlXg0Rl6pFU1+vl5b56w0QCP3F903NleroSxBUdrTAHoQD2GFRUH/j746J7d
         Ugcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107465; x=1796712265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Jn3Pib45b1nkkAUutvL/wxsl0tksisBU6OJStRUGALc=;
        b=amWtrZXO4ZeV8ych8U9zFMig1GuE0y4RStFF6GfM3JcaO2+pRxV9nyRtwaftq8tgHd
         mx1SUSOJSbC8hwwJrLKO0SxlDQrOas2+B5zTq6r6jcylqJEKUoT7YCUwzjTvdblDn8bP
         9kOfagfpQI4ONlXOLNmztXMOsmUbvnBxudE5A17b+1zo12PiQNWBLpNFKaOkEUKn0Pqo
         XqevUfQSU1tigyN/0ML3Ur/E+SODHvbcisnByL9jz6mDzSoWDNd62JVL1kmID2qvvTGM
         7j0celKLNdE0lLpwBArPwgILDwjBJn71PsA8D6lKupl+cSlgQl0sdd8aL8nino8ebX6A
         ag3A==
X-Gm-Message-State: APuU4Z/B6yGWbFQJOKYIH2TVtObAKP+W8jbTOYMhdYDzKICD9qQTYe+f
	ebKniJRRxhfh3YUJhkg+ZrcgvqvgHWuTZdHmpLdngZsU8PNEITfrcdH6zGDiUkjYckLpcLUe0fi
	NfKSv7kOaW8QhbeiG/WsvkX0fz7rEt07NlCm/Of0USh9pyXbQYC+AuDHanoQBRf/bLWIYVb+Qr2
	g1HEWyBgTawmtPmgSOd2ZugA==
X-Gm-Gg: AZFdTZeDPo32UhRmnSv85n8tlVSF0j/KGlijRJrAr8a/NwZmf1x+6n0u1dByhiU/3oS
	Zr5uA6ztPFTLjSFPMmaA53uz5SfnESvpeC0eaGgr5tjRhXOu5/N3wn7PEmgwv6emHEfrhKwm4l6
	S+lF/3Dnj0pBCgMoz1I0/n5DnHnuwHVU49yJPyEgcMXepMcWDxQP549NMpEpFHmqkVKgKeWPU4v
	WOHIXmi2gEey1SKfQItVaAucO12x101e0CeWNzWjTi8LRBWFdjNVZm+zG45xTkSZhmFtq2ZT3tB
	PpXRBKw6GqxQZKUMIiERmsOcI9LSGh5qCujEUGm2Vhunm8Wja0GbfutJhogJiEWnjXITTfUejt0
	ZzRP1gg5tKs7CA4jZ4A4z6oHVVJ10ntek7+uTqSuViC6Kah3+nnlmxv+Z1P256NquKyNXe7VY8t
	hNoFNg
X-Received: by 2002:a05:7300:2728:b0:383:c2f0:e753 with SMTP id 5a478bee46e88-3856c0d0a68mr40187408eec.3.1796107465313;
        Mon, 30 Nov 2026 22:44:25 -0800 (PST)
X-Received: by 2002:a05:7300:2728:b0:383:c2f0:e753 with SMTP id 5a478bee46e88-3856c0d0a68mr40187386eec.3.1796107464645;
        Mon, 30 Nov 2026 22:44:24 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.23
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:24 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 09/45] python3-zstandard: Fix RDEPENDS override syntax
Date: Tue,  1 Dec 2026 12:13:25 +0530
Message-ID: <20261201064402.3934788-9-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX4s3J7kt9+GGg
 lk/D3U7UChOqsQymT9jjlb1tfgLXxyMcBlF6dVRd5Ti/StjKErTbXkCXwTYytW132FBRqTIBk6v
 QFz9O5pJkdQ8yMQhIj7TPgB6Ks7ZvtH9vbewcLTPndLIv9BDWzQPnusA+aDgUbrQunKeuNviI7/
 xR7Pw984mxcwa171xeBwQzXOCTNeUj7TYuWSiWcaPq+1tF1NARIQI1eYSIWi/iRNJjUYnc0gexK
 /gdNRWfZ/XxrY3Cp/9AbIC3BofE910sMXqiflmKioTsJDTxRstFf6FVVDyV92z+VtPC+UiM9ngy
 AYjlUsybreYaX3AieICV/HhQmfTjktm42yk3wqKaiWVvIcHNEyItENl0DSSiSbtYC3PRMnBmt+q
 0jpguPyJKoSBktL4uMUqxGC4EPAwIYye8MlmC75iRuFSjGeG+sE/gtuIg0EVgwbaD/ga5g8IP5x
 jrmKpIvS8PgvH+Qg8kQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX19188lTcWQvA
 vG5Gzxh/AGunKM9c+tL84muQYJAUYl486ZddCdI6BvkngydcuRYCQr6+9smX1C+aX3MKjTfPPw+
 hg1r51yUEJCg4ttVoMAxO7GFSdczz5w=
X-Proofpoint-GUID: CM3uHKHMyAdEnpKro04kSA_cip7wl8Ob
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6cca cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=4YNJRqfkLJFJFkVDgE4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: CM3uHKHMyAdEnpKro04kSA_cip7wl8Ob
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133703
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

RDEPENDS_${PN} uses the old override syntax, so it only sets an unused
variable and the libzstd and python3-cffi runtime dependencies were never
added to the package.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6f85de844d9cf890698c49d9beb7f5b8d3e780f7)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../python3-zstandard/python3-zstandard_0.25.0.bb               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb b/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb
index 86bd3a8ea7..5a3c7bcb91 100644
--- a/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb
+++ b/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3ae87c50fd64b6f0942823686871e758"
 
 DEPENDS = "python3-cffi"
 
-RDEPENDS_${PN} = "\
+RDEPENDS:${PN} = "\
     libzstd (>= 1.4.0) \
     python3-cffi \
 "
-- 
2.55.0

