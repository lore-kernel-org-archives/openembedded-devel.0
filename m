Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5873.1796107503852946655
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OJB72uHD;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=a7lYPD0U;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xb824156786
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=25TZrk6TyAz
	+tZbsjhVIzIOphK9FKykiDC20xMqLrec=; b=OJB72uHD1WAYTN3bj4cU6Qnpcf+
	Zk/GTOdVWKj87EUOoHVB49beXIJqNny8TY4XFlXTlLdXyDlc8p6o6ZD32ZRfeOgN
	M2IiYKlZ0sAR1QJbs542nui0YKOgoKrQsYGeHcsLcps1QshBr4j9zv6tWnQFnQDW
	GsmSTmw9DBEU78F2qKdHplrMbA/C/nfPAzhSs0LLtfUyCjdfhiKDI5YiiYxNf5df
	HHpAghs6dwMEAsWKexsPS7eOVFl4KuEqnnViUbZIZDBPGVThVAjTsCVAUZ+0EY5B
	ZQAEmeZjBmvoFSeDcgEa9mIpHMNMXAZpkyeAWehkyGlqj6ixXBMiFAZj0ug==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0jk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13984555eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107503; x=1796712303; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=25TZrk6TyAz+tZbsjhVIzIOphK9FKykiDC20xMqLrec=;
        b=a7lYPD0Ugh8/GXz6y+bkuraXuQPLDhgaXJTmEECF04cuPT/DTUJ3Jrc0vK9G7Y8vu1
         /uXS9Ucdo51rq0etOzdrgdW/BCNFSwK91p0UypnS95TxXsc0PN8tabIH9Noz8LMiRrQD
         WfU3uGIgMl6KxC2M5WBR0DAO5ZZMtdDMxLiarKntgmrmRUz5YKvc2aHyeHgnpMaMvtnC
         3X84A5b2iW1ZwqvvVqAuFv0uNQt9ZCdRQnzHAoXTRXYH7s8KkisteGuKiYsDPVmdIPkF
         djmkg68xgk3vc5Jj5h2apv6+y2c0uApu5IpJxBTjs1mBhpBoPCSa0G+5cAoAyOa8121C
         PjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107503; x=1796712303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=25TZrk6TyAz+tZbsjhVIzIOphK9FKykiDC20xMqLrec=;
        b=IGAiC1q5vcT/hrAvLEWQL0P6/hRui07mL6tVdfliRPsDLIalOvxrlDfgCkPH2mELz2
         pmX15xi7k6HaSWTnihICKGbzNCCA3mHlJCclkbPZXRWbWyqYDj8f/IaZqp3Uh5NYiL9j
         hStaq7CJ9YshSbMRZETklRZFfPCifVvdr5CB5xRcvZDrLGy6liIyej4ufYEXaNtNXe6E
         SwteDqraA0ZDmyuxTzhvcNwhT8bY/6R2+PVk8alLtnsBhJjgj4ck3fP9fcRgiCRiaJY+
         bPoPcJaJYNTZbKpfWPJazQ9hAFPH2joxkgAZTvhoTBEgnx4dixQDgwytoVgMdkinRjem
         R7Wg==
X-Gm-Message-State: APuU4Z9511wcicZ2JFYZHEvOnEEnWf/lgsOurMifA4fRg8Yeq0umNLru
	aYdfSa/ZFv/wiqTodQTQly+74t3n48CpLd9HyK4xJRFKcEHn4bagUgYNj0AIvzOWyhb3jGfrBje
	RaZYfIjni7t6DCB0fSwUE3y0IQu+eN7Gt4DvsN7M1B4cZidXmhBI1M4evoMKL1JqFWhHIiomkAo
	+0g0KHMhuoty1DmfBX2wL9HQ==
X-Gm-Gg: AZFdTZcVCSXv0EWJ/Qk887M0fvY6STNtXAx/1Ii4AjTNjk8Rn3uFjrGx4uY19gvrsUq
	DJSTCi8QD4La1tQXOuCMCKv1yGKw5yEfzBnemIS5KGlaTd6IjLiPK8YLwEDh6XOayX0KhN0EwRC
	EpLrQkG9mqZpkyoJi4ChvEzyKGXjVyDBSsJppI7rTWBOeNpTwQNUYeS7wSwj3ao2VgFNtHLMIFI
	BFHamDcSW8oasynqQP6+dKcqiCHY4b/bnvtx5QsjzApNOGbXTkAKzuwoeCmQMaUyRqUFDMnxzxw
	j942omr/r8YC1vV3CLZl8x9qVNzhgp1NaDzpj3n/Ai1bsdITL4Rcajt582y+2oF8XIOpRPNVuPS
	MJKNHH9jsOvjxbtilipQ7D0V0WD8PG31F7yFVRawiQ3AHvRn3Z3yPqZPHobBidqeC6s/mVjlZB4
	sl6xtG
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr21220576eec.13.1796107502535;
        Mon, 30 Nov 2026 22:45:02 -0800 (PST)
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr21220557eec.13.1796107501874;
        Mon, 30 Nov 2026 22:45:01 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:01 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 31/45] opengl-es-cts: upgrade 3.2.14.0 -> 3.2.14.1
