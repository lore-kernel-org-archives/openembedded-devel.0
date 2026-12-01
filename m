Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5877.1796107497069551541
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=mhekK45a;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=LdorzsGe;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xYgp4156642
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dS1NHvoNSuL
	jg15OXm77k26mtd03eoKs4XEf1qnD4To=; b=mhekK45aBkpV6l3rM96XuaC2vOG
	KrIjg5WyjSGonGp25ouChziVSQTrLLhKgmniB5MuOSwnqbO6U33rVZyHG/dn9kAt
	p1biuNumVu92MiCmdas9Q5iBB7LRIBmGOKJoUreQRfXhB5OxYNnlMOEc6uQcom+2
	JW3KLyvhxtZwkZ/vMBNUwXJ7McoTjBF+wzKcfEzUk2TKaYsPEvc5Ufflx6wiCVL5
	1iHpGCpno0M2QjBDD9ZYr3O60VzdUS61jowdLP0vDMPXp0S9XY+UKQGFPvmZWayw
	aoDhegUo6SKWw7CIAL77c6Qe8Y/cYjKz9AhLAVxEvFXBERELOciYRJdkXSw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0jjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13347330eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107496; x=1796712296; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dS1NHvoNSuLjg15OXm77k26mtd03eoKs4XEf1qnD4To=;
        b=LdorzsGeJuxUujpD7yYpCF3yCnNT8K+fNgv1k4XFo8LX4sdmG189BH9FeDFxua6QUL
         LCovS16fKXplbIeUf/5UQcH7u3KVUJAn5y4kl3o2Ev0tBI3hPpIYGLJkWX+1uYUHgC9Z
         h5SgREKyo3YuMBXUhFmkkMfYbfFI6auAFl6816PJkFTbJ0F0pqG8OXncUwrViRUKMSUf
         5mGvmEhsPq4E1RgF9lU36ay/hayqhIzMOWm+MSr6pfheyX2DZSNspqc9vs4RPolVQS/S
         X93sXrODEuv+Y8F+eowtsksV0aKtYqLxP99dA+K6u3u6O/XMK2+k9MqwuHxI2xpi2VlX
         DD4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107496; x=1796712296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dS1NHvoNSuLjg15OXm77k26mtd03eoKs4XEf1qnD4To=;
        b=2ehm//uFUmxA/sE3a2rudFUPzjfZCuc+zJwsEr4vCi4sBCKUKOPfZCQKYPfjTnwlzk
         uE7U/dEcq+CqWRk3yS/4CUvLykMOWdt4HxUG7elzoBCcjzui2Dv0OquRJG/f0YZNI1Zc
         rHFw60OZwayEONnltabDajm5zDIMAdO3Q5Mi3UriSMN+tArYpLPGokLrWsawBKLq9eOn
         JqOTxu21mBlfhP4Krx0jVzmmdK/RfWSoFgn1iA6w36ISk/ufOL0bA5YijTP3LviLp3C+
         Rb/cByazwT3rT113ZiVk5qCTDXFv6gYkNw5OmBnUMa2QE5zUYTFelZLa1r8iMs0kfqMi
         CM4w==
X-Gm-Message-State: APuU4Z/zH3r4WuAiLHbOYJXSwdvfRPO70oTpSwL0I1ZqCYyHxXZhn7O8
	rm4pkCS3l/thV/3bDfldjT1VrikF1j8RNooFNN7DMTy4JXJlhD5f1NtyQ4uWVv2nPXpnw4pv+pC
	PhJY0o5Zp2CeMQKGs6utHzpQ0ijaGakXAGEsQ3HoKbVdSFjHq1OwYXxQtilo7yp+1lPQKNyovvL
	O4PotwibwD2+4uDVdLGmuu9g==
X-Gm-Gg: AZFdTZeAqXPp9dXQoyaZw5aJK5ggFel4A4KilC32KiAPu0+nDY/eFr2OP0IkXhaAlOV
	lX4MkdM6aZUPF2s0afQlk1vzel3fYkUGV7XhyGwetjb+BH/GTiE2444+pMkAkR5fqzS5WCENc48
	4p7Mw7tng9HyUmjRJeoxJI1UPDR93vbM4dzfWUULJh2KB3mKp7veszjw3tbzYliioF92vfkoznK
	C4nPERqkD2ev+AEwIgsT9O7dl+DB86VxrMhGEu76K7vyAgcNv7lChFCoifOZBvzekE/y8vgwnvH
	i1DHNTZLnl2cCRTViC04CSkr2dSL5dhy5+TAHLw7h3a6M8t5g1nZQnvC6DY2LqY9PHXG1a7DKzb
	trVfEdeeZHXc0otkgpBBnOhvXQstL8GfFlp4Wk58cziDQIWTe/ygkT/k4BCY25aucbByyp5X6JH
	mGH1mu
