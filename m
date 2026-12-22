Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71260.1797931743565061530
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=joYbXDnX;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=dkU/YoAC;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B8r21076250
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=heuQY2KgJBd
	c2HHg0r6hlqNx/75G7rnRc1u4Qa3Pmlo=; b=joYbXDnX9C+n79YwSQPgzE+OjvC
	VEQncpEKfIeZWjbs5vW8mF1SQcsYI9Cfd6uRGZHpk54bEwz3duKvOlhEMxm13Ns4
	6gJ2MfKC6H9GxxVUOSqHx1IhYTOQ26bvMgrCGiWY2lMvHyhDtNBdlap5PCK4izQR
	ALX5Q3bltlmXF4YT0Lu9fCzfEe0SEu0U64aZAwcqcFjJaUNXAt70OVCgpsbrSsVV
	QX7Riw4qdWiojFwjm0H7/SUKcSvX/Jn++Wdg0mmmZcROxmQd/Dpu9tQqdA7xXoPn
	2bTXi8oL7mfDgoYeqWFffovRLoaEvIScaZLLNNsKK1txRyVJ9KlD164br/Q==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uamw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:03 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f81059so352301c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931742; x=1798536542; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=heuQY2KgJBdc2HHg0r6hlqNx/75G7rnRc1u4Qa3Pmlo=;
        b=dkU/YoACLl1IMk4AMWG2Nx/3Bw8oj28iB3sUFS3qY5WsseRiQymzDVjMff+Xuh7w55
         8F2bC/HNcmoQarzBJsEHu81mib9Y/lOox7W72C55aewhVKHzRt9a7zGgB1vazWln9H/3
         iyB/8KltYzIDSTaCDZWWUrpVt4CF5+w869xwcJIVnEq5pk40zJ6SuYoSqRJlk1NpTwAM
         R4Cosm3Gidx2k2YV1VNm6pUgWVznL5jcJcsxpMNKY2S7cAYeGBjUdraSzbGVGdpQSjy+
         AkriKy1S53o5jZjYZRE/HPNvKCgfVFForyOnbC/Jh95uNnNYV+W9MPBoJ/UyAs6jThhH
         0LQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931742; x=1798536542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=heuQY2KgJBdc2HHg0r6hlqNx/75G7rnRc1u4Qa3Pmlo=;
        b=KnlT8qtRqo8SEHDKyPsdPhkKhO/oS6feUVvZLakMjXMk9aiJl0vXsS6MGAtPvmhQK3
         oG2a1gGXRx0+NAFGU5/Q7DFPIrCWlyPlslsCFd8MO0GTm8cfx113uR58BWA1ac3uEDW+
         VcBnxUU31ad+Z8/qWW/znpWh+qvTKfmFeZnv5mx3kWT5BM2WDaFVL35TYixwD0LTvkxj
         zq0pK8A1w6FkJ0ZuMux5WMM3t5vG34uQgDJU+VzJw45fGAstd2/vqbyu2gfb8F2h5ElH
         SCyZDUaMo7EP24qdsb4VPKKy+NKBqN8YiU8rLkfoJyfSfLCjsRR99Exxp+6Z/jZ+teR7
         TE2Q==
X-Gm-Message-State: AB4q+uEErW5398xIB1d55mwPjPLkxMf3DKKa9sXgN8VJtx2D7BdF4NJy
	41HufPTAsryTYHfEtb3cmJIA2T+OmukArrRlzen33NZV7M9BPMvIpY3sfBOzczTTYIZB0Ow3hwJ
	j7dwkZpMy9EDYICNfMqC45LuxZb5g9pIC2/wvwcxSni+VsZ6qpMh10PYVAeykTmQY4tI0T4+LPs
	95czEqQW43hvFToeZsUXTrpQ==
