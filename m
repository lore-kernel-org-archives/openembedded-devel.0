Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71291.1797931795091180797
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Ztyss1lt;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Vjabqpx7;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBCp3962742
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h4shRXHoWkd
	2XfMKUUBfou7MF5W1sbnTTr1D4HtQuGI=; b=Ztyss1ltKoqIzgrHyueKjVU8X26
	ize1DYXHyjxYHP+9IDS4hsHybhUmeLA8fLACUbNFzI/qhqRepwqsO5VIcRT5PmUc
	z2cnrcIobQOd2R4Oja/HjOgm5Pnc3mo4v9yU31EZUxvtfP8zT+zAu/f+4cOEt4LT
	p03g5Ca7X4NKW+nC9NLlpiJw4Ji/pqG24nLzN+YPxE1w6/TH7iyFVtllctTHroZ1
	My0grwqnxwFuPUCEtxVSPw/jey2pBj/7ptF/fnfKT5w3FLooXNPUANi64ei1i+5o
	jZBN93JY5hnoe5f0TTf2SeiYuKKClb/OTBkHPiI5FcSkLSfX3vLxhTvV3Eg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tgn5q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:54 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b620482f57so529628c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931794; x=1798536594; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h4shRXHoWkd2XfMKUUBfou7MF5W1sbnTTr1D4HtQuGI=;
        b=Vjabqpx79Glxk+YY2dTitcyS5bxMz7RuG8LcXVmklaTHHHz2B7l+4n+Y3alDXzHjfL
         IbQCajzp5xPnTX+4xhcNa35M3cIuY4AgKTWAvAOCo9m8hyxikfBNg3AcSAbd7g7DnTwR
         N3l4QwB/NCy5Q1dsa93ra5G3iBTGbcuJV8TcXQGHq4tac2ucLv7h14PtVXHMIh1oShbT
         K/7I8mSuMLUSSdK8a+lyfV08XH9G4qMwiLYE5poE1q334g7q7yFRCYZoCrFVuJsr7eK7
         rxF3uBvXxFs2ecP3tJ6cnD8TxGfWt+wwM1shd1r6z/VubmEE/GZvui9ZUsauRiolEQRz
         7I6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931794; x=1798536594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h4shRXHoWkd2XfMKUUBfou7MF5W1sbnTTr1D4HtQuGI=;
        b=GWPPSQFBbBCsowO+pNKQS5Ex2siU8nIqeKCzyGXSVpDED9c0cJRxQDNneZSpu5MbZn
         pr+H0JOQ/v1QygP1KIz8lPSJb1kdpAO7MCIU2uSbPJooh+DKvhfdgNx7LejnVMnQaScr
         eA8lKJm2YkKU6FpFPG1bmfQtqwBmDp8S5zX7x5ohJrV2ndFris1EwEYOwRPEE5yD7pSe
         vwae6etOKHfP4g9BG59Oq/1bW0yJJfcPMIonZqOst4pC1l/wv+7VDHkVR9in75g6VBkY
         OzsZ6BIpK7nMnb7+jv3LkUvOyrjmFb8tbmEswX9IP9GbauOnXXeXvbzJmPln+LqVtCTf
         P+LA==
X-Gm-Message-State: AB4q+uEf3P504nXduGJf9K0cULZslnvmREklBAhR5Fd3xMTjt7FefFbY
	M7SxnKWyt5Qrpga7hsCowOGInZi8vcwAlMQ7GXeJ+q8voo3peC4ovpkuCNTat1/7m2CKUNZVL72
	XQ46pw+ZFSd04BFqIz++bOr7y+PMDu0wFlWA7TYvAkMNaWoA2bnG1cjPYEfLFv+hX4Z/+Zu55Bj
	OXdDOVnbiqr4UZQgwCzfVhsw==
