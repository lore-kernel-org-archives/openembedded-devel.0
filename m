Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71287.1797931790236221482
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=RodYFqUA;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=hddH0exa;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9C6Lj2794439
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GTf3RW5GzRA
	W9qUTnSnTCWZ6w/4nN+rCQeZ+esx9uhE=; b=RodYFqUAbvadQe6Qu5ZNMdniJrR
	PkbtLZevFvYYucc3HnQf/LtZoPHagN088Br3SAMbbKJXtgDUYJNZlHc9pvOPxVqA
	K1flv2b+ODNIklz0LK0iWuz/0e/jKa0I+c5YsqGW+/wNhJ8yTgzrIE5uYofGDJKt
	YRK5Wqu6Ky8hY6JGQdORYT3+4oxJV6QWKsXHY/a+Kv8izY/X9Mt4LGFqEVAAlRNi
	jp4g2ZmqxQErLGTPwULymVxOOCth41iwGtzxW6bzZzVl9ERkwEYctnjS5ctoZ/Ac
	/vrFCvUJPx0Ud0Ifp8ZIPLnKUkVJ8NH4/LHPbZ1hs9auATy9w0kiXIXIVIA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6jbbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:48 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso810087c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931788; x=1798536588; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GTf3RW5GzRAW9qUTnSnTCWZ6w/4nN+rCQeZ+esx9uhE=;
        b=hddH0exa6kN8tZH5jVHqrcPLy/Aoux/MA0sWGJazbKeQmP1YE46uFluB/0+CDQyrjy
         qPAhQUM578XlBJLtAYDyygfZZwIRC25O8Gk5wEQX6oRbvA6AbzGt5qYCoY54tmMIaNR7
         LqLdbWTWkMl87syB4ZtjapG7GIg7CxTsDnSd6lAJWxZaUtpqqbNC7FM0n2hbdzx64t55
         VWebYH0n1XpnxDC8l7O7apkO69u7THoY9q3o0o/mkLqJ0KVW6ftHBYiKWPoZ588NbZRS
         WTB6r+DksP/G8V10r69QLYtO5tEcIAgklu5hYtJ284GuZVd+pWugpSNX/dW+VjeHYxhG
         gRGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931788; x=1798536588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GTf3RW5GzRAW9qUTnSnTCWZ6w/4nN+rCQeZ+esx9uhE=;
        b=KusWKust4ToZ0+IlrMNEVEpwfHt/l/PyhHxL5SeJBLLs+CvcjVx98elSLQZ5dZHAGn
         P+iTv7mFqimNb4pi/rxYDRE+Sy2pNhZgj+x0WNPhcK/UmpBiAWb7XAMPZqkjfVActqgN
         wGn3K9qovYPIBMutdZ9g/phNdA8oSn4QHv0us5IJ8ivXqZ26ci8sGuc3VA1G16RRUvap
         I9wfz+DHETv8XN1P20Jbv8mobD4mUUULW3faZh/ZE6tWaESUy+9rNkt+98TbldZ8tnIy
         pUXvdA69ZlICeMGNwMO1DU2IHiXAL2qQVhvBjuI3YYrQSbMTs7R9u1QVzRkXd/WZd2/n
         LUAA==
X-Gm-Message-State: AB4q+uHdOA2EKRZhw0Uxe4B4zTiBzBLnMP4U22OVo88Uk9sWkM95pQDG
	dbJzsvSz/W0O1akHHGDXgy5MFkAkzHzdAPRIFMREggS07OBFxFABRee51vqsFEYDuc74p2SHrZd
	z7Oc4Q5nPUNIwjTMbTjdjtg6sukLgNxSYsX9kczYIIdxy1d+NQZH8v4BoHuaJ5F42lU3uCzUnT8
	U/1kpfn187KCRus/C2E+zyhA==
