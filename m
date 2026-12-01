Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5879.1796107516332826415
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=GzwrTChp;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hNfQ53hw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L36q2580361
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vl5VLJJsFUH
	2CW6VFt/k3ExFFU0m2VJ61dR1oHzmQjo=; b=GzwrTChpn+rvQ2+/N17+7dzokZ4
	u3bOiV6Sj/qMLGCzVEKn26H8OxKK7jxHb7tNXbAYNRCxStkQpCrqnT6ss48ks+vm
	qEsx/kyBKWceZp2+xr/+dEDMrDc+4VftGCM1Zff8sgKD52f8MTFCiIMj5XkQbXV5
	1RMD3Grfz+/lJAoww5DIei4I4JbII51EpW4UXaOu4qTtJEQ99IW5P1nKwnTW4lVD
	JW2Ep3pJAHABA/FDz+dQ0EjeynarZOF3lo8aOkXzTweOD4GtR/jnQ9wqJpIW5hhn
	chkJDaaDEA0tSOCwZz30NYlHJRHTVvzpm1KEiIlYIsc7CyfUtnMBJGb7FlA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k0xm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so10975287eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107514; x=1796712314; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vl5VLJJsFUH2CW6VFt/k3ExFFU0m2VJ61dR1oHzmQjo=;
        b=hNfQ53hwvjYMBJhkhsmadnhIfP5ROtfs+4Mn0PTbdBBgyoOLV/WhQUgUxUcFa7CmsF
         PJOz+tuDprSoL7T5Ws3b6SLtoG/0W6YGtjCQHEuvYh33F22RNFR+jGVOEK3xJZ0tWAin
         VUsRC4+BT0lUU1o8P+bjmyTnI1Ha8K66i9+WaVyrmqdyVXD5cdqHadhWFIh4V3FAfl/e
         DcE96FFWMeQznPCzN9d+LnauY/hQ7XxwcT7QwnxuP1k7G55+5qfG5YnqvRlCzW0BvPmZ
         0rsaWHi5ouCNQrOajtLWW5TbPMZDILgX/WfL9HFCR09QE4Cd5IkSuRBBhXye7k8IR0z/
         IC6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107514; x=1796712314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vl5VLJJsFUH2CW6VFt/k3ExFFU0m2VJ61dR1oHzmQjo=;
        b=VXhRGCFC2BFYu26wyallycTuhe64s+zgK6mYiNNRwzeB0alZKQiKzrrSESnzyQiP0i
         oobwa6jQ1Qyo0H9CL3VmrlAcqw7Bk9TsC+svD5CEZSCBw+RmDURzSBMHtwFtdOgd/tFH
         alxDhukREele3D4Bj1tyKujuY+6KUKDBCkYTmXQJJNwiVz05TmnxXC4jVJ8JqN4eDZF2
         0i6aGDj+u7PaZvgm3etFma/m5S3K8U896FUbPm8E6dKxa1jX4j+PMVU4tCoQ9OK2Xd6F
         P7fHfUFqAgixsTG8X3mSy6nlbTCNabNnr9n0VMxI88FFA6InVqdM7SovxO+ctMEWGFaI
         pYqg==
X-Gm-Message-State: APuU4Z+0dEeWY8ziJRjKvyHoIx39R01lrg1JO/30ZOynSESNfAF2h3zS
	8WY1uhyMZ9smMgpCqwYxZNfuUTHbENVhdBS3NtNdCrbY1AQCCGPYc8Y/LEnY5dzXteAozimfwlL
	o2ImnIGEN9EvxmRG5EPl8aXBD0c/s+YklB2viVRcLTkwuV0QW9irGgYt/etNjaKgwSxOzDWLTSI
	tgkjCW/X0tfTlf35/zmWOZHA==
X-Gm-Gg: AZFdTZdUqjf6Jc/bau869j+LXlFaBsnrzzPnMHGq/ov1eh0PKxU37V0do16XIUIuGYg
	3zB1GIhxOBrWGUP2bItAdQD7yLVX7/2ca2pVh0ZvErNkQWnbEMqF/324+mqNUb4JIGlCNhMp7hg
	bJMZom95fD4pn3nRQ7mmcNLMxK4/OjIwZTonpBwBIPUQfwdG7QeH5b9BIryc+3WdYgwNwngSKz/
	8bV4Qqu1X1OL32okgncTUZPOgkqa8YAyGKwhZ/51CpQ4HWxArPaZHj/6jY+Bo2MVKNLzg84ZDdK
	vupZCfbiJVatNplcNqGhD7MqOsA/C97Iga4j8x98IKiq+G+hvbPRzbY+Ny6Y6W+rWewUI4iJlC4
	yrt0P5x+kVuGcRZ7HW0jEzKhLPQ3qVgtDCi5PVWPJ0cqs/iZUMCqLJ8FxJ61quodomFkXeE0EFU
	IiWpzq
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr52530552eec.2.1796107514092;
        Mon, 30 Nov 2026 22:45:14 -0800 (PST)
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr52530503eec.2.1796107513279;
        Mon, 30 Nov 2026 22:45:13 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:13 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-perl][PATCH 38/45] libmozilla-ca-perl: upgrade 20261020 -> 20261105
Date: Tue,  1 Dec 2026 12:13:54 +0530
Message-ID: <20261201064402.3934788-38-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0YffADcYJAf3AGOqe3nnx_hrSpWqUEX2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+jzCnKT+711v
 ZbYPxkfuhkZzPxhWXnC4oyI5+D846ho5VQW70xsWRbm97Gjg+0K4APnABt5r/eCyIECa7GZpmab
 JztF3suOVGj2xEI62ZmqosJUzqOE5pJ9r/bEtlm65XAVw6UlaROHMlX9xMD656d2XlkygeD2W2B
 vkeXEeLPrH3hInK7nR0TfYPdD23ZzYpzZgUDDa4Ncj8EgcJ4jspMRy1EkcKK7EON4beVK4YHIF1
 5QvDLRi8oSH+PYzMGHMqC6C+3yn7nBBqlSLMIH3SO/TMoXxK9OmT5JGJWQCZ10ZSMm/JCN8g4mZ
 wPBknlEW9pcjz9/f6+jaBHO9OArEOKXxiShw1LdELbK3aZ0wMAGRilDtIf9hGlSNG5SuyK8MnMu
 R6pKuv6P/nMvf/QGO4eGjppe+oa+KH0eMbiXrcAUyj1r4jedoeftLR3+YWrxDWmjTi/4jPjFwIC
 1KFX9FJphZNMbhqtf5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX0twG0YWvr5Cs
 d2aQSVhjs75JFfJnhe3OVt36WdqnRQJ6O6ogJxcX786iiZ/Cqch2GJ9M8yOCRAFoL4yuUYnPQW9
 bhdlfGLjh2O01nfuKOBpnM4xg6TZFnA=
X-Proofpoint-GUID: 0YffADcYJAf3AGOqe3nnx_hrSpWqUEX2
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e6cfb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Ur8x0pxkjv5waLUEOBsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133732
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6e512d5dccafeda0c9d3fe91dd5704e4b7a9a2b1)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 ...zilla-ca-perl_20261020.bb => libmozilla-ca-perl_20261105.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20261020.bb => libmozilla-ca-perl_20261105.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
index 7a37f9567d..186ae18a9c 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261020.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "1aeed97a463389e582e085e82de03ae0bffae74d46cf8ee4c511341e5508c21d"
+SRC_URI[sha256sum] = "b29dfd05d0f0038091fab9d7a184e8e476bc24fb5de5963cd23d21d262e0be10"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
-- 
2.55.0

