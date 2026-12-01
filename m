Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5861.1796107463939589621
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=KqoCBCEv;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=EfjpedQh;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LUvw1946706
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O6XISbwAOyw
	DXnYdpg4oDzbW5jQtwIM4CvgYlZwuWPg=; b=KqoCBCEvsac7FsMzPNGtiU6t5Ny
	Oj/AdAeyJ5POTwicH2StmjdvxDbU3A9lW3Watl3mLuKb4tx6Ya4g6QAm8M2F6TTX
	CR+DSwzXYRuavNJNe9o/w1VNe02yO+ra26iMh328eoByprSws+Pdt1VsnIIqyjwP
	iUkw5o50KLcO7S/71xqYUpbOURWjhPx1kcvB5TiJdDpiXP0DbPEe1T3/VTOD/MXR
	ec/I0OJqIt4UD0mKSc0TnMjii7/vdKDyLBx6y8VqjtxdO2SQQtTY13dTYuPejfdc
	54BZoxZhZinv0zfVkXtSu5qukgPnFGTnd9DZ0QCZwdM69olXKwYtnZo6ozA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:22 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso13286876eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107462; x=1796712262; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O6XISbwAOywDXnYdpg4oDzbW5jQtwIM4CvgYlZwuWPg=;
        b=EfjpedQh8RtkuD/Z0zFQtPh6Vc7QRZ55PgO6aUmQw04uroWDfCkoSWtW2nRt7y7Pa1
         BL5blVyrxiRuLdsIXnAeWetvafw/US5lg0/pZPBLBUn+ATDt1pGyYDNxRGsjfiP57SeK
         3uVBV98KvHz3O11zlLoT0GiImR/tXYZCprNDhnUFB+ajoj38pcliDN737zwViBUBGchK
         A7+i3nfsvESoJQgpaCSX9sLttubns2pIPLORpasVzcwOrxHWNvQ6NdU8P6V/GGK3eKX4
         FBNRhkZJaRi6AhWazqCliO6Bssa/2HtIWzliF8tsFJZvwYVgbq3ygc+pHXIHlUQjnf/y
         bX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107462; x=1796712262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O6XISbwAOywDXnYdpg4oDzbW5jQtwIM4CvgYlZwuWPg=;
        b=ZdI90e9YAJ9iyhICs23fI80UBFeKUDavHyTYVgtfEPBldv+R9In3ZVCc70PhdbLUae
         g823L8ruTeLjND25CH7ooKUYOWRpD9ccQZOns7E0uExT8lTs+jhEaiSah0pKJaciK5Jw
         4SuNlqYxQi12Rmzt6RRgrg+vqrEDivSk6OMDDt3F+jJKw36/aLMM1LkaFMCWnioTLRqd
         GQjJiBfrtPDmr8Ykw23ZCQP/hjK6TWNN7J1REmqERb7hz78qiJRUJtW3KCpWX+p/vTkG
         AoZvXNKsc5dgZjF56AhK2JWBdwOflWrogzzOVF6E6Y7W1enCxgTr3B25L3rt5ClLGMQd
         yELw==
X-Gm-Message-State: APuU4Z9f9EFAKAd2SfZGnyu+3+q5W7NCcSxF6DurWbWrRkFXpKpNsYVI
	E65Wr0LctwYQhdQG//jCp4ThvHrtFXLIh/BqOY8tIraTMamYJVrpA2WoUEeW/wG/Z7tH6i8EXd4
	JJS3AgIIKh/0VN2CB/AgiuC3h3oOO2XFKd3warRhIjHhfar1q80vs3BrQp0JDlPsvMy1L9ZTId4
	L2e/UA1Bl0nzSzMHud9AVMOA==
