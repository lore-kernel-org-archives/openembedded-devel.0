Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5875.1796107493836852501
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 22:44:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=m1k4eXrN;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=HLIMD8c/;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157Jdh3936021
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 06:44:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QD33ZxtArPL
	u4oerJQZ6zKZfnBGw3TAIJYb3sQjBZP0=; b=m1k4eXrN9gkdA2jfFzRVXDfpRAR
	uSWjWHIL8VGPE0D0gJGynMvV/btGqxOcIIlOQ8UxE8BxarfltIOn/th/5WN5oDca
	av0dXu346kt9nxZT7vX1q5dl4dcQMgVVq8mmyBh8YeSvdo8T8EICNSynFNp3btz6
	pIDLf/ZPTQ4SY8t0NGheb3YIYSqTFGShHsovc8Zj23nsEqjkIndlg90TiheYV1hI
	L7IRt7lwbOPG3IHLf6pxuyXI2sf9y37oqBnLoUm42rTKdrLXrTRUfpnjFiqeGhAz
	+sSl3buoza8ejXGRxJGAQIdWGN3W6qPdQXDnIFxqBWsYJXIKIG6R58C5f1w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0be0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso11202532eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 22:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107493; x=1796712293; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QD33ZxtArPLu4oerJQZ6zKZfnBGw3TAIJYb3sQjBZP0=;
        b=HLIMD8c/OzW6JkM90XfRWnlqO9wLnwOryLLP9vLJJtwe1v59M45um8HFgnnUe68l0Y
         54rGEg/pGddzd4KJIjjcTCQHrJwUcbiXSlGXF9sUPoPrtDyC8sBEhynks8sbecqFTZRE
         Rx6KHF47ZVRx8fNI3iX57MLWQtekCt11NZmEStTpxGCec8fU8A53U/KrC25WoWJm0hox
         fYjIZ9LB2UjDv9C64TZgos5jOz9uanuIhQNNsgL72I/RlV11ch0Vu9MtS6cFIIlgp5cS
         zUNyVcZFuBuQ4qS7j6s426VxERf5mFHGRIczJFwaOVWjsFpgt/mZrVSdlB2rIQ79+0Zy
         BSjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107493; x=1796712293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QD33ZxtArPLu4oerJQZ6zKZfnBGw3TAIJYb3sQjBZP0=;
        b=mjCKANiagOEMzEX9QdVdTwseuoVik/c7ZwoyxYBBzqLzMcrbHipCTHKXnAx8p0OJU6
         dymbX0/a9JJZHX3krKf5x4DbrXY4wazHR3DbudPyabY6nIMOpQ0bs+JZgSSwo7/CPY0B
         hDKVeOolyzmhy3ajfyqfMc0DespAENDaJoZfCWO/C9iTh6sBeth5zb4BReE222rV9xhN
         /mpgaNrB99MyZMoSEkLBiqXR+qyfnGWZ3LdHsXliuGXKVz2623ZBUJKKYpASEpdhfIsi
         iDFQIZXqnL5HA8Tw0rRRxl6GX9yxgxxE2NHeTjAHSMwCRMOBVlaPxzkj9qXY1qqJC76s
         k9TA==
X-Gm-Message-State: APuU4Z/iHxkTGMSZMUEXtfyg4v/sndVC9xjTRkgj4M1GrjemiYRMvkGh
	QaHXwhb3pUnnIeyDKReYZn2vFEL0/FbkoWe4YAcue45S0JOQFPMZsAs3nb2LLMbXhpk+1F4dKhF
	m/eMQlUQWdxrJTpF4XDib3Bm9DoFHjA2tXTp3WNgHXkjVARuOmTUwxStbwVegeIGSgvvXyEVots
	vcgcJOKfyT9RVNYoklJpmyJw==
