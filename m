Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5891.1796107520017407380
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=GlI1lBOK;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=jZcvjFgN;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xYj74156645
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JSAviiiOc02
	oCs66ebUOn4ZEFBOvbSgVCAWJnwNr+ok=; b=GlI1lBOK17mEkXf1Q/8U5jIYGS+
	aLpWP+vw1WkKr3+VK3YmEmxpB5p5h8RXBOykuz7RW8ujkus8bi4QFN3udUor0A3N
	ndtJE0nnU2JpxKIWGiUnSRi5BXl/qhcLFyp+qbBTUj1BIrSwG1ZoSlb/3GLkyWGU
	YGDg6VqswarEb+8LW+5kT3FOs2LPvd+9zLE3F8ecxeL6oLb6x1GiqxvXrgNJarJN
	7VYLQDe5SMnCoRlfGgkr28Bfp7jviwir71iInlDmirhNRbhy+KM/90mXzCtbjKOE
	Rv3ipI2AhT8+jM2WXc679OFx+Tv4VgZNBEfH7jmJSgUbOd+itkYgTPDlEuQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0jmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:19 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13347595eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107519; x=1796712319; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JSAviiiOc02oCs66ebUOn4ZEFBOvbSgVCAWJnwNr+ok=;
        b=jZcvjFgNWGVROu61BmbdgxcEoBhC77saFFjDrrNR/dX/WUAxiBPFMN8D7W+dQmJvFF
         fs5Qj2rK1IWi1n16dugxbdWVp+bsc46fuOY/Se5DyMAxOlrSWowQ+Gn7RwFhfK9K9OeZ
         A9jCUwrjIJmfz+5XkQCdEGURqrT+ztXcqg83CNYmyFof+u/yqnS3sexhcY5mQavNX3vg
         Nq7e4DmM1uiu1QGsqP+Omtuh4EJBbgdYiPfC846Bi7IB95NAZ45ZywkaIVnhjv860ogP
         1+ddsLerBnWpN2M1gFf2l3kAF2TEKYbKOnc+LI4wp8kAwTPbn6aCBCDEjp2Z8ZmrDw/M
         tOTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107519; x=1796712319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JSAviiiOc02oCs66ebUOn4ZEFBOvbSgVCAWJnwNr+ok=;
        b=N7jaQP0pXhliFUh9q6wzM7pK8TnVTKd9Q4iCVBwxkpLmLtoJyo0jScHBlRbQkCsZ40
         Nq2jYgS3aGhzzB1+QbO7naqdQsHhWPw4ZvzxO11eNS8trD9Ao2v6Ap30DEqGZm+dRZ5X
         fptAe2eoUrcZh41ICXonHisjaxQSdpiL1Cz/zvab4crHTNktKlMrgkFDfC77vHlldp89
         08nTPAjj+AebYU3YT5vIxZvmh7ubXTx8C32ERSHiZoFniIwDgni3Y5ef/KEEBbStdy7I
         vOYXUN18f7lK6ZVhz5rxjtnhxvbWcffZewltdxv1jvJAKRFNr+mL5ZK3CObbpKoCDFhq
         p5SA==
X-Gm-Message-State: APuU4Z86bfVLsdnjkw/JRofGe7v2KNzFc4edCSI153e7xAfiR555CbVq
	H8KkTR4r+D26q/Qj+yX7DYO7zfB/+5AomDElbMw5x+fTtvFcWvOueb4kcWujOXpsp8A8Kv75ejY
	jOCXi5k9gk1zOGSHrueP0p5pifiVEmJsJkXVX8sTy5NYVAbZVwdgactk5y9sVbrO6NwW/7HDFmm
	op7XQQdUteFXREdhUhEsEnKA==
