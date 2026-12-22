Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71907.1797931747611733787
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=crKjRl7X;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=j2rIiVt+;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9Bna82187653
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9X9Crtv8E5U
	hwmHPsl31hVQZ4Zf4Q4+Ag099Tz3QDfE=; b=crKjRl7Xv2D0QKyhIjt/jlE9gqS
	t4FeyrMVf61CnCSQLkE1eAsiOBw+uFXB0RUedB2RhZI1EY3tHi022wdPxGMRkntq
	TCGgs/FDmHctKs4X6dWawv18F1gr+BON25Eq1bSkmMck+L9opb5t4Jjc6KTxI1E4
	M2kS9ReNOICeHnrDj3RYVRkJn1r7EKmSbZw8PR1en8+b7cZo2mUNkPCmrKf75PUk
	SzX6V3RSdHdkY+eHPuWYVXvxuNoGzSjWbCOXqqTfyoMz7ClTVfiwTn5nR3Z8CugD
	lfCZwMXOMh1Vmq+BGbiE3Ap6J5ysI0+E938L9DQ7+AHfU1aMgqACQEYJneQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4020g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:06 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so1637462c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931745; x=1798536545; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9X9Crtv8E5UhwmHPsl31hVQZ4Zf4Q4+Ag099Tz3QDfE=;
        b=j2rIiVt+T8sz9lLXRPvzjDBgv0z+ywMM98V0qrl9JSGtt5EYiL4XaMXUfco5cQTTpB
         EoZsxqwVBr0cRl8bDTFy3r4zPBAzLCFfFmlO74Hi6r/7HVGUabjg0fNXL8Q0u+tIrXWp
         u5Mj5PE5atYiUZrOwCssKTwMUnkMEt1qwsj83sTA0VjuTKW+VfEJk5CcTcRdABBjQzcj
         GHoNWy4p8wM30r+eqCRrK1/jyirrmFOffkv/VnUjYBjeFykpAS2n6ZCVlt2pBxLh7Rau
         yZ9Wismt+oe1Ss6u8H4wUxqmyCRn8HPRxC9RHn3PdoAAA6gfy3nRm1AitFnSx2tSvB4W
         Jfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931745; x=1798536545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9X9Crtv8E5UhwmHPsl31hVQZ4Zf4Q4+Ag099Tz3QDfE=;
        b=SuMMznMyUQwZYk7WNZwPmBbCbv8/7hj22FRstkZi/2iNQTWiE4J7Zz9CB+HeVODFHf
         Pxmpfi983WbYjnROkSnwMbKwW7sf2O/456g6J9vCXcOzeAk3qUbUd0ri3lLKGLc3ygfL
         vxqS0XoMcSrzZ3DHWBXGRzzK16zIsRFrr1EXiA5dYsAsRGN3Zm4v/rrT9P745zHn3rLn
         TvjnKD0tUTaUH32JOq+g0m6XUptvMYG1YSM34ytAHLJDfsAWPkSyiGwPBOsGkE09RFda
         AkJq6TCkXDcY01f3iXviqBtcE1xwhMqwFDY5jNePpm20XDl1KntGdTL4EC0w9ggV9zfF
         sjOg==
X-Gm-Message-State: AB4q+uHtJD7es+Oyh0+Kz9fMjx+450GYwxwaGUp/yUff7H8hlO8XIZWw
	mPK4pqnaIH/9BB+vRZzb2AkyzJzpB4xSj+RWp+KQ/0cuv4p9h+8QY/WHLXZ6Ukt5wKJycmINqHE
	KwHVuTG3d+ZhxFJ9/46aU5RrbZuIqHIv2lpEOmJf/2MAY3MoMcXSXLBtOgYkA56vt+J+4EcSP9n
	Yqkw4lIjrOfAjGMWul9v11wQ==
