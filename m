Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6914.1796713162829247528
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:59:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Y+WxL90+;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=cYJHDFzi;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B860w9R864121
	for <openembedded-devel@lists.openembedded.org>; Tue, 8 Dec 2026 06:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=L846TygtQ42
	YQxoNhnflnFlCTqEsdCbLR1XvJSwpJBw=; b=Y+WxL90+c0Dqzde1UToQzFDtH4x
	U/n45t4hmrupWjnWiVpIyVcsH81tjjMv4kgQzlhi1DAEfThvlRNVXD+6jXuNp20w
	xgbeoqWDUg74CDbgqh5y03pOTIFL1x+nZEcHVEgWqFw4DYBPD14EdaA4pZR015ha
	pPK/74mh3hxbh+OWRA5zOItkMu81OkIaPSbxxwJmrbHLiaN/F8mueqMN4mXYlJ8j
	ypsxcfDsuVFyhi5tIyqnYcxonBVZLRPtY42xt9ztEruT5pEXBnji6C5W76TvBbHg
	GoysEM2S3f57BqcZTYlve/tyJqdbk+p/puH0hirxoMu44IaR+36SuOqsEww==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ec5f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so3186940eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 22:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713161; x=1797317961; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L846TygtQ42YQxoNhnflnFlCTqEsdCbLR1XvJSwpJBw=;
        b=cYJHDFziKoVzPDZ21Aba6XKbMUS23VtkwxjRrzV1EM+4JPCsFSskGfy0mPEcluZn7M
         ezFeFskc3NIB99HBIZM7HiI32Yl2FcTvR6L3LM5Akf4yEV3pa20BYoMvmatoV95mz8KT
         rFRx1awFyUlygCd89CTQTgDNzYA1jVccugI12Vtyz80fPPNVIlbYbRPtlQVs2zDM5fvA
         w2gk816HkQObZ5N+Nbix6p+jrABehjW9oVQR8/5G/aWJ5eIefw3o5RbVB0tOrBhzPG8v
         pkMW+KXgv8d6l5G2QIfzTfuBYrvWKCPgYv2wlesfGBuVzMc9ozy0jo285TOQHk3Cuyo7
         5PsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713161; x=1797317961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=L846TygtQ42YQxoNhnflnFlCTqEsdCbLR1XvJSwpJBw=;
        b=Qb+DtNb1MX9ShoA2akUQz3VvfkvwzfqMWIoROUz6a46/HhMm+2U1OtkseBVCRtUZo/
         d9BHwP4CInsrGejVSUASQwtPY+WZXPRdvpJ1CsLD1ydbylqW20igMK/tLk3jqudIbSLH
         s0zZLKrXkYvpGkZodoWb+kqM7MWxEA2VbD7Hxp1Ekl++YzFeQaLgDs3DfrDG9nxpgv4E
         qZMTnW+7/41kNZ9Fc33hNnhB1z3F62XTwBWe9VLOqZ90L5zm7MMeJJFtFvXWgoxDVNG7
         H67eGVe7LzrxIDYPo1d95uNy6I/Rj/2bkWnBQTXc62avRy42B8q6rbE/oqJcG7mf7q0x
         MwPQ==
X-Gm-Message-State: APuU4Z+y8iBCZc6/N8yoK+9G6JuqJ3oNmgjoy1QOR85qK1Kxlhh86J5p
	rbciD/jirnC2hmraVDaenL8NkJMVffj3DB3MdAHUlsYkVuqt2h5YwerFMuKuFGXhMo+35/bgwrg
	jj2u+I2YjDOZ3bZXhCm6YOZ+mzb+ZiM/PdZv0n/ITfQnNHN2rHbAeFhUvtybsQR4lUAwFPAv8EU
	yE8Fde1yKEpRlKvc3eScBcDQ==
X-Gm-Gg: AZFdTZeIvav2ohXLtvM3bzv89F6WZqcZg7mEM04wX+YAlaQ8l7Vxx/nSzNJFh+qavIg
	UmUv60QInCVDch6eGauTJklWnu9RkIxHKppZ9tXPNm/MXpvmXnj4w3hucsC6+D9GhxlOfC8myKV
	ELhcG6fl0+JcoCrnsSPmZW5E9JZ026lHDG5Ct0kU7jW1JzcR8fI7muqQ062/4vr7TtYlc/7NIu3
	dhb07zpxGCYVGOzDmkqbdTGOe+fENVzazhHGMigTfDKvHno1ARLL2hKGxadzwklqKWoBiqmWn8N
	YtkIKw1IM3uhOTIfjvToqPW2+QkIXCdHUmJ5Npritlxsyt776IW2lpjfRZ7LtxKztPmSWXVkoA2
	JVyoquvADEPvpDhLV9XbG74wv6xZPluRdn2PnyHSMSEBEL7id5In3mNSjCH8wZEqVM7nMDHzMqY
	u3l733
X-Received: by 2002:a05:701b:270e:b0:1b3:b53e:b4cd with SMTP id a92af1059eb24-1b5d70f488bmr13016202c88.21.1796713161358;
        Mon, 07 Dec 2026 22:59:21 -0800 (PST)
X-Received: by 2002:a05:701b:270e:b0:1b3:b53e:b4cd with SMTP id a92af1059eb24-1b5d70f488bmr13016186c88.21.1796713160776;
        Mon, 07 Dec 2026 22:59:20 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm42483998c88.6.2026.12.07.22.59.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:59:20 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [oe][scarthgap][meta-networking][PATCH 2/9] mbedtls: upgrade 3.6.7 -> 3.6.8
Date: Tue,  8 Dec 2026 12:29:05 +0530
Message-ID: <20261208065913.3464820-2-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
References: <20261208065913.3464820-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Xhf9w5D8vlLR5ZRkm4vL8rpDzgtO35gu
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b17aaca cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=cxqtKC-Sn3MA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NEAV23lmAAAA:8 a=JT-YlWeORAsjurBzJUQA:9
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX2YX4YpFmioKE
 td5SmYrdvVy3nW+71wZ7G0PNsT+1k0P1KTW5JjWIAPX+cs0Mjn9JNZPinkPp3lBMo9IqExICWvr
 Pa2rGXg/WMcuTXIjvYf7xzxiFYy+4+ozvOFj7SgZvpaO5tcK0LIaGNEkaPUq47RYYZjQPLrl3GX
 8fMN+1VsdIGDweUbOp5C52Ypt9kMI9ugcppcyZNUQBVu18ulm7sqomii4G3OeN3XGTDn64sZx2H
 FYD2aPgt3ygrvxK48Ee/0EEQppsGZEHfPFeRA/AuW4nbyaqD9WHZE/fbdr7/j9s7BX+yB4SxZei
 tS5dkl84x/zVKAs4SE6i7r0wyChB3dW5N7ZDlhMR0P3kAjBuIlcAKkJjVRO1f3Z2FsjQJIp+n+D
 clRpPYi4wLf1O+OcspuqLf4o3d08GCvW3N9pmX/AmGfRShZUuMoUHXATezEID1v+PpnRRossp+j
 VpX7Xpd+iObCovOJMSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX7igXcs5B6c8Y
 5i+i02P/mBH0Y+7Pv+0wTKBVhb+UC2cd+xFfhwO+/xphbybYfm5+0xWuMlxOuTB1TkdLRl0wfcx
 9hu6y2zJw3v3m/uvaL1w5Ebs+wc996M=
X-Proofpoint-GUID: Xhf9w5D8vlLR5ZRkm4vL8rpDzgtO35gu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 06:59:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134213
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
index d55e2ed488..e3376dee7b 100644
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

