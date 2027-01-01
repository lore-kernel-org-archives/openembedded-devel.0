Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5337.1798782769799586580
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 21:52:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=foOdhWfU;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Rz+YeOvT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: viswanath.kraleti@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70137xUP2845166
	for <openembedded-devel@lists.openembedded.org>; Fri, 1 Jan 2027 05:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mDXV2mMmzq3
	BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=; b=foOdhWfUrl5P2XgElmy2pKumvbq
	9yVnPvkUSp1BbKPtRl3M4WLOx3g6/C81gqlZ9yL2nVf30uJenCRLoZd0CIRO2mkD
	vmY0BC5mT3GPnwCMls8pkTIie6YZrsJh703pY9HiZbE975gie+i7YG56CboLJLcY
	n6zCrZPET43Po/LLYQzAnGYPR17gq2TLBDc4cQm2Q26ydv+j2pv547snRzvN8dNT
	3f4kqmcdRNR2rTSpiSLVcz6GNiaYIk9vJ4YRaBZsaGxSyugH3+wFQfjU1/JVirqS
	gQWgvnhZJc6fe7IAV7JOvE4KdnpweHmZrEbzObloheiwqIeGRor3ULpuTEA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxbmkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 05:52:48 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce412136ba7so3629077a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 21:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798782768; x=1799387568; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=Rz+YeOvTNeH8/2q3VeLyEyEEmN1XRjeJqUxKKW5FYmhb+NsyNtb0rjLJwKaMkwzn1G
         w8r07am4GlqlYHEMZdlnEG7hVRPkDOfF3gtBwGkwF07KZOux0oMdbKDVc9X8+neGDCGE
         Y9fHE5G3FfKuXJF5+gYU3ZCr5XwR1nIejun9RFWSq1ls5zUIlN/6XL2uBAkOsY7+xfEH
         28JILaXGvWyZO68bewqXh9g2nY/dRHfF8xS2bN1pPz0o8unRxDdkUjVYMa7V8rWcMK6T
         UHtsj3Yb1h7Y5Kz3vy/3VO/udSIbOr9QRV4mTgaTT3lv+dEJyH6XEk1fnSi7w4HOKpkI
         TF4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782768; x=1799387568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=xBIKfelYg2A1CO0B8wOQvU0RhuNIvNCDwPzy4GOgLjlIU78gaTZTnF2G8bQnJttTKJ
         tMBfOiKotcFBLi+LiLtlDZ6uSLM6FiWNwQfOfWOhHizpg47dNiba5Mtp/tYU+x9BUH8U
         kOVeV73+gNPbOVX/k5897Z9abirHs1Pak5lGQ4/Zn09V8vUZ1+a0ibhVdlf2ZicGE/Br
         HoiNCtoq/bffZbfUWA9xoL9dYH8CW8SBkiPoO+nNN5NwZBY6wWZXClCCco0XS40zjGrF
         FFcE3ojZGOF5H+ILs2aDk38PnvPt5HkQcDfyhjS74m5Fr7WurNdRyIGBc7rzIgB85ctG
         3Mrg==
X-Gm-Message-State: AB4q+uGjDnAcKbZo2egSoi80PGBTH2CsEqeJ5FNjBbfWg2LPMLOtVLoD
	O4LsFiwHoJD4Ul1VeH+S9c13N/HGOMjYjChQllSpQoKPeh7KBTWS7SIdRhoW+jdePtQnGUcq8p4
	QPbEnuFqwBlRuozH/ooSNzKUFr/PJ9eQOz2LVFBQgtYkhYLaWxVbEPhXCXu/me5ZtuKO3yM8R0C
	62AtB4PhSHwBl9ORCQ
X-Gm-Gg: AZFdTZeNNszMWeqoHv3RMcQZEw2QYDWyW6TltoCZa2VN4LouimwZsuxZlf6JlMRzk1t
	nUKdV414Dn4W/wbT4dH9J78RaYxfrzhqZtIMYuuV3RS54PPRRpDswba9oYPoF1p6T5L4JNEcQ5m
	z76XvFVEHITtGKkVhy4FzuHhwLiAixmf9Q00ywJdRlT56b5jDR4nt9HCSIM4wljNkVqSWsaGZ4f
	+1B2449T1b1IbcnlkM4c6+bXxrk1N9DXrcNCpzXbHN7823L/6uKyVB+i29aQQyw7V0IWbPDxPr1
	p5XWOlH1G3PrnL8+ClrGgCJVxeHkmiTbIFhviHxY+6CnobLprPXTsbk+bSEztwDFHK08YiPBkK6
	KkWi6vN8jq/wfH67gLgScpd7fF2/GrmLdxrUfJKkaB9bdm7CaJPOM7a7G8avMX8bvJpCqXhNhyj
	2l64TrRXD5ykigrSfYME9B5Jtb7diw9CHHLb12JrVrPStVniM1HLmcQQ==
