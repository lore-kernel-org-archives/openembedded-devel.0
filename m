Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5858.1796107460427276950
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=CISMAc6T;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=XG24BI2A;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LQ9e1946669
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0chxxfW4DFy
	Mno2OqAmwjqqI//fQ/dsDO5X83LBNLvk=; b=CISMAc6TZVonJGibZWJI5uBmZ43
	5S/bFT7oAyksxr9QPM967skJNzo5546QtSFTZQmkZbAeM3qAd45N4oBWzd8AXKih
	uE3eiaJ/4wm30kZ2MdMFHXlPcqodl6tmCPfk0ukPKXifB/Cy0crRn+SZA2Llfuh6
	y8BZf4iJXbNH51bAhaeHs4EmLtUyXApRhCSr9yk+d6SQlcK5KnuvT5Sdf415/6pO
	ZnpQVwl763dMOdNl/yTispyKZc7eDdRjC7UUZWAibQJ3h66MWyUAfiHLIaOxSNGZ
	ISm/EWbk1QgxVxtusXdL2WNyQHtjePMPPjoflhTKMg4aHQMnS4ECQiKsIgQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtwvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so10524599eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107458; x=1796712258; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0chxxfW4DFyMno2OqAmwjqqI//fQ/dsDO5X83LBNLvk=;
        b=XG24BI2AcigXrYiAL5GFxEtXCa+l6VMp+El+Fi66PsgUoF++vrjwqd+r3KGVeVA7dH
         7MycqSLv1n1DqftjsMpcpMBvaXZOZ4PxKBqaPA01t0sE7RxDQlGNP0UF/xJMD/DWB7+1
         6HR+1d0bSOVmA+uDLolYj70BK8TLE0NEo2e0xOKqPgTyezeX+KeZasiTz7Ys0kIAX/B4
         zdYb0h+BB3qBDRG3/UzcEfYgFN0QptXByWb1JxgNXnWkWnCETvDZU5myAG+oUjIYg4xP
         Z4j+AOdWg5rD0+rcg6ak3RdHopwI0HI0QwQNB1GwkwXoSOr1/NOFZtaXv5Qhp0Cdfe97
         dU3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107458; x=1796712258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0chxxfW4DFyMno2OqAmwjqqI//fQ/dsDO5X83LBNLvk=;
        b=PrdjPwf8MjTJVdMi6Gu9/jKBgHt//FToRgtaqs4uj7hOCoIbD9Af0jUlgV8Xv2phd4
         JWyxZo0ggX550SeNLP8F1H6XhlhDuOeaUJAfQ9CoIR7kDZTkmkA4h6EYHJDbMrNdnNAS
         DD8cROZyeh45Mb+alcf4T4Z2K4MptJWrMXAyP+sYItQcIhxC6izVoK3Zi3RTQxu0He5f
         jsPYJ9sj+5QMu50+ueHLhgULFXNutEZgMyHXeMZU+TNNmctQl/6L7JRNECqMBM32E+Wi
         imd//t2nRHzP9F7LhZ0lXDxOPxY+ddtA1ge4LGoe4TaY0XLnzHO2HeI3U1O6xuJFbC4i
         6qaQ==
X-Gm-Message-State: APuU4Z/n/nFdvKDLi37IJNu8QIqhTnnheYKey9vW+IymmuzIdS57HDj8
	AuAu6D4xdeB2rUZpc1queySLZmrun/+ZxiKexQBmY2HHuBIr0mH95I2euUlmT8xRnbW2Ubb6q7F
	jIhPBAxiSetrNbXGg3ay2tFP9T2FqrUBMeL+KLbJfRnDS0juZH12g8kVcVUy9H4W2E6muvS5g7o
	1lfHfY/IpbTpofvyL0NKaIFA==
