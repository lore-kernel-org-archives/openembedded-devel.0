Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71270.1797931761946444495
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=WPK9BMj3;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=BBigGJvc;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BP5h3324740
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=srpC+js3PCB
	VkDfGe7RqEJmd+WWx2dUHGDa7Mg51xTA=; b=WPK9BMj34BVWTsTnbfb5k3WOfvI
	xP7tYAeXcaIKSkXoij9MzfX8Rak0v5v4F5D7nILE39/l9ZWl4Om+q9BUTM/1xjsK
	MI3z6Vs4izBO5+ZW8z7q7Z+zWSCPxZHIOyTSXPJfCIAUlIKeTC/zKIbFPCeYj1oX
	vOataJAj0eClgv6dmrvo/Wc00g0DsPRVgdSxFRxolYOfVT1agJu8ADGJk7v/gzAB
	ScLE4qyhXKWdrn9NFsHU6oGZKxKOQDnPmXN23MtRKdN+v8aU7NBVqeW8iLVN0NGI
	FMarcK2LL53KVrcHRrBvxvs4oKVTv5a9IrGjubKh+/6s0e4KUvfX131oJdw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec8xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:20 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso809681c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931760; x=1798536560; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=srpC+js3PCBVkDfGe7RqEJmd+WWx2dUHGDa7Mg51xTA=;
        b=BBigGJvcmmYySIn1GCE/Szg4o2eYYYICkGjI7nKu9M4WXg6YQG1BrDF2WP/rirN5hm
         KvDzahUbaa5rCZ7Oj6VXJfzQI0avsbOEg7IWF6ceTUVoLRYjYF9f+KA6Td2dYLAuxexX
         c6PuYZKBequQJLENB/kUBXA1WZbrXv4mefF7oc5vqXlD9fqUTk7mt23DnhheuPqV4dC0
         KBvMwkcutEBhvksVCu4Fmb/aDH+VHht0teYF+arLJ9XyQDdhybNgf5D18YiBxRZorVtn
         y4Bey2banh0iAq3scl2amKV+4bsAojPNZxEIieNO4H46e7IQlZvRgSTOjZcMqpilsThK
         MJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931760; x=1798536560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=srpC+js3PCBVkDfGe7RqEJmd+WWx2dUHGDa7Mg51xTA=;
        b=xnVlRGfdFFl/V0D4oSPFqGICQxryejYZ5q+zO4yNcqEhP8d0+wlgsyAenJacew9WCQ
         j6Z6V7bd0RZohOViAq7h0wFvFMJ+EvLZ93WZP1PrI113+COKLNSSh2WcLfCs9sjb/IVk
         FbWdswWmI6KPoaotftUN1Aq4E2w8YF0NrcE2UwVznsF7wWRsk1dm07ECrmSHTSI21gLS
         lPfkbUZUx3IIup7UH1HZNxHFTMbsbKmLseU10UAJODXh24+e8Q2vkekfYjMR83hkC9FE
         n5UhDqOWhAKcFYNS9Nx8bneE07L0PF6HAHnhwlKNtgxYSUcBLfdSCpL9aJT27271Aq0c
         P5Cw==
X-Gm-Message-State: AB4q+uE+9fT6dHqa75N/wlhK30+HJ+7s1IDXo9LonkIc+XjXWRPxfeIS
	jB6mdVRB0LEjbKCZY9tFmqVgbMbO63BQE1glwN2t3lbWZEz0qCdmVHZUzvZaDTFfggmMlWtBARW
	Fi170mjD5IYxX/idKA58m4KnowutvFuDazp8CYWgIUZ7ZZDK8wAqYx8ayl9e/zBV/2ONbjPDBs7
	Wx0xogW2/bz085YAfdw+guyg==
