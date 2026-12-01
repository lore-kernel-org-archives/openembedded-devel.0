Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5864.1796107474555279398
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=P7Vkq5UL;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=MUxfgotJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LZqR1946840
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eSbj0NiaeSh
	d7pyyiZuNAiSaEEJs/wE0MqmctkQmoXk=; b=P7Vkq5ULjU1qkyT1VXPTdUe+lcn
	aFnUvd0/ET7TpL8rqtuXmCEpwo8yWbEHT2f784EGqmTWZa9dTxkyh3v1h1D+U7Ro
	hGHcVIzEH1fxBqErL8B9VZqydRPuzADCUUuPKHGp0/usD5npAnP9Bg/82/tDqVlB
	4HCmnRaqplG2kMslzThuDu63Pe+pCpJZoydOCIZORz/RrSQn82O3JSV6+xi1xlKm
	M2C/KLHi3J/XtdX+rls600rB5ZSYoqUAyTvkXZji32RPVm1n0kFPAGAUSvuuuFL6
	QJk8KsdCNoeWGejAamXl+86d7cEN5erpsCZflPKeCTtbL/7jC8wnfB9+6oQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:33 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12378405eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107472; x=1796712272; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eSbj0NiaeShd7pyyiZuNAiSaEEJs/wE0MqmctkQmoXk=;
        b=MUxfgotJVZwszGhtag3yyipm82JqOvXiDgxVcA2hF8K7/zIMZpSaKxQ22kjrLbknIg
         ezMVfTiY9uF1opyT1lURSaH9yzwz1pmHWFPpd8svfP0mdw5loH0l2BTTwe02GF1U0+KM
         LX+TKPCvpE39VvmsnHxIzy/CuPUcrlCgjsnJAWJIttMEw8YAI1Wk0DHCFlHw6/3Uza+J
         KLm4xNvdFQpme4fjNvHGI3XdIbWzO0p2p/v3+o0KcM90NSrl27S2Ps/CV9Tfsx/lvB+r
         Wp31hsAYkGpmQoZOxLr/4ms3kc8XxeoqDfXAYqUx9HCaANhqn6pSaGvtVpcB/krcfFYd
         iEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107472; x=1796712272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eSbj0NiaeShd7pyyiZuNAiSaEEJs/wE0MqmctkQmoXk=;
        b=DPG/mz0l4+DRdCmMOPyIAox2EEEgZ/f0q7ZIKWEDGayKb4L5JbJx9jWGqkijdwU5fK
         teT4RlDYt59vSXc3sI3PZpusSa8LCvfAwd/PbkM26EROKVDkln9TM/dyyuYYZuBDrK9t
         W/bBlQawdXBCFUU/lFy5svsmBHDu1tMdd9Q5xFEm8SlJXNydt6lly6unZ3qqKJKqiRQR
         x3QUFD+6E7nNFcAKhMap/B1S8bgvHubhZBZAD8rka4c2cLC1wSEsAKZGLT+L5AfNb35o
         ThWH8FWvU3/Or3J6nek+K8vxuRmDLthJGG1TP1GGrxPczJLDbkstgXItYaYdd6lYsxo3
         C4yw==
X-Gm-Message-State: APuU4Z8jCtf+UbSZ0zVXp7Yh5TERF/4vOmGnZ3z3PjX8nMNc+vNajxle
	gvoK8kOCoF8essbBx+2rI6vk+OABPjJsv2rNRisilDUGssbZo9rGPkcKyXy9vyO/EosbaHiDhha
	VCytm4g63w5HQ3GjU2dtFFkp4B3t1PxEQkNZL7NWt0qtw4VmMNlbxJNTvee+T2M2YCjbPWN7e6A
	RdPvawjr7hJL8GZv6X/T/FFg==
