Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5892.1796107522839506227
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:45:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=EQW9JvUP;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hEoAEyx/;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9vi024667
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=16F4wGRoLNe
	krEubnr8PNC5dd5wvRIxllir7ZaE6ZZs=; b=EQW9JvUP7wNsFQCzPyskQnGUPcx
	HV22xz6H5wzSlNRXfPN/IrZg5YJV5lizUgY0Ala8S4J/feq01mjXz37XGQca+cvY
	b6v0a5ABK89+EHoFOQClUgaaRv4I6F2hYN6sGD0un5e8znus1TWwfVfdKJ6XNGsE
	5X+Zgh7o3HkVOcKF8GNbtfAtoVIt2JLQNLm1Q/RsdwLpelHsoCKGwHzO4hnQH3xg
	FHm1G4N3MaSRQdP4BOkZQF8M2aJQo/bufnH3EHKQOzsQUGbr6zsr+lm/eAWGzuzk
	osi69qifUgPuacp54/pFPXrwmgI8bxLpco8HYVVkrg8YzSvITD9ztbgD3Cg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgt3xr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so10525445eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107521; x=1796712321; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=16F4wGRoLNekrEubnr8PNC5dd5wvRIxllir7ZaE6ZZs=;
        b=hEoAEyx/cAQjUMET79c80xJT30P2NXIctXL+nXHK+Vgg9tniToqYPwRGW8+y3G8Dmj
         iEMI1k2jkUrOSS80H3Lz2IBd+zVMX8lbW++Yki0h3OWQVBBnXxR/SRsqHBj/1EH5ucFz
         j+JeUwP1yjbagchototTc+iOnW0xXJ+MRvXY//xmmJlI5HJM8NYDDQx4VVmsrRmeGsky
         +H9a3bTe/Q3rM5nH0/UCGW+HkEyJ38WoJA+G+Ekq3/fba8XyuqGkRwILEu6eN+Y6W8eT
         hnTXNX/Fl/tl656PaM3AgpqylMkXcX+8u/Pb8Sx9h3mTYzscNy63RAn10UfAuNUp2jtp
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107521; x=1796712321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=16F4wGRoLNekrEubnr8PNC5dd5wvRIxllir7ZaE6ZZs=;
        b=ruzqRZZ92ATVoIZZkZjpyyVrZp33vrWCm9VS3q3KBKZTiTEyHm7otLPOPiO/kT+tgB
         jNUwK/tYjqvlFpw3xh1LznKRPWVM8J8ncO/KjGzQ/QXD+bfW8hxNZNiQr80wik/lChG+
         NGH5tV630ImIZxDkU3vlL3BI+78a4scB2jUZ32BbbfX6dBVAy0KnGT+L/NVCdGTS4iqz
         I60p7a2lGpPosfVLbUrUTuSA2jL6sX6gW4eZuuwZQaXzNcIH4vcaN5uB0G/KfrMXRsn2
         TGKHZK5xGfF1GwuwM4FLdrsySkna6L+dePmT10C/XQmSWlNq+c8aR1HHYvOev81+fVY4
         b6iw==
X-Gm-Message-State: APuU4Z+yJ7cpx9+/edoZgX598p40yMvPIB5Y633gNJjOxzz4kPNTJ01I
	k0xwqJseUJH3GnwL6AuWBuv5dPlWsNCKfN0u8qEVevIO0V6BP4mdIt67s5UxnN2BUBebe9b18cB
	xOQMllSgnUf1WQNypEqPbVU2FdAgadnMfOg+CnjQTZwrpkh50BanCpAjaMVIUyR55yX5F8Wu7E5
	ryprKN34rcgjxL9TdTVkAksw==