X-Gm-Gg: AZFdTZeCpy7Q6gf5lwzNwKEQMGlZDRfMhlPrx0kyr1Dnutbu6C53ONLbPmQFDD5WeHG
	/U78bs8w3ktuXhcZAEQbUm7sg1mzBy8xydwRTPcguIeTOV8hv5D0SNdSBnIPaiRgM/syqi/rI92
	WT+6sFx3EbrqLU0nxrFj6uIcUMQZoaTRkVk8fLzh1tm4lhRYXZ7/adtqltRvcqbBY6TjcwarfkP
	kGsDva6vsPBQvjn0NKFZN5ESITLWntAQ6hD9lLEkSfj/nV2N2qMRhI0scx+lxO3BN5yIntwADtQ
	mtgNTjlPgKFnmY4Bi8MB53+fRA3epc87oWtCDNmjCNh9Dumodz+duFilKEM8z9zc8eu5UnBXBib
	MV62gZf/jFQ26cN4Xu4NvdG65KuOfjSm+EBH62tUpACpxtw/X8sp81KJiIJ1vIsynijnP8Y8T2f
	PqslqT5k6RV/qbSqw=
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr1444892c88.17.1797931742490;
        Tue, 22 Dec 2026 01:29:02 -0800 (PST)
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr1444873c88.17.1797931741921;
        Tue, 22 Dec 2026 01:29:01 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:01 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 04/56] ostree: Fix LICENSE to LGPL-2.0-or-later
Date: Tue, 22 Dec 2026 14:58:00 +0530
Message-ID: <20261222092853.1254691-4-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: j5A_ObYji6YO8WSdJMxhcXy54sgvfGM6
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a42df cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=UXIAUNObAAAA:8
 a=EUspDBNiAAAA:8 a=0Qf-pORDfOhSPoFDOIkA:9 a=vr4QvYf-bLy2KjpDp97w:22
 a=a1s67YnXd6TbAZZNj1wK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX4E7j/H7Nf2gF
 gIQ4JEqPu1y37LWQ+tFr7Sx8qLps624G4Bg0vxD21MHHzSQirIWI2M6eqr+ZaQXlvnpwqEC2nYO
 FD7YbMa1JR9kccCubSfU3bYR6CQTxkQ=
X-Proofpoint-GUID: j5A_ObYji6YO8WSdJMxhcXy54sgvfGM6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX8+vwxtEwbb4A
 zZyXZYqzXK62Lgu8uJlGZaDQ+0w5ov6v/LNxA+ZdEvJvXU62dDxQQrxHFhlkUq7yNRB7L5ygmrp
 Hux2xhs5KXNiHPVWjceccZxWDjNXc5Q2WWgNRV5L8NcX3rLXdxthsY5mSHFX98x5P9ORCIcGE8j
 4vFZDpiD2wdEbifEWkW+sDlHBjMRIEZK7ZejTbqLTFijCqYCoEKpirF5Wco7fhnc1/Tck9bg+EZ
 O6pZLoKk7bbv8ORY4Car4fTgFo1t1tgDxke3/UYXAPix9S9NsypUiaB7KmN9NbKNomZSoK3B6Bm
 7QhKvFFJqIgkRLJdhPnPtJpVSnqJxwaXZM63DHxm77ET0I5FgHigETMRi/3ekXa4DSO8tjam4hw
 d9PVaCpyPK+R6Zd7ZPiax15rxan/tMA8eAbAqm0L24gmMF+XtFIayjt/rkkAwhGV5lpSeF9vSCt
 25/Qjjbqd6fVipepdXQ==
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134800
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Upstream sources are tagged SPDX LGPL-2.0+ / LGPL-2.0-or-later and
COPYING is the LGPL-2.0 text; LGPL-2.1-only was incorrect.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 8733011bee954d15d9d3fea2e5f82aaf5eeaaf4d)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-extended/ostree/ostree_2026.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-extended/ostree/ostree_2026.1.bb b/meta-oe/recipes-extended/ostree/ostree_2026.1.bb
index af726fff12..d4bc36ee53 100644
--- a/meta-oe/recipes-extended/ostree/ostree_2026.1.bb
+++ b/meta-oe/recipes-extended/ostree/ostree_2026.1.bb
@@ -4,7 +4,7 @@ tools that combines a \"git-like\" model for committing and downloading \
 bootable filesystem trees, along with a layer for deploying them and managing \
 the bootloader configuration."
 HOMEPAGE = "https://ostree.readthedocs.io"
-LICENSE = "LGPL-2.1-only"
+LICENSE = "LGPL-2.0-or-later"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=5f30f0716dfdd0d91eb439ebec522ec2"
 
-- 
2.55.0