X-Received: by 2002:a05:693c:600a:b0:37b:4a2b:81a with SMTP id 5a478bee46e88-3863f13587fmr34674978eec.4.1796107495898;
        Mon, 30 Nov 2026 22:44:55 -0800 (PST)
X-Received: by 2002:a05:693c:600a:b0:37b:4a2b:81a with SMTP id 5a478bee46e88-3863f13587fmr34674962eec.4.1796107495393;
        Mon, 30 Nov 2026 22:44:55 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.54
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:55 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-python][PATCH 27/45] python3-cloudpickle: Upgrade 3.1.2 -> 3.1.3
Date: Tue,  1 Dec 2026 12:13:43 +0530
Message-ID: <20261201064402.3934788-27-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX19xHLoFe8198
 y0GfEV/L2XHo/3bg2PT43W7dib5M1vlZ2YIoKPUl3m5JVMvwRJXSu4O6gmj8vX1Rv6TFL0cBwcm
 0SAnsogU3rFRq0eIKwhTTO6fdK95QGFHQGnEFJVIq7KNymqRAp83jmZ+h/AJLu6STyabDELb5U1
 rkhfS5aZrcO4S/HdSDGyPFdutXGU11IFrbTb3dwKvHgGO9qDl7PJOvokEyo7/sOSOAUYP1oQ/wS
 Ty2qysiZYaXFFt+HA3KIKMrqxcTHRAbia5R8Z4H1xgOGkvXXFt1iwbrXAhZ1UVZCuBk5wQyzT8x
 lyBCWgcurPYbv7MDpaEk6GNiVNydk5/+YhIHRAo+ULosgOTrDz2beBkUV1KxjU1e4+dFp4MTBnr
 9DgigZEy4TAugNySX6fSElpSCtgzpYa1rElggDWlitRjHUB6UjSDmaAwJJ55XaeEP+PRnwHodws
 IpOeIPd6qKD5Ht4gVbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfXwvWzNuQvHLMq
 jTP7T6xnbRvaao/YtU34Zo95ekyj1yNbueKQWA14FE8RozOHnChNKuxwzvKFzxKHCHPmOuZPWFA
 gpWycP+T7AJ+S9Jxr5v4rZH1BXRP+bQ=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e6ce8 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8
 a=k-42gJp3AAAA:8 a=EUspDBNiAAAA:8 a=HrsB4mXPO-HnnRCHLVoA:9
 a=scEy_gLbYbu1JhEsrz4S:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: JiUCKTCp10ZQWITAJ0MZwkUwPBXAnweI
X-Proofpoint-GUID: JiUCKTCp10ZQWITAJ0MZwkUwPBXAnweI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133721
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 3.1.3:

- Make pickling of functions depending on globals in notebook more
  deterministic
- Use PEP 621 metadata to fix building with flit-core >= 4
- Account for removed opcode in Python 3.16

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 37cf4460c1b954753a5343fb37046cf1591a32c0)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...ython3-cloudpickle_3.1.2.bb => python3-cloudpickle_3.1.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cloudpickle_3.1.2.bb => python3-cloudpickle_3.1.3.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-cloudpickle_3.1.2.bb b/meta-python/recipes-devtools/python/python3-cloudpickle_3.1.3.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-cloudpickle_3.1.2.bb
rename to meta-python/recipes-devtools/python/python3-cloudpickle_3.1.3.bb
index 9c285bf80c..21a6a87d9f 100644
--- a/meta-python/recipes-devtools/python/python3-cloudpickle_3.1.2.bb
+++ b/meta-python/recipes-devtools/python/python3-cloudpickle_3.1.3.bb
@@ -10,6 +10,6 @@ HOMEPAGE = "https://github.com/cloudpipe/cloudpickle"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b4d59aa5e2cc777722aac17841237931"
 
-SRC_URI[sha256sum] = "7fda9eb655c9c230dab534f1983763de5835249750e85fbcef43aaa30a9a2414"
+SRC_URI[sha256sum] = "cbe9fde14429a5db009ea05ce94e5182cf998c97b96918d50c10f73f9c2f4f33"
 
 inherit pypi python_flit_core
-- 
2.55.0

