Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71921.1797931775513699327
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=An29tG84;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=cBQkRxBL;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BBwE3022129
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B5gWV7vB4nB
	MeLAm2ALesM/MyNsqhO6jtxdoSmJuScU=; b=An29tG84Ozr5/CDJUKJYl/y1Qhs
	LR5pIWZKFAXsYJjSSv6/7DluMY/rVKRwnKZ7ZAuNmjDoAjFROn7ab28EalR6rv3y
	yxfHjUcKORcRTfOSyNrOcKY7QcTMTOGgOTqPC5MNrRxXHCzLgev+mfBBsTKWIP8G
	jHaSohuYqc7yT3/vicy1+RjolUkBACqnuDXe9dcg6RABZ2l+3jjYGEjQrcZwEa3Q
	R0NPgM52ZO2AnXmY9Xu9+igPa7roPIATW3yXfcO7wokOtPzbKxYBQIZWog7ezSkj
	PXfpr0UwwDikYwyQ5tce1UlEzwmi0M2I+zI5xYDWwiJt/O63B5N2OYkjC2w==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj2992k5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:34 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0e191so364683c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931774; x=1798536574; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B5gWV7vB4nBMeLAm2ALesM/MyNsqhO6jtxdoSmJuScU=;
        b=cBQkRxBL0AUN1h+D0piMMo3KYYiGbI53PUXezshJ6htZinOw5r3lLA/646AP/5tBIg
         33ky2Uq2SM+5f2d/4WalZh/oeHABJ8oMKnGYgvwX3ELG7K5GfNIE9bnPT9DgGtT08LdE
         DSaKNvmUGRCw3zHzZ5QHsUywV9HAs7LS/HuMetWOggWyrVBtS977ZALp/DZHWBU7gif9
         Ld3M+5/6cAhVPlxExpQkGZJ9yWwhJZtkqJh2gQ6eHtEu4u7R9qlHLYoyGjYPpaOCsQyG
         UGSfl4Emv7nT8nUbURuUYBlWFxrVAluMOmIroh0aLVMZ62dywfBqFUVwXEhjmjK9d+59
         hyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931774; x=1798536574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=B5gWV7vB4nBMeLAm2ALesM/MyNsqhO6jtxdoSmJuScU=;
        b=13JqVvVMJdBtLFLKfKmZQLsYV2IXIc+6114Ij6k0jIpJGxSY0b7tO40qNBMTUcML4V
         MUkCKVHFgkvELIL7bzeNNlnqanLmy2l/mTyfKWoGa56HkEGop5UgjxltDVTHzOjfbCmC
         /4J6kfm6GauoGOSJtXzOgHg9tG5Mz3Le7xrqb49KS4AuwYiuLhTo7KoMgE9C3f6kl6aP
         INh9bF1A4QokiKBlL3LNKhOz10XdB0XVLLeyeZSJypjLzAtKeesI6yzDp/Ijqo1S+Fln
         Xs5EhtlE3S8jFryepsHfLIQpOmv0G8Jpked6IgQrmtrQhtJAPqmqg3/ltaqVkj5PD/xQ
         dHQg==
X-Gm-Message-State: AB4q+uFLG2//HaqqG44XDLzMuv2P85pxwl+mvdaBJ64Exzz6Fhq9TnME
	M3eDMqVKJObpRmIU0KdbneHIdAN6soYBc1fwDsX4YFHseMogdDK47ZaFx2R0vRvyVT1IBGO1ayV
	/64jDdSIzLkxF6z6MBkV23Wv9RDT7TQHp+JK1ZF5IYK90J4pLxNBB/oYMgcbF5qz4YEmuX/Wcqw
	rU9xs1OrbdhE31h7gf3vqi6g==