X-Gm-Gg: AZFdTZdlfsa6HbLdzxHjS0aK7i+dST6WT1MsSz7JjFte+D+FbnB6WvhS0OsEuvrXHEW
	XHKqcTuNiV/pYbCGysKAwGCevphelLfvzW0VjVNguDEv/MLCQ7KZbBVmFraArGpVHcnPceO3/ts
	zZwZIKhDzN5dPpD+dj/n79LNkJ22pUeup7tpAQsl+zvAtPsFFw0+9FIb7H/si6bGARZ5MYZvff3
	tYZxOtlAa/tOjKH0AurjNjBoBJEL4U6/viuyPsXoq2owsO9WjKyjStPD4mtSHtYLPkq3/629TD8
	BzMJdEqDHKUkd+JViR7cTBVexHweu27QFT9iYUIMB9iGi5o4phMjcYyOx8kPJBwWZGnYV3vI/cO
	DYN6i9ZBqxV1EVMnxZNKpvhlPEt5zaaYy9Weg5PvLjHQ8er3XnwZjwKBu1/Z4CROInPT5OsdVq5
	CxnBoC
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id 5a478bee46e88-3856c5b58e2mr36645108eec.3.1796107520402;
        Mon, 30 Nov 2026 22:45:20 -0800 (PST)
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id 5a478bee46e88-3856c5b58e2mr36645081eec.3.1796107519795;
        Mon, 30 Nov 2026 22:45:19 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.45.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:45:19 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-networking][PATCH 42/45] relayd: Fetch over https
Date: Tue,  1 Dec 2026 12:13:58 +0530
Message-ID: <20261201064402.3934788-42-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7EAZpjD3MsWY
 bLYR2e3fta4vtVjpiHPFOzfF5RvhPW+0HSCPgkgoSrnBDxbqewnH6bnHPezvh5RksJS5zcVRbxZ
 X1s/tOvOwLmfuiN5Pjf99CIi1p+K6OGzJhcaNb/verSs0twkCH1X6hb+QJbRCzQDagFV9PCmQpW
 u8vdzAKI0ETLq1rSN+CPAOBEbYknJoySnsPMXNsXqKXt0Nd6H72pTeibxVwQOW43aZ/GuDhoLdx
 Mmzwk6QgoHP2oJRZOhFMvAAY101NM06aeFKRZzEupVzzgbLaWei25Skadk7ph7PpMrme3CNQPxY
 3o/+vPqgFXPntPC1vBtMoizhCL4aVIZ7z3Kfo4H6+nm0xC1l1IXXktvj4ej7gul4m6TdeV565mi
 2US/ff+lKi3PDW2fqM1S9iijGIU0IZW8wzTysOVsibS1T9ytXEZVw3kUK7wW662EsjqOleNB2DM
 xs+eQV2amZh1OkvNNZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX1gal7dyxT5HK
 uUzjYjvAj054e6EBXM7Cm+X9d6uYmPpbIZOnnzbPAu9wTCzbrxPcMnVDV2jfP3EdDHuTS1ds4hK
 PevBNNly4xPxuV58aTlxz7hp9JdiHlE=
X-Proofpoint-GUID: g9Ci_HywvasZc8zpoHC04yGyaqy7SHoG
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6d01 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=jdP34snFAAAA:8 a=JWSxxA4GfSP8bNU57asA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=jlphF6vWLdwq7oh3TaWq:22
X-Proofpoint-ORIG-GUID: g9Ci_HywvasZc8zpoHC04yGyaqy7SHoG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:45:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133736
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

git.openwrt.org no longer accepts git:// connections.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 517ba777b580439d1a8f6c7d512dd016ecff7525)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-networking/recipes-connectivity/relayd/relayd_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-connectivity/relayd/relayd_git.bb b/meta-networking/recipes-connectivity/relayd/relayd_git.bb
index 64ea4e798a..fadc12ea4c 100644
--- a/meta-networking/recipes-connectivity/relayd/relayd_git.bb
+++ b/meta-networking/recipes-connectivity/relayd/relayd_git.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://main.c;endline=17;md5=86aad799085683e0a2e1c2684a20bab
 
 DEPENDS = "libubox"
 
-SRC_URI = "git://git.openwrt.org/project/relayd.git;branch=master"
+SRC_URI = "git://git.openwrt.org/project/relayd.git;protocol=https;branch=master"
 
 SRCREV = "f646ba40489371e69f624f2dee2fc4e19ceec00e"
 PV = "0.0.1+git"
-- 
2.55.0