X-Gm-Gg: AZFdTZdCdKeWLVw7c/PH1USUfQ3RYXWOmxuhzWj2P20Qb3/faelxqxyuWWzU/rghSRg
	wBFvEM8hYYsWx+DGV4tzPnSKWBJ2V4Opj5GboXzXqBoihkRcxJtTMvqeWyDR2ACC/92pio5rS6P
	MVRzpHz450cj52+4OOxOdE+LMfcoTzBx3wK4wRrBgtZyCWyS4pNabim4umCI67TuwQfFtN1Y8ia
	o2LbLHx5/hnC7JVVskJok9L9ycjhf2kDfOyW7EDcagcBlKd3/N1ws87R0Rjrz5OySjCkT6/bvUn
	2fNRCmNUUlpjJLIFtAaXtbOAKa2iUCNnaOWce+09h/3gaEitexHm3mXopCk4KNsVx1SsgjoZ8bd
	McfVT0fSMXZJ+giG69QnIdmCy4CZd7uWcwKxTEujgZ/7NqlE4QNhaYe85w41micFO0Al8jiiUVp
	pebYjfIInn/JvOIUU=
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr1272196c88.10.1797931760019;
        Tue, 22 Dec 2026 01:29:20 -0800 (PST)
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr1272178c88.10.1797931759419;
        Tue, 22 Dec 2026 01:29:19 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:19 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-multimedia][PATCH 15/56] gupnp-igd: Fix LICENSE to LGPL-2.1-or-later
Date: Tue, 22 Dec 2026 14:58:11 +0530
Message-ID: <20261222092853.1254691-15-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: vbLSgW4deBiPuu09yC2TPfAqpYkcl0SZ
X-Proofpoint-GUID: vbLSgW4deBiPuu09yC2TPfAqpYkcl0SZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX2hi9P2LMtkfh
 Mla9b2qDxWXGXc10l4Bq2+P6ENtTrM3dbgB07xUhVZkbFRC/gePF+AKBLGwDvV8H06GaWYfQU/x
 ssNKDM3z393nbWx/O/K7KPw9w4j2mSpIwaVEZMswfmKhS7Nb0v2XlECPniFe+nzTDkCeKGDVSdO
 HjlKueFVccw39TjiFGbR9aTNI2e9DHfLeH46bLxxhXAgVfIbqcWEkOZIyGGtmmd0JkxgDo9uh2e
 UW+YKHKs31BbE420DzyIxeHEBAT1FaPeWf4OzjqyA2Sr/ZZBL0TXED6d46HvBzsDOtmWlzfbDE6
 LYAgSId6e5v/5KoB7p2aWfiMSqffaYQE45uWS3VljZ1bj1r3JzfdPKS6eT9JLyLTm1V/yQX3piC
 8TyB39yMZBiR2+uk+QE/7uuGqNAPAttH81hS0gnMtIEfjDz1HjRjKA4dHaGEOSWaHEYPSvlINXD
 K6ey1MdM4/dh41Uw+cw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a42f0 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=_D2-v1RrrCfOjQ-K6YcA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX9r4gkaN8waO0
 /oNFYjg8R8R0bmxEVHSHp8kHR5KnnbQac+VEYI06dIDYPAkx8VXMscH392rqrNa6XMldYTZrcot
 6CsOFp9SnPSADQRSiJ/EwwRoAErcNfg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134811
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Sources say 'version 2.1 of the License, or (at your option) any later
version' and COPYING is the LGPL-2.1 text.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8a896ea16a279b48d364999be10601487458ed9a)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-multimedia/recipes-connectivity/gupnp/gupnp-igd_1.6.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-multimedia/recipes-connectivity/gupnp/gupnp-igd_1.6.0.bb b/meta-multimedia/recipes-connectivity/gupnp/gupnp-igd_1.6.0.bb
index 307d912483..de14e50d41 100644
--- a/meta-multimedia/recipes-connectivity/gupnp/gupnp-igd_1.6.0.bb
+++ b/meta-multimedia/recipes-connectivity/gupnp/gupnp-igd_1.6.0.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Helpers for interacting with Internet Gateway Devices over UPnP"
-LICENSE = "LGPL-2.0-only"
+LICENSE = "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=a6f89e2100d9b6cdffcea4f398e37343 \
                     file://libgupnp-igd/gupnp-simple-igd.c;beginline=1;endline=21;md5=aa292c0d9390463a6e1055dc5fc68e80"
 
-- 
2.55.0

