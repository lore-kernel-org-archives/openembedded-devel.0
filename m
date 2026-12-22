Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71905.1797931740829648732
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nTpK2ejJ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=ioeeoOl2;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BMYS1077807
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O2M7Ew7DfRd
	XZCM+mRF1w8TE5eojtQu9aTGClDd0gM8=; b=nTpK2ejJi+Ac4/mXjx360dpzsNV
	pWCdMCKbW1MbmbBzwxPt8Ocohrmz9UgzKdD3OReZ8UMXPhBh0fgpHgvEZg5l3fzh
	lvbRyLSYS5CWonrxNRWzuVNfNuew1VV/Bq685ICwCAwey7iThKrFBbjBlgGXTE8o
	gVDWUp+nyIzJ3hfW7fqSam7bguem+HLd+ZZPwIiud/7IFebJQt5FnW1CFG0ean4J
	Xyxaj1THiK3gLu5x8CWwJyroHkVKRaZZHPxf5OIYJdAbBJpW0VKMrsSpArlUPG0M
	98mJTmvtye3T18qNIj1R8PmBQmMxKQ7KXP0SL1Vh2cHervmFCi4vsSDG74g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uamvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:00 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso746715c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931740; x=1798536540; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O2M7Ew7DfRdXZCM+mRF1w8TE5eojtQu9aTGClDd0gM8=;
        b=ioeeoOl2NmjyzLlut18G6bEjpvXZ9BDLJoDR8NqHPdKdBjbJb7L1p2eIqS71r0k5Ey
         ie+BT1L5MxB3o4Tju5LBaJ9+p44P62q1Wk23FPoSw0B+/BhAtB+EkZob9UQD+6v7U6xc
         CdY8DyGxwviqUv2ZlnHx72fLsKE0HURZ2fxafHtlGh5bECqHU66V9qFezEVPdRHCxdN1
         vxQKgaAEn9YCxRvhmDkNKIFjn1Exmo4XJzcfkXAytviwLoO5pfvogRsCv0C345shMlYy
         ztJmykhISDfSf1tjBuxRyPh3OHSPg6FBLY8OL5sBXDQ/MmpTm3mZuKjUD/f6jrxDF381
         8vPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931740; x=1798536540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O2M7Ew7DfRdXZCM+mRF1w8TE5eojtQu9aTGClDd0gM8=;
        b=xK1ScoRMuVUw7YN2Fl2kbj8XchMnlHXTnJe8vu/FY7MSx1l/CnaDBsv8Wc2/9l/anz
         HMjheTFgeMXPvO7ep/SC2pms4cQcUwTWTby/AvNEpUKHSzXsz5Er5yFK0f28/oj0+YgD
         Bf9nZzl83I/0SnG6dyjbN9r05g6E8+ZdVJcyXv18mqHaH/3dmBDtLdSn+aCCpQGBAetR
         0qJ8wgB8Y22c2w38jGUUpLpNx6joKRyi4HJBTyZMCK2VhSKSnLEuI1VtnxrDdCc6c0yL
         8C51njhiBCeulePEEel0OOqYIRxgT9DHA5MwnemrpmYjvg0xSVrl2sEc9h+likRUBXX0
         ubhQ==
X-Gm-Message-State: AB4q+uGtBYh0jTpyboxV/TJx9w2110rZn5GdkerADOYp0zf9BXZm3s2f
	+RRB0SghwG9iqCDi36S0JabuKadopEED4/JOcq7nz1ZEtSTfafLoYdL9oU0qFG1azir4NiTVP87
	3VmfmgxfF5SwkmmUc4tAA0SxqbEn+Ae6/IKHjJW7aU3yX57iQQREanZA/aZWwCTdTerjcDrwXkw
	QLA7SUppWrEUEWsDq2AMcgfw==