X-Gm-Gg: AZFdTZfyz86q0e1hAu5qCmpJOMXX7CoCAZhWm9B2L923qqMCmPs5IDJSwnoJZTQ0aIv
	VAr1bQYBAkYUMqzTAEB0iGhwavcAKLmSgLEKLoAtF5WyhsvGXILONcEm1dO/Hly2+dz9Q9Ud4zy
	I7kKv+U1GjmSGqEZtqiuJmBNOnu39PyXVUvGJ1KSFtfq35JiXnpS50gUqoPybT2/0yuVURaDnTg
	O/7UJA1Sz4KBsNO4OQbsLVZGUPAs4bYR4elJROSc9U5TU41wjO2gwwH9AHJtNMi1lawi2jWR6oy
	AAw87w8UijqBWKC2r9HZUnxNd1Bl3vKq9noQjYQDuoOqj4n1GGnsAMRC4oEFjZ0fg3pLyQ8YJW8
	eWgYDhlEcd1to4t36mCuuD9QXNIz7fQ+GYMrQq+cEq32cRkxKtAVsDT9dikwfmUr0gMMN6AppD5
	EPHOts/MLpXFObZsY=
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr1433372c88.32.1797931745271;
        Tue, 22 Dec 2026 01:29:05 -0800 (PST)
X-Received: by 2002:a05:701b:465f:20b0:1ba:97e5:8d82 with SMTP id a92af1059eb24-1c9b96c8de0mr1433355c88.32.1797931744765;
        Tue, 22 Dec 2026 01:29:04 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.03
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:04 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 06/56] gtkperf: Fix LICENSE to GPL-2.0-only
Date: Tue, 22 Dec 2026 14:58:02 +0530
Message-ID: <20261222092853.1254691-6-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MVfeMQyZzGJf8RKf6jB9TN4uwJ8XZ7Zl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX53N0xZi0LomV
 iWsUELVO5drRVgaFVvtNEtOdQQHVBLnp3Zn2h4AffyMzhgYPuGc4qdCV0zPrc4W76IGCo1ZLIwI
 XeS4gWzMIwgQR/uIjCVP3up5+Y5sGSTlOHp5p5S+YrsQnA0a4sOONvf5kPrTMEuJeUc4iO7D0q5
 KXxl7VGhX6p6PEzi67h7KkJYdbcR/X9/hhdzBJcaCZkCtp9Y7yHLvmSVpooU9KGdpgpnmzQ7NL8
 /+MZxjsLJjgk4Lp6gZxR63R5xLvhwhemuROKBmq4kMJroftNvpHgnnmqy+M15/yFo+IhR0fyK6R
 m42FrlTspsMDOSdo+lvROAqwjW/Zsa9THqP22LDtGQsZsQIqohB/h+r2tk03/yMN+Dz000QblAO
 JAPCzEc7buAJPAw6DZccYX6zdVgMGjNwI8JcDlFy8YwePsf1iHM0YBhspCpNrTLaVEw7Av+qLwP
 mtpMrUAODrKKtRMNK8Q==
X-Proofpoint-ORIG-GUID: MVfeMQyZzGJf8RKf6jB9TN4uwJ8XZ7Zl
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a42e2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=FP58Ms26AAAA:8
 a=EUspDBNiAAAA:8 a=aN4aGW6486_e4wfk6cwA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfXyPReSD0gLl47
 U4bkZOs/bvJ5tG+obq8RTPo/HAki+evuQrKHLIJ5df0WwZDqv6bYqVvK0Lb3xa34T4FLe3lyq8i
 E6fNUWZol0lZpjfC1GerAr9/GS1IvSM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134802
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

COPYING is the GPL-2.0 text and the sources carry no other licensing
notice; only the bundled gettext intl/ code is LGPL.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e52263e08e1dd2986f2ff0f18cc8e9161a817216)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb b/meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb
index ef9b194f9a..815c7985fa 100644
--- a/meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb
+++ b/meta-oe/recipes-graphics/gtkperf/gtkperf_0.40.bb
@@ -1,6 +1,6 @@
 SUMMARY = "GTK Performance tool"
 SECTION = "libs"
-LICENSE = "LGPL-2.1-only"
+LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
 SRC_URI = "http://prdownloads.sourceforge.net/${BPN}/${BPN}_${PV}.tar.gz \
-- 
2.55.0