X-Gm-Gg: AZFdTZd3Lg0Djfv2VtnBAtyIitvUbwE3/z3mT1dtDWAAopdzvvlc9yCWYo+P4W9k3cT
	DFBqos9T2Hb8PEoINZQbd13xaIwW8GncDvYutiD7mZGz1Yq3/elsHu36Bj95VnU+Ald66YcaZSm
	PbQPl4krP/Qh0DoDtx/8WC+1VhiLcfBd6pvQrhDpzB6c5uQwmy9f9DX/jiExHojYlDV9sn2TEzw
	uycBPPUnHvJOldLBV7JR9mmZn6kjihzB6hxK+o2OUHoOPJCQ8SCESAi7Jz6tuv60pAyN2jiROtb
	RnlU3/yxPXPIXCJocVhOOY0QwFwMgfh47xxwFt4KmZdQwGTrcOt3i9IEfRv/tWSh6Rpert1oIvA
	NkLW+o4CnnYLwhvhkNX7IJjzYXAHfbIfbYOzMbg/y5zPnriYe3L48/i9Mc9Fwj8eKror7uUkrJE
	aCChX9sh7J1hIdHCc=
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1319245c88.12.1797931787965;
        Tue, 22 Dec 2026 01:29:47 -0800 (PST)
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr1319226c88.12.1797931787443;
        Tue, 22 Dec 2026 01:29:47 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.46
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:47 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 34/56] libsdl3-image: Upgrade 3.4.8 -> 3.4.10
Date: Tue, 22 Dec 2026 14:58:30 +0530
Message-ID: <20261222092853.1254691-34-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a430d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=q10woC8W1w-cdHk4qjoA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX5zGjrHxDbFz4
 ukT1P9sEkE/YgRuq4Vghjm8FdKtnlv9dOOhp+kJVCXLmit8kZxGqZO7J7yZ08ZuYUT+GE0Clkp0
 2v5IlOMVZmfxuyYvDGvPFiTP5a6Drz0=
X-Proofpoint-ORIG-GUID: vl7dShnpOWw1Op_EufBaWi5Z2EeTW8ak
X-Proofpoint-GUID: vl7dShnpOWw1Op_EufBaWi5Z2EeTW8ak
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3p1XM0JDZlpB
 lxqlBWQocJoaT5AOLnL1QfeKgzSEwQWMIvO4/rnfoLW8WAY4FNro42juNPLRzQ/W+W9UGHLv2q4
 3nJ1olP2q9XKfW7rx/zaShhqW3J45tDtYJvwTDlz1FoDoAwsjbKxaji3wK2coFDUjfLZ9mxc4rF
 DXJD5HUtLMGUkoIC3cQFcnVW4e3ejE/fbxt3Sd/LR6g2Oxtuqlx4WpJnvyJCi0w+I5e6p9vUgtr
 go5tVQWJXNVlmLgBDDl+Cpsx77UzIkhqnjCBukxsB36FbhhBROM15No7+fIX+QnlPZ4nkQghO65
 DOseia5VQGbpfSCBmyHpNuH/lNAQrkSBbPrqpqvOne1X/6x5NM0SvRUdPakcz+aRB4exYRFw49O
 0T0wsjaEx4u1eduuN6p2DSg9kWY8Qq1R7ExGzHQc42SZIdtMblDGPXW80+iHNq4SihZUK2O5PE4
 445+D/dRQkkqY9wgWuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220020
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134830
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Stable bugfix release:

- Improved bounds checking when loading XCF files, fix a memory leak on
  XCF load failure; fix a potential out of bounds read in the LBM loader
  and improve LBM HAM image validation
- Fixed loading 16-bit grayscale PNG files and grayscale PNG files with
  less than 8 bits per pixel; handle tRNS and grayscale in animated PNG
  frames
- Upstream now notes that the library is only intended for use with
  trusted content

Add UPSTREAM_CHECK_GITTAGREGEX so that only release-X.Y.Z tags are
considered (prerelease-* tags also contain "release-").

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 45de128717aab1ee4c11d26e98ae7c1b9945a3eb)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../{libsdl3-image_3.4.8.bb => libsdl3-image_3.4.10.bb}       | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.8.bb => libsdl3-image_3.4.10.bb} (81%)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
similarity index 81%
rename from meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
rename to meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
index 4dd1cf5447..aca72a73c2 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.10.bb
@@ -7,7 +7,9 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=df8f4d887d3997f6e9cf81bb7f43dbf7"
 DEPENDS = "tiff zlib libpng jpeg libsdl3 libwebp libjxl"
 
 SRC_URI = "git://github.com/libsdl-org/SDL_image.git;protocol=https;branch=release-3.4.x;tag=release-${PV}"
-SRCREV = "0891fc30428b518e7d018677bd6fa95c1a50f4c6"
+SRCREV = "9c8724d8d375b5576571ab1da7dd4ae384406308"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^release-(?P<pver>\d+(\.\d+)+)$"
 
 EXTRA_OECMAKE += "-DSDLIMAGE_JXL=ON"
 
-- 
2.55.0