X-Received: by 2002:a05:6a20:3d19:b0:3f9:9114:8045 with SMTP id adf61e73a8af0-430ddd081b2mr30235348637.43.1798782767597;
        Thu, 31 Dec 2026 21:52:47 -0800 (PST)
X-Received: by 2002:a05:6a20:3d19:b0:3f9:9114:8045 with SMTP id adf61e73a8af0-430ddd081b2mr30235333637.43.1798782767157;
        Thu, 31 Dec 2026 21:52:47 -0800 (PST)
Received: from hyd-e160-a52-10.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm1100743a12.29.2026.12.31.21.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:52:46 -0800 (PST)
From: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>, Bruce Ashfield <bruce.ashfield@gmail.com>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Subject: [meta-oe][PATCH] kernel.bbclass: accept ~rc in PV for release candidates
Date: Fri,  1 Jan 2027 11:22:02 +0530
Message-ID: <20270101055202.2670431-2-viswanath.kraleti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101055202.2670431-1-viswanath.kraleti@oss.qualcomm.com>
References: <20270101055202.2670431-1-viswanath.kraleti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KZKnIBurSE48cvjkSJgf7mLsnDMnWqqp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyMyBTYWx0ZWRfX6R3wpW72SFtM
 SOu2bAOQ8niRRRx3zhvim8OFoPmsPcnUqJHunDfMCnjTK9g9dPmj6C+C2JuMOIzQ7MTLWjh+J0B
 rvbtjQ2DnfZ24Nc7NsrscYKetMa+sNimiFD+L1gnYgbdY5ebaqy5NZJIaTmkQkPfwvGra4Ho5it
 567PmgThRjFyrLI1qUjVD6X54lZ1RBu8P1UVzHUAas3ysp0XvZNEk/dCRSnmvitjx17+YC1Jqu6
 EwbVXFiXYbokpYb7S95SOb3CGaORv9VDTq6ky/qV9eHmm2C2VuRU822NP431QOZW+iD1Ny8vX1u
 GsEvYu/6ki/ieEp2I6oJzfdzGPikcZLKL9acOEw7q4Z8JCHQubBx27y3cbh98u8MNs0iExAJs19
 o1IBeXvFXBxG8VwICcPSjC6mqBe2hvEJN7ihrnNcwedNIgluCA5ii9jeWGZOmebK0aEFuLMFUEe
 4G/pIhPLLROijH7KZUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyMyBTYWx0ZWRfX052DwUXerOiJ
 Jq/xBcsLvH7f+l/Xy/cSpMPTMYtvZ5MA7/kFX5Is4xXT6MKm2ZQBg2f3ALdtfOgeWkcFDsp/3Vr
 oPsYsdlVlPHehjMQV9GW63PplT7iJ5s=
X-Proofpoint-ORIG-GUID: KZKnIBurSE48cvjkSJgf7mLsnDMnWqqp
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b373f30 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=g4xWmOgs_2LpSWhlapUA:9 a=bFCP_H2QrGi7Okbo017w:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701010023
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 05:52:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135249
Content-Type: text/plain; charset="utf-8"

do_kernel_version_sanity_check requires PV to contain the version from
the kernel Makefile, including EXTRAVERSION. For a release candidate
that is e.g. "7.4-rc6", but bitbake orders "7.4-rc6" after "7.4", so
moving from the last release candidate to the release looks like a
downgrade to buildhistory and package feeds.

Recipes can use "7.4~rc6" instead, which sorts before "7.4", but then
the check fails and they have to set KERNEL_VERSION_SANITY_SKIP. Accept
"~rc" in PV wherever EXTRAVERSION starts with "-rc", so the check keeps
working for them.

Signed-off-by: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
---
 meta/classes-recipe/kernel.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 28a595a973..b15e6b0dde 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -511,7 +511,8 @@ do_kernel_version_sanity_check() {
 		fi
 	fi
 	vers="${vers}${EXTRAVERSION}"
-	reg="${reg}${EXTRAVERSION}"
+	# Accept "~rcN" in PV for "-rcN", as "~" sorts release candidates first
+	reg="${reg}$(echo "${EXTRAVERSION}" | sed 's/^-rc/[-~]rc/')"
 
 	if [ -z `echo ${PV} | grep -E "${reg}"` ]; then
 		bbfatal "Package Version (${PV}) does not match of kernel being built (${vers}). Please update the PV variable to match the kernel source or set KERNEL_VERSION_SANITY_SKIP = True in your recipe."