X-Gm-Gg: AZFdTZf1vFnwJ0OQFPhM5qml84H3zJx8hSyX3ZazOTvj5LLL5vzumeQhzo/0TvYDcWU
	5x+FyE9BoWR49LX8tosH5m41ukj63u6LKYjUa9f3Qi44i5eHaIiOp/7CsJZy0GNm5U/3NmUp3Dn
	SP+gQiWWQLOXNUV4fHeFCNTGPa4HMNeqp5KvekbBt7QAfPiO8lFYsCTQYKAx73qvVG9MJ5qeDKc
	nAKJDmdOQiCCN08iKBEZzlirb1C3DdPSWEjpNz9wakxQz4KUF2Xz5JV7EHJIp0z7Zy3MNHqdxEh
	ri7M4/pAsc2QsXtUWE7z0P/ZOegi/omgOhRHNc8vsbxreAFevkawrpWNJi6hX1iK/e3CG5GRzik
	7KbQCVz3E6eEVali3PEqq0C8aIKqngPq+e52EXYr5rs42Ss9G5gptJN0bGJoUSc0HvuIN8/pzmm
	+f7/grQ4waMx/ajg4=
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr1269141c88.16.1797931773414;
        Tue, 22 Dec 2026 01:29:33 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr1269121c88.16.1797931772654;
        Tue, 22 Dec 2026 01:29:32 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.31
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:32 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 24/56] mbedtls: upgrade 3.6.7 -> 3.6.8
Date: Tue, 22 Dec 2026 14:58:20 +0530
Message-ID: <20261222092853.1254691-24-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8NRHKVbFvh3b
 hzqBjTS3rtXTvK1LSr375jQkdzUm+8d+gQWBl14jbT9JKipE8Y/ke1Q91ZRDNxOFRWD0F60/mSx
 ODmzMCG0YjEQQK4FhlL90yGXfv7bIs0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXwX/rvvALXxQw
 uEZjVYwndekubfnYWEW6ZWq5PX4gfFjvLNC7BSMgR4sjYYyaRommMiW/jfdIE4aggVEa9EYYx0a
 xRPXSh5MCsazvn5hn0xnGBISgIgXKkkZgwiyO/9bg/WYSyhugpg6B6Osm3ghUwquM+B/IMLoVPA
 UzvcPHg/uaD2HTW1yXrtnhntzFi3mb5SRjHn8C/mpCQIXdJ1EQz435j6sbfMRsROMUH5ELD+ucO
 aiXOKak30C1Fug7pKSo2FZc/uK5IdZrMriKDqalOHqJElxaTo3QflOZMnhNf1MqXcMhE/mOezVl
 7x3G6YsxT36j8jyEqjuZNPr5GNH33ZdxRaGIdjbFTQHcYLI0u6ZfI3t0DJl+WVCq/H1VeCydMGC
 7JbDv1e7KP7Qg084uhApAY8hiSL19l6Mm1Yh3SG9nJwlzBZIaAT3WebIBAORWDiYeLIXhUQ3txN
 PthJ+a2UD/YaMWXgwoA==
X-Proofpoint-ORIG-GUID: Iq8XG7m3F4lncs9TQY270vJUI9kwD4hd
X-Proofpoint-GUID: Iq8XG7m3F4lncs9TQY270vJUI9kwD4hd
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a42fe cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=JT-YlWeORAsjurBzJUQA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134820
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix and security release of the 3.6 LTS branch.

- Security fixes: CVE-2026-50582 CVE-2026-90469 CVE-2026-90470
  CVE-2026-90475 CVE-2026-93776 CVE-2026-93777 CVE-2026-93831
  CVE-2026-93833 CVE-2026-93835 CVE-2026-93842 CVE-2026-93843
  CVE-2026-93844 CVE-2026-93845 CVE-2026-115488 CVE-2026-115489
  CVE-2026-115490 CVE-2026-115491 CVE-2026-115493 CVE-2026-116375
  CVE-2026-116462 (TLS 1.2/1.3 session resumption and SNI client
  authentication bypasses, renegotiation memory disclosure and
  use-after-free, X.509 name handling, Spectre-PHT side channels).
- Use getrandom() for PSA crypto initialization on Linux.
- New CMake options MBEDTLS_CONFIG_BASE_FILE/NAME/SET/UNSET.
- Fix wrong MD5/SHA-1/SHA-256/RIPEMD-160 digests for inputs of 4 GiB
  or more in one call, and revert the RSA keygen hardening from 3.6.7
  that caused a performance regression.
- PEM decryption is documented as deprecated.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 86af102fee4ebc49adc6250586822e4b4cea05a4)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../mbedtls/{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.7.bb => mbedtls_3.6.8.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
rename to meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
index 62ba3d14c0..36c96fe3ff 100644
--- a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
+++ b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
@@ -27,7 +27,7 @@ SRC_URI = "gitsm://github.com/Mbed-TLS/mbedtls.git;protocol=https;branch=mbedtls
            file://run-ptest \
            "
 
-SRCREV = "068ff080b369adfac81509f9b57b2afabaf82dc5"
+SRCREV = "82e69999f91126589a28b70dd75b69fbcabe2711"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
-- 
2.55.0