X-Gm-Gg: AZFdTZeU866Xm8dK4Eka3ID8wvR57oHIavAeZZF3vZwLGZqb4xBK0kjVD47fsAjxGd6
	kXcmLYZ12uvFeoUBcBkEqdZDTO215pZ4760e1B+rTQ9UtotLTkI8zrk2yzHDMKYaRZJ+OU+cQ0p
	q3vqdfsl2jK2ab819UPDL6GOpZgsR+7uMil5ZFRAoYRm+olJyPISpDDQFoMYXRbK8bRVIMUZBfR
	e1c/Z2+AEzhgSaYi1UVKZmcTQDmxUx07BnorQWKJoYMJBw73QZ+r2JryMc3vV4BQIU0zmELFocs
	3HB+GJzEwAnpSXepB5T3rg5MktbMztHanVuUQVZV4zJ018Qkl8SKFFUuMOg6EdzUdfxKk/nLYul
	+2vdfrN8gLmBrH3PjP9ziOFv1/XGec+DCdhNi/rwwKz8cZ6sJd86LJukt5ViH5hmzmFHBdV6+Xd
	r66aM+
X-Received: by 2002:a05:693c:42da:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38695e790e1mr30640286eec.28.1796107518797;
        Mon, 30 Nov 2026 22:45:18 -0800 (PST)
X-Received: by 2002:a05:693c:42da:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38695e790e1mr30640256eec.28.1796107518175;
        Mon, 30 Nov 2026 22:45:18 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:17 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 41/45] phoronix-test-suite: Fetch from GitHub releases
Date: Tue,  1 Dec 2026 12:13:57 +0530
Message-ID: <20261201064402.3934788-41-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0QetWvahdkNS
 3R+g47FTUSOjv2m9onarNXC74WMNuq5++vF+aqv++D+F9JowwFhH/3/opvZgtQih0suRFrM4YeF
 w5LwFO43lhWgE0JdVwg85Ikarr6wsHGaBkO4rqgvTFcGotu6JctJJ5wBsMFSZZXydwprG+UJSRe
 JU8HTbFxrb260NCeuRHr+cp3NUT75NwgkrULdG4G2JCnBJ6hhe85pF8RnxLuwkfrbVgVLNWyZ53
 LWJJJUrR14Da4zsUBukczsWM9/wCGDLO0XlV+Aprhq2cPhttaaFTm78/a36uJtl5PlTc0riz0Xh
 V1t3av3W3eriBvJjLfoSJVFuROqquEM7nvkO0nsWxdaHGU8gJ3jcdi6kdNAzFTtSxhouYNSu8q7
 Oc7wpxRNGUjSMactGVnBn6yxWeIXGUeMlFuFOcWBYALm/ohImq+Uvj9EiYPPLWx2yCK4iZGX0ER
 IqYbn10JGN7xYY6cEBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX6987fNIPwnNh
 NiYpxUWY9vIkHTBFS+JmwEqTGol6iLIGIGuXIY8UeVk7fYl1QmfYfYAmOPn6UjfLK2yogx/o281
 e3W0cghHTt5zJq8kqFFTiMnhjqwVUnE=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e6cff cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=3bPUzTNpAAAA:8
 a=dKgX8ydXAAAA:20 a=EUspDBNiAAAA:8 a=LmXOcaGWudtZjnCbGLsA:9
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=flVYgzd6Q7QEbYCOpeq7:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: uTmZ8frKf5hz0bN923QQ6EdRtGu6yLDU
X-Proofpoint-GUID: uTmZ8frKf5hz0bN923QQ6EdRtGu6yLDU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133734
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

www.phoronix-test-suite.com/releases no longer serves 10.8.4. The GitHub
release asset is the same tarball (same sha256).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 814cecfcebe0bed699747523062b27999216fcbf)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../phoronix-test-suite/phoronix-test-suite_10.8.4.bb           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb b/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
index 5f105c9f8e..0b162a06cd 100644
--- a/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
+++ b/meta-oe/recipes-benchmark/phoronix-test-suite/phoronix-test-suite_10.8.4.bb
@@ -5,7 +5,7 @@ LICENSE = "GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 SECTION = "console/tests"
 
-SRC_URI = "http://www.phoronix-test-suite.com/releases/${BP}.tar.gz \
+SRC_URI = "https://github.com/phoronix-test-suite/phoronix-test-suite/releases/download/v${PV}/${BP}.tar.gz \
            file://CVE-2022-40704.patch \
           "
 
-- 
2.55.0