X-Gm-Gg: AZFdTZc02R6YZoZKmJlNmJjXdiqkWkQntR90mCt1L16g3OnKxivsRdg5NyZF44vEetu
	Kt/8myC4zgGsB/eqlPUigQkw+E3V1tPcylQPOYC8H64XxAJz0atd/4Zg1L+WTVCKHLRSwISYca2
	50FQmIC13ZTbXpKCLZQgnVnzURX48/y1yGFmS+ZUNQr7D6jZ9JLpDx8RcqsRHqmMYODgZIkC8Hm
	LC933oAvTGC4gmBqifZVHCIDYwmcbfJvvFT8/WpqByQeOalSMPET6AjF42mISSi1MGbrJLsH7fP
	l6KadUEinudpX5+baHQTRlkvXEnKay2nTAPSk0tskfh0IXlloHt6DaaBNy33x7RhQS8Ac2zkjFf
	9rv8X4l0HhpAfraJpld7NX9e/Ffc5ZrCAuRpUDREJ85KDRtcI/eYqhIwnGWz7GP34+/9ya/HSFq
	R9ljMZ
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3856ff5db0bmr48998587eec.25.1796107457895;
        Mon, 30 Nov 2026 22:44:17 -0800 (PST)
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3856ff5db0bmr48998542eec.25.1796107457271;
        Mon, 30 Nov 2026 22:44:17 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.15
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:16 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 05/45] brotli: set CVE_PRODUCT to "google:brotli"
Date: Tue,  1 Dec 2026 12:13:21 +0530
Message-ID: <20261201064402.3934788-5-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6cc3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=PYnjg3YJAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=vgEE-t_1FdOaYruXudoA:9
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 5Hne5-PcgH0r4mQiCM9uFrkfAaAoyxna
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX2j2fZ83/mAvR
 F+3vG9Z8a1VU41Q5FRrcmQpSZCvQWpEbU2tNT3K8LpX85Iu0A2EdOVsNep6itMVbhoWgTG/qyhe
 iKF4dnwJ+VL3qgBThWTIIapgizKIbyM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0VKvoF+brG/2
 m56dYg1wJMg/EG0iPW1pyikNhjAQqbeeHHV3eO9PKaVAI4MCWp2yXuQbAGISV7Xg74GWW8cWQFZ
 ZVm9wDVJSaBWVQe9pnpPsSo9PlTfciW3m/vFTdObm0sBe4aO0HABxp7vKtmjVMCLSfm/HgHZ0Ye
 DfTMwhfp0nKV57ZiNlqAEB09iv/p45QNhoEo5ueeXlQYPI9+GSbi8Zwi0ibOMAUVWcoYMlLra7J
 sXdKYoJEy0YGK7Z3yrRDHCtttfWB5+x5BwqM7WgQhMyMYFejkiKefVWn+Gp1oUsYvB2gxCQ6KKL
 ClCCKw2VvrOdv91mR6Fwjp83+q3S5q4kAi6GFdTeAz5IY6RTRjq+CGLPz2xU1bFBdwzrK/wGObX
 zVzIlpuoTQp3uZ4DpWS5yNdEs+Zcb+34Lca6Ay3LljrpJYieslioZk2SlCDv+0v/nDJbmqlTsxj
 QCHnisdRVegMDZsUcLw==
X-Proofpoint-ORIG-GUID: 5Hne5-PcgH0r4mQiCM9uFrkfAaAoyxna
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133699
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

cve-check class is setting default CVE_PRODUCT to 'brotli' which ignores
the CVEs from NVD Database.

Reference:
CVE-2026-111497
https://nvd.nist.gov/vuln/detail/cve-2026-111497

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 634bd4bef31094d41c3a596235f521413c2074eb)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-extended/brotli/brotli_1.2.1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-oe/recipes-extended/brotli/brotli_1.2.1.bb b/meta-oe/recipes-extended/brotli/brotli_1.2.1.bb
index dca16cb79b..14d7fe96e5 100644
--- a/meta-oe/recipes-extended/brotli/brotli_1.2.1.bb
+++ b/meta-oe/recipes-extended/brotli/brotli_1.2.1.bb
@@ -20,3 +20,5 @@ do_install:append () {
 }
 
 BBCLASSEXTEND = "native nativesdk"
+
+CVE_PRODUCT = "google:brotli"
-- 
2.55.0