X-Gm-Gg: AZFdTZfuocC2FfE4IRs6bjw7pNT+cO7xLPoiucQ4TzpbPpdD7WiMsPARTzEnxcfsyyM
	GCrjYw761LAfcPzWgFQvXWDCIzGCYaK94inY/zKU/rdw8BOmPBq4oqHBuEL3YIey22j6R3Re24a
	v6lPtJTCzd1hvmZ9vaXltmSawBSeL7a6tVVjTZzTNTMXwA9o10OGoC+VMoYnxdBfsd6g+icZ57Z
	hOGPS0GIaTFQaqQyq3tvupSj9dEeH0dj5uAZKUM4Tm+4ijmCfMf0HTTexfeGuFEUMfa+YSWToLA
	FoIzG09up1oj/MwO1xv8FLIDv6tL6e0PrLWD54pLyXIDX5KOQ3bgpIkbL7xhruXPbbJVBpSGcaJ
	tBvIZtyPG/f+H4XeyQ3LPOBmZpAnLwNrxnmXPcXNGgM2s3lhR9pP2R2/Pe0uggHn47VRppgGu/Y
	1t+gj7
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr24167065eec.2.1796107472139;
        Mon, 30 Nov 2026 22:44:32 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr24167044eec.2.1796107471637;
        Mon, 30 Nov 2026 22:44:31 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:31 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 13/45] python3-freezegun: Add missing zoneinfo ptest dependency
Date: Tue,  1 Dec 2026 12:13:29 +0530
Message-ID: <20261201064402.3934788-13-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cd1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=sptLwDHOXUekMC1o3UQA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: RuH4Kntch03lez-Yqni4j2z9N4CwxNny
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6zHu/8chDLUz
 XdKVJSoVaWJEglPv7Pt/wNP/09QtrzjIGZaJuxVUwgjNV9GI2acsfkJUpqWZ5qOTpyOJ/XtnYH9
 oN5RJtgwwy9SsqKsXLs2yGzNNYNvegs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXyZ1t5Ne0Kz9f
 esmoFEZcOvzwoukpvHmQkmilSpwVn1EhPyg46WYi0K0BYoDSn6+kG6Ekpk9xsFgaq+z89pPHnFv
 aXswsHUwgQYpR/ZUm/FND6/2KKsszPx1i/FQpxM/S6JRRrnQ9KSYglbhplSx5NkZVBzVT4bQGqV
 lr3v3HgbzF55YTgU/r682t9n8mufXnPw7/Ek+12hzyHCjHyN7OItbpj/TKWOcQ58rllrQoe7quF
 z25OE24YmPx1i48Sd/2jdccy7mNxbht92mPpm5YQQJ8QoUWDgl8buBWyK+BYdMBwgbxfyaKhYHr
 ZEw7KGS+9bnQZ6vv66pKhfOzhtvuUjFv/PhFWZe55mRsR5yYgQNa9A2+FF4WiwLqpXYhKLHLnIX
 LuAp/0bGwBNgaSx5QQ3pzGPiepqBNGsIUp8ywyDQaFk8FcNkTj8+XBNuKo8WsmRga1iQ+Q566/T
 +yiVXCsgQ+vHEB1jWsw==
X-Proofpoint-ORIG-GUID: RuH4Kntch03lez-Yqni4j2z9N4CwxNny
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133707
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

All test modules import zoneinfo, so pytest aborts collection with
"ModuleNotFoundError: No module named 'zoneinfo'" and no test runs.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d941cf8d00f334fdca5555a339efce531196b5f0)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-freezegun_1.5.5.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-freezegun_1.5.5.bb b/meta-python/recipes-devtools/python/python3-freezegun_1.5.5.bb
index 878d438070..bbfb25069a 100644
--- a/meta-python/recipes-devtools/python/python3-freezegun_1.5.5.bb
+++ b/meta-python/recipes-devtools/python/python3-freezegun_1.5.5.bb
@@ -9,6 +9,7 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 RDEPENDS:${PN}-ptest += " \
         python3-sqlite3 \
+        python3-zoneinfo \
 "
 
 RDEPENDS:${PN} = "\
-- 
2.55.0