X-Gm-Gg: AZFdTZf1QXw9pK9+7PLx82QBuEPwHDqkh3HHJhbUhcz41BauyF0kDm5dj15LqiDnL/2
	YDjPt/mgkCGZbqT+25tZSGxiaJ8aw14UM2lVRx7efSYZ8owWe4gVsTXTltn7XyJtU/fTNpH/nqu
	VeG2qiY3FhGG4v/BWNsrRpOFLDZCC3C9snxvYTug0oHC59640FbDxEN8BynPD8I36QpnsnnwsUN
	HAu6FFpLTPj21rUKlTnvpPYlwcPVkhKk5CHbeuWU18KX1lJITZoaYzO3DdZgqMOfoBfbW7S4vaI
	QC7d4tJGW4qGWIO7WE0H8WQFkJkzgbzCKtrgG1doUhje7ELd5JxQaH2kk8gK9Rj5X4SvJGT9xES
	WSh3SoNxxkEmlzo3xPeonrzjsbnMd2C9dNUuC6bycZiQKPIEdGFSei+Ayfo3Uk9SFp43xQmfrUA
	SDsUye
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27638275eec.15.1796107492699;
        Mon, 30 Nov 2026 22:44:52 -0800 (PST)
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27638258eec.15.1796107492181;
        Mon, 30 Nov 2026 22:44:52 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm132830468eec.11.2026.11.30.22.44.50
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:44:51 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 25/45] libsdl3-image: upgrade 3.4.4 -> 3.4.8
Date: Tue,  1 Dec 2026 12:13:41 +0530
Message-ID: <20261201064402.3934788-25-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
References: <20261201064402.3934788-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: K9NCcm6L17jwexnhyCJWjS7d0zL-VqP6
X-Proofpoint-GUID: K9NCcm6L17jwexnhyCJWjS7d0zL-VqP6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX2Isx7PbiJJSG
 KM0WtfcYXmOrYUwRvghAS4H3ivh/PIl51+DTXr6wDua4TfEFyQ6h9YhqLbmDZJrT4OCD8j8nCZN
 JV9edJoqAUNMsYDTYEcEgOjTMinGdkU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX7q6ckxIqm9hQ
 IiTn6ox5Nmeuc0MZp4MPHA30Zv9Ikn4nRqnHKvedU1+6oo+UhNWEuGnbASWpOaCRT4YxvBNPGow
 yErlu//n9uzsBqUw/FGcTFMrnqjMY+RCYsI+5ujGO34lT0I6DgKbZafEpVyLQYeAf871ws6rUFZ
 RSwItu2dztKK+0yYO+P6uiHMuDh9Ca5bfOiHqXjdhGSSXMDcpeARblElUyNHOxOkmIYorn3+J+v
 F5G2PJuyMTTuyIIqzutQQq944HFEuACj6c02WnulGZRO9mWF+7xj0JyCfj8KkIyvV7c+C/IoSGP
 Ey/XnRDwkx+VZVAIw4cJ20OrtoC92+PFO9D4+GGKbIUY/qFTC+FOa3RnnqjBmNSwN06vpqlgSfg
 0y+MmmOnBjEQZckCf9hGaW9gBalx40rSARSxYVVxv+j7AxtTKY5KxK3V89ZmmdWtt8ME7JP4nSd
 48gJnwnxNGSdSi7cEJA==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e6ce5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=NEAV23lmAAAA:8 a=XwlCFw3XF3-nVzZmKPsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010026
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 06:44:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133719
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e0b30fc22ead41091ca13d50bb46b9bd172a67cd)
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 .../libsdl3/{libsdl3-image_3.4.4.bb => libsdl3-image_3.4.8.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/libsdl3/{libsdl3-image_3.4.4.bb => libsdl3-image_3.4.8.bb} (90%)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.4.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
similarity index 90%
rename from meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.4.bb
rename to meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
index 3953c6314f..4dd1cf5447 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.4.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-image_3.4.8.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=df8f4d887d3997f6e9cf81bb7f43dbf7"
 DEPENDS = "tiff zlib libpng jpeg libsdl3 libwebp libjxl"
 
 SRC_URI = "git://github.com/libsdl-org/SDL_image.git;protocol=https;branch=release-3.4.x;tag=release-${PV}"
-SRCREV = "bec9134a26c7d0f31b36d6083c25296e04cabff5"
+SRCREV = "0891fc30428b518e7d018677bd6fa95c1a50f4c6"
 
 EXTRA_OECMAKE += "-DSDLIMAGE_JXL=ON"
 
-- 
2.55.0