X-Gm-Gg: AZFdTZfPdd1p3b18p/9Ixn76u4AbipXnxzDD7nb87chEYF430uStWFNC3t4DNKLC/c3
	y/1HTdfd+FmJ7XhE6aRvBl/4lDugyP8JIq0Xhp938pNPn2YPWk3H9QkmmuUut+NDOQWsaYRnzfj
	nLjOw+TojT8i2SA0R5iXSv+Jh4CjODa99GfgTddJONI2ZS/8q4sIFSXjNZ6XpOADD5nDX9BMUOF
	lri1n7c0hjzk4GVQ5YJhVlZsMHdegb2AfqsixTV4vzzgmxyh1yLyJTYM9cUjrzAVJjNuXNx9WiH
	WrasxnoGERTrBbM32mKagtu3DVrk9j/9hQbwvQxBC34UQcPHcEXHc/MHEVVG3MDBWJLNwvBrUz6
	MMLQl4h/AfuC3m8w/ca8u6Zrc1vLDxsuX5YR7LvKUq/7MWqLJyQ7qPxy0wVMIdKWpLaHMTUP9d6
	JPa7Y88XHXdcnYCII=
X-Received: by 2002:a05:7022:b152:20b0:1c3:4d6e:9746 with SMTP id a92af1059eb24-1c9b8376922mr1322928c88.10.1797931739648;
        Tue, 22 Dec 2026 01:28:59 -0800 (PST)
X-Received: by 2002:a05:7022:b152:20b0:1c3:4d6e:9746 with SMTP id a92af1059eb24-1c9b8376922mr1322916c88.10.1797931739121;
        Tue, 22 Dec 2026 01:28:59 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.28.58
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:28:58 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 02/56] mbedtls: upgrade 3.6.6 -> 3.6.7
Date: Tue, 22 Dec 2026 14:57:58 +0530
Message-ID: <20261222092853.1254691-2-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: etOfbyyrwfC35uHGHTSorYM0qe9XjK8b
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a42dc cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=mEdWKHEbynkcl8ASpXUA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX01sYbP3JUgTD
 5nTZtDPM4O+b1OiMTmZD7ugaypnrnnRVgaDPz+LN5vP5rvKH3Q3z0xhboOF2w4zXSoMS3EU6wh7
 EX4owBIBudZD/MVVG/VzJ/2sKGkEbZ0=
X-Proofpoint-GUID: etOfbyyrwfC35uHGHTSorYM0qe9XjK8b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX31QnV2ZpsU3K
 kqpSw6fuQJr7RgH6Pj1Qrrp2Tgh01BYpMD+GMFB6UdUzuMouDwAXsS4hN9V2IlkC+vBNk2mMfMx
 b4vV89IOgks2xPG3DwOKI19SaaPWSlPAy15r0qM7UEqz0EZcUFgqIj2X73QS2boUuGIsk0x+DsA
 esm63n0DrqNHXXDQU8pf1Uko6xVxfDruwvNia085Tjm0bwvqRWPlv7kaL0sVoGENcLjZt6pvnqp
 F8djwUzfm268QF0m0x72FS0359c8xO442zm+6oeN0hoWvtu8VqZrWwGNGFfCY25Ym4oya9dkrcU
 J31cHoKZkemHxhoo7xaKxxBX2FJX2eDIpLtP+MzqFy36bRbozCRaLCkkizlZVMnf9iVh2++wwXh
 ljl80sNodi4foP4f846pEFZ2+wc5Na9jKtdOP3ls36Gdj8JA4eoytq7tjbUQOZesnxhmOuCPeBN
 wT5BAqCHYoYUQz/NW3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134798
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4effdf5c136c5c1821da1152ef88cbcdf1e5a819)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../mbedtls/{mbedtls_3.6.6.bb => mbedtls_3.6.7.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/mbedtls/{mbedtls_3.6.6.bb => mbedtls_3.6.7.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb
rename to meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
index 865c9c2b68..62ba3d14c0 100644
--- a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.6.bb
+++ b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.7.bb
@@ -27,7 +27,7 @@ SRC_URI = "gitsm://github.com/Mbed-TLS/mbedtls.git;protocol=https;branch=mbedtls
            file://run-ptest \
            "
 
-SRCREV = "0bebf8b8c7f07abe3571ded48a11aa907a1ffb20"
+SRCREV = "068ff080b369adfac81509f9b57b2afabaf82dc5"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
-- 
2.55.0