X-Gm-Gg: AZFdTZcoYOX499E6GlXPsxXELhpXkxNbMCxu35QXr6xRu14cxJRsrydB7W5t0nKMekG
	U1LdKc195itBLzSXECc2F6prv83AdpBiybwzE3g6fflwxaheKwcviJ/CJWf4vDVEExrQaYpD3fL
	BGbQQU8m9nLxfbkov8xJw28kuqvozCwL6lOBQ2WcOJcJaPAWiEtlJ4QnEG9lWnayr3A69RKU2G/
	6EPXSRuzCLhw60ZAGXtpjNQfYQ1BiMGwfiS8gemjIVj7RgSCuWDw9wsPYoJz8pwy2z4kooLMpCv
	yfLjT+T4plKYcdkMk01l1RorkuVB18FJimonNidr8ks2+aRWrTbN8ikCJCxlwoeok1hJjr3skKl
	s5Qekj2w8QPvK81F3G1WUsJI83BF1TYnRbzTEnMb3ppxud/8EmYyHNA5QPhTRMGtPEN8SwEfo4N
	A3A2sOabDU21agbT4=
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr1273280c88.10.1797931793857;
        Tue, 22 Dec 2026 01:29:53 -0800 (PST)
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr1273258c88.10.1797931793252;
        Tue, 22 Dec 2026 01:29:53 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:53 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 38/56] python3-pyhsslms: Upgrade 2.0.0 -> 2.0.1
Date: Tue, 22 Dec 2026 14:58:34 +0530
Message-ID: <20261222092853.1254691-38-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX0XslhKI8VcI8
 QPvrd2DeEets7kM4Db+hz1TO3Smx/2W+nVNn9HNyFXv7NB3rMn7/+x70d3xQTNZKP79nx/wkz6Y
 5Dej8Fy2yhdASyS2YdWDuOFQPVRR0Zo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXxi/eNlYtOVOH
 Tz1z+MbJWGgRSTMcop0jx8UHJ6EwXCwhCjLcuHFR+LaDibc/nYizuo0kCezLLNLjlnGBLsnMGqm
 prJ3Fcc0f+ZWAfhjDrr8K91PUaGySp6GEL+Jd/i0A9olDbOCuded1LtnKaWJ8Lp9f2fnErjWGyz
 kIKu0LStRCMDZm3Tmeq1Hzqlmg0k1DML0KChin1w+tm81nrESnWu38WTaI6cXQ1k2kYIyuuLF7b
 /Him0BgLt4huFG+WOLwAhKLcrZvCG4KFYukFvzEhiQCKr7pnLZVm7FB4AqKzCV9Up+eG/m4JdTV
 EC+62Rcpel5YFUAt/XVzvVzrxfB8ww/jnBPwVIj5AegMhqzL8uHff1jyUo42Eb3If/sabzcsB4G
 PfrsJ/Go5EzLiluxavpTRTuCvK5X93IyJjMgQndy1maTnK66if8G2eNo159Kk/qJVomDiu4sLPj
 m+gxYsrGTHtSBpfVDAw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a4312 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=CckQENj0AAAA:8 a=NEAV23lmAAAA:8 a=2B74bcu-A-BkcQ661ugA:9
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: fnC0CTQTyUFPg3AoqCC6rRzar0tv5a8k
X-Proofpoint-ORIG-GUID: fnC0CTQTyUFPg3AoqCC6rRzar0tv5a8k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134834
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

LMS verification checks the LM-OTS typecode and requires an exact
public key length, and HssSignature.deserialize() raises on bad lengths
instead of ignoring them. Python 2.7 support is dropped.

Fetch by tag and fix the git:/// URL typo in SRC_URI.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ff30b72f710ae641f807d8849a52b40236d03dc1)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pyhsslms_2.0.0.bb => python3-pyhsslms_2.0.1.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb b/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb
rename to meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
index 58f571be3f..28bea6504e 100644
--- a/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyhsslms_2.0.1.bb
@@ -7,8 +7,8 @@ inherit python_setuptools_build_meta
 
 # Maintainer refused to upload source to pypi.org, but said he would in a
 # future release. In the meantime, do github
-SRC_URI = "git:///github.com/russhousley/pyhsslms.git;branch=master;protocol=https"
-SRCREV = "c798728deed6d3f681c9e6bfd7fe8a6705f5638b"
+SRC_URI = "git://github.com/russhousley/pyhsslms.git;branch=master;protocol=https;tag=${PV}"
+SRCREV = "893404aea88cdbc96ec4b434e50d0921731a7118"
 
 
 RDEPENDS:${PN} += " \
-- 
2.55.0