X-Gm-Gg: AZFdTZdPftbAexy7qn4Mbfe3Vtm9TMUKIPt00vYBKuoSka2nw3/zmm7ILz72f6QqrTi
	GFLWF+w50xDwnN7UqHxRloXSu0kNKR6zlqGEdNKovgFuvkST6vlTFiNAvH5B88RWtYdRsW94kyp
	QRk7IM4N3fAl+0xd3rMesI2j2YL62Kl/zcCvfPlMSP3J1QxE6mkpHT5wLWU5PGCSjqbv9Dl2v7h
	xrReKnG1X/092rPZMjxSUywu0P6Suo2OKojBz9yjOATRGH0CZBrkwuxUdPHqAWIwxCC9NSnPpoB
	w23EivPvszgTghML8+VovKWYr9R6qvkedxt6mDJ5TcRzkCwQ9FYUZZBizOjpZt76ySFpNcOBuiU
	wcg7t1+R/2MTlex+PCQ3R6pqoHPUtjsA52h/ll/6JWEmVdLIgFkzIx7SjirFFVf9l0jIb0Lyvx6
	4fieXH
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr31393604eec.0.1796107461531;
        Mon, 30 Nov 2026 22:44:21 -0800 (PST)
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr31393593eec.0.1796107460870;
        Mon, 30 Nov 2026 22:44:20 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:20 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 07/45] wvstreams, wvdial: Build with gcc
Date: Tue,  1 Dec 2026 12:13:23 +0530
Message-ID: <20261201064402.3934788-7-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cc6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Qx_fkOch_2BZFtNBI6sA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: fSSza7lmhEfxUSDpnGU-xMLEhEDJNqg0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7eYf4b0XRpIE
 DXfaJPwXeMuwaYI8hsHKhCZFnUCg1xLfJRA6fkrRzBknURaODLWCgCOVKBm2oRbXCK6bqUl2MmC
 Aih50v1XOD97RTrYHzSJvkmUylTlhcM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXyqvPZdBcXMfp
 6X5bz/LN8DwrRTYqxfvRHAvgCZu1z2ik940JQF2oY4tGMWCqY97+Qix2xhIpPsoYjt+P2LMngTC
 GS8nDBBG26t5yJOpUahDBO/GpdYUcwgbiBVQNjaLIVhCJxAu8GAb9rmCSNEtiNLT9XxmnwVo4Ue
 Mc0psjQjKU4Wj9FQmH4qmB+7e7hmosCaOz96C1FTG29OkJPGelr7kYBnD4SjwT4UHAYoN+u109W
 TedNyoN6JjzbpAr9nYm8XYpAPija42BIw5XZ4rd94abFf+w2/vTj6lxEnZjqrqeYUaEkwzuGvF1
 N5O368Ry/KUcnHPQRWz14m8IeOWErVyDHZ12kSGnGDBZVazb30vFia7R0U3PppOhgDgZaf7YjI2
 aZajQ8SURU9BOe31XjXL+ciruTelHMTIxhBdB0g9yzBqMj/jkQ70433WXOKwgPtZL2+UAznV4M8
 5VYX1bUO4wIG4Stbk3A==
X-Proofpoint-ORIG-GUID: fSSza7lmhEfxUSDpnGU-xMLEhEDJNqg0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133701
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

wvstreams relies on C++ that clang rejects, e.g. access to private and
incomplete nested classes, and so do its headers that wvdial includes.
Upstream is no longer maintained, so build both with gcc when clang is
the default toolchain.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit de2ffb29acd17d97433ff493e81abf390fb01599)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb     | 3 +++
 meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb b/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
index 165872e2b1..5d07ec8c3b 100644
--- a/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
+++ b/meta-oe/recipes-connectivity/wvdial/wvdial_1.61.bb
@@ -6,6 +6,9 @@ LIC_FILES_CHKSUM = "file://COPYING.LIB;md5=55ca817ccb7d5b5b66355690e9abc605"
 
 inherit pkgconfig
 
+# wvstreams headers rely on C++ that clang rejects
+TOOLCHAIN = "gcc"
+
 DEPENDS = "wvstreams"
 RDEPENDS:${PN} = "ppp"
 
diff --git a/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb b/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
index 4bb4c11d6f..43a6ac0a18 100644
--- a/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
+++ b/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
@@ -35,6 +35,9 @@ COMPATIBLE_HOST:libc-musl = "null"
 
 inherit autotools-brokensep pkgconfig
 
+# Relies on C++ that clang rejects
+TOOLCHAIN = "gcc"
+
 TARGET_CFLAGS:append = " -fno-tree-dce -fno-optimize-sibling-calls"
 
 LDFLAGS:append = " -Wl,-rpath-link,${CROSS_DIR}/${TARGET_SYS}/lib"
-- 
2.55.0