Date: Tue,  1 Dec 2026 12:13:47 +0530
Message-ID: <20261201064402.3934788-31-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+pKOfKmT4X6N
 pZPa5NrZMocqHxysUGs6Vut+3ktLjADqz6gO6Zj76RrfF//AgL6wR0LEg+4aFiJ1GbRBNH+rqTC
 7TQF0zlfzGPBD7aiZDgWir1N2oTgooGawOXfZITpVqnblNbqeYTGUiUQGXNbVDKdg+dNwshcXMe
 hoJVa1MdGdV2dmTPZqlkeVKpL3EPfzr8bq+KFdqoRERrOzS8MVxhP5qqRGg75s8kRqTIl5veU53
 Tq8bUXg+pK3tpPa4twKI8g/ha2CSCD3pdkZPgisNyYtRTHIxD01qOm+wAoKxK7ihNsGXkHXvw+/
 TKV39qfvjbADHIpt20cBL6X5ldb5qIWiBhqF/pgUc4w+hpZQTzQTB/Y1R/2lKG89lZXltQx6YrE
 HOnvM8d4XyDvFSxpT/Uyy2IrpRCw8Qiut20T/KvwVBvIDvw/yjo4JuB+aZDfL54fYtA1ap42cPp
 XwkKzcp+DgmQzoQMEoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX11bRDTGgl6Mh
 nt/ZkYV3pRhu0XRKZbuEHLZLw5PCJCQio9tMCfygdlOkPHrb6duHwejEjcnug6wK3aNU5iJ6JZo
 9YY2kofb9xEPAFA9A8wPPKDUjO89HMg=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e6cef cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=XBJH0q5Y6zsSLPVvO2IA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: H_hgeL2CIBNcZRjsopQ3dOT53IMjim3W
X-Proofpoint-GUID: H_hgeL2CIBNcZRjsopQ3dOT53IMjim3W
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133725
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: fixes glGetnUniform* error codes when bufSize < 0,
an invalid shader ID colliding with a program, a precision bug and
GCC 14 build warnings/errors, and skips tests that need unsupported
atomics or vertex shader SSBOs.

Regenerate opengl-es-cts-sources.inc with bitbake -c refresh_srcuri.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 885356801dd2756ab7f857e3376e9e95eed154f7)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts-sources.inc    | 2 +-
 .../{opengl-es-cts_3.2.14.0.bb => opengl-es-cts_3.2.14.1.bb}    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/vk-gl-cts/{opengl-es-cts_3.2.14.0.bb => opengl-es-cts_3.2.14.1.bb} (94%)

diff --git a/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts-sources.inc b/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts-sources.inc
index 88eea63ba3..64b87adedd 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts-sources.inc
+++ b/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts-sources.inc
@@ -6,7 +6,7 @@
 RECIPE_UPGRADE_EXTRA_TASKS += "do_refresh_srcuri"
 
 python __anonymous() {
-    if d.getVar("PV") != "3.2.14.0":
+    if d.getVar("PV") != "3.2.14.1":
         bb.warn("-sources.inc out of date, run refresh_srcuri task")
 }
 
diff --git a/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.0.bb b/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.1.bb
similarity index 94%
rename from meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.0.bb
rename to meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.1.bb
index 2a98ba1bbb..d2dd4adbcf 100644
--- a/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.0.bb
+++ b/meta-oe/recipes-graphics/vk-gl-cts/opengl-es-cts_3.2.14.1.bb
@@ -2,7 +2,7 @@ DESCRIPTION = "OpenGL CTS"
 
 require khronos-cts.inc
 
-SRCREV_vk-gl-cts = "ed5729a4e50de78f577cc043627aef93af8f16f6"
+SRCREV_vk-gl-cts = "067e8832315e79817ede1c4863804e440f5d1c80"
 
 require opengl-es-cts-sources.inc
 
-- 
2.55.0

