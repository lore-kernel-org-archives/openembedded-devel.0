Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71266.1797931753595223110
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:29:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=GSPN1SEz;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=khd3lfJX;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B4hw1076116
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=uLkoVGIj56e
	X/KZmPLlM3ixpi6jUPjvz1kjNfxUoID4=; b=GSPN1SEzxI6upv4sC1iX4XdpeZ2
	wdelJfUmZC+3U1k03RG0WyzVTPxzMkhmczSXcMrAeuJ3Je5Z9Babt6aEwL4QgeD9
	j7DflcvpQ0OBVATOM7XfD2fx2IyGBUjZnPB6S+eIm21SKnJZat8PRfRNOmFlVXjH
	G9pnopRIof+ZsogX4TRQb9QPSwm8hjfYcijTREjJQj4MnC2WB4/UGoF3TQ4Iq4h4
	OShUGKsnvbNvyxPBPAzCfXoiZY9n8wh3gb6o8e3g4ZIh4X8B8y7a5GsytvEvgkD5
	epYA7u5KKUY3XrVTc6h3C6H6eGedHFIWQhJICtbAr9U1ko7GeJUUbLVB6jA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uamww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso1144136eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 01:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797931752; x=1798536552; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLkoVGIj56eX/KZmPLlM3ixpi6jUPjvz1kjNfxUoID4=;
        b=khd3lfJX1JjUe7VsEgIrYOLVZcNLSNyzE7U6df5KxmF/b/ulG0oWqKw/ytJ5sIwZ8v
         Ml2kj5ZdDVtpyevU8M6Md02AJSf1v2wet0IbHT5WztO/XfFATUH8+FCZznuto4CM89Ki
         1nFc6YU5G2Fr6k1vDVdNU7juLsPd1BS8dwXgsy/ZPTlMuwc76vRrhhfwR77HdZWkqa7V
         d6BctcIuivzBt8u+Hqj/DZ9rZhGjhm/iWZSQBYVERSJnwu39td3fXMAodO2yhIRW9bVK
         mT4z/Cyfwp3VmuGlq66GE0zXCbwcDjwFJRn7IP+nAXzcXMy5xaSIhX5M7BoZQ/GaYz97
         20og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931752; x=1798536552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uLkoVGIj56eX/KZmPLlM3ixpi6jUPjvz1kjNfxUoID4=;
        b=y1dIOYpZb5rl+mvZnRT372KLSBYC7KEZNlyyNybG5bQOSqujXBEjNqQ7ndbq04mfKk
         9+WwZbumAtBHMiGmWg6zp7HOPxl1oYbxW2fP4BmsOmETWaUm8ENzyQKQLjELKQQME9mq
         JZ42tLIbYG1vPERgpYFrce7ILqi76dsRLlSXQVyavIS5rufLQtNVoIIwqj7OGY+L+UnI
         D0TtTFNGalo8G9vFP3DaeGC1WD6O7dFy94LZf9bGb7i1ZF396jVoBuZrla8of2taJ7wd
         jjkHZJRMyXMwd38mE+IwDT5J9qVT2S2FT7NwkvZehVIVCqAkC9uVksRYgQKJaWLDxxSw
         fN0w==
X-Gm-Message-State: AB4q+uFBfGJLOzNxDVD+O9fEXzE3mNtNl/ZwWypl5TJRCD3Oj3cqaFO0
	LUoguqmkr6fGwDz4+aZ0Ed3t5tInwSl/jafe2LXNR1QZAa1k0vqjNm1ZLmOa8zOO7OQIvqI81SH
	i8o3nD4t44QHwbOl3IVZEo8xLacpryRBRIl/V72BMauJCAPTW++UxJE0uik34HQZ4Ne6u09gYhC
	OZDtZk1shLG6FWJBBtf2JrNQ==
X-Gm-Gg: AZFdTZc9LgqX/1ChGfxDLbTL55SkaLlttb4Obs7Rs8u5lp3q+hZAAfFNVyMax0JN10r
	X/qPjLN91fBPswm8n5mO8rWuvwf0QCGfev+f/hE55IL/uMwwaUuJRAKfQeWNmxbQoO897j/2gcl
	ONF7L7tCnYp1eYLKj8EdoqwFcupyH7nGM1bggZNAND40teK2XiFAogY6bSesBInt1wLRaAGEkdi
	E+hxJ8YOvYvIM45Q47567wA8iLw6XKvyBT9HyyDIVqA0UABoKMfyMcmHnMrhBUNTVrY18AyduBN
	bc1rzd9TvxFNm1mJYguMmzHuHoNgS7UgEp27QmHm9zy600O0lXReRhNKM+gz4nga7AMFMJOqP1m
	UnoC32YCcwMCldfayCY9TYaaqaZUp8i8sqYnCugpzcg99SfuITxXuI2WcmfB97tmHBRTqdxNesw
	Y/DUk50KKibbAbjwU=
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr1324323c88.21.1797931752497;
        Tue, 22 Dec 2026 01:29:12 -0800 (PST)
X-Received: by 2002:a05:7023:e4f:10b0:1c7:1da0:9928 with SMTP id a92af1059eb24-1c9b89494f1mr1324306c88.21.1797931751990;
        Tue, 22 Dec 2026 01:29:11 -0800 (PST)
Received: from hu-anujmitt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm20938318c88.4.2026.12.22.01.29.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:29:11 -0800 (PST)
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [wrynose][meta-oe][PATCH 10/56] libyui: Fix LICENSE to LGPL-2.1-only OR LGPL-3.0-only
Date: Tue, 22 Dec 2026 14:58:06 +0530
Message-ID: <20261222092853.1254691-10-anuj.mittal@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
References: <20261222092853.1254691-1-anuj.mittal@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: pGeiKIQri74DZvhH77KsPnfKEcC1yKH3
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a42e9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=SOx_rO6bqrq6W_Z8KcoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX5HNHcDwMoGXH
 dSIPyA2P6Mech1jYMlwyiJ3lFUPN53Ebi+f90Um++UnvRcS6+CYwPeYzBFHdXXRYXGp/bfPHpaZ
 qpfSGKjU6ZvNjU1Hc7sTdbbWUczB+eI=
X-Proofpoint-GUID: pGeiKIQri74DZvhH77KsPnfKEcC1yKH3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMCBTYWx0ZWRfX3eljv4LgDD2Y
 LWwWmK+/7xe3P1sGcJxk/zwmH+2lY6X/oKoBeKaNtGoWmsuPWOPHawh4s0q2Pmc4peD1fi3QWrw
 2reFZ/18iiiXk2jSCGWRz+9EQl8CLm8ya0aHFzsFabLlYXmG8TEImEFyU/8OkpP4NyU1llSFmY2
 HPscCfrlYAGA76CiAGRXvtY4qTXjdRdnlCuBPpuNFflX2JVMvqn85aGPgArjAb8g6Dq2cnnR0T8
 zk4RIFYBoHyW6/gFtlR9A16CUr1rgk1cjtKBxSSC0rjFYqjXYS6nlop9cUWY4phom4/LxEeaZM4
 oRKwsdV0ntsM47rHUNrUThNqZFNHJC7eInPCC/VT23GXrgeNWa1MMJtIdKeD/9ZJCqAbhSraFcT
 HMy9O/M5DwNJRRXcUmmNqQat/m28s7sSedxV75YE9HpaMnyqYKJRli+2hKhFkpdtlDR6+1+9Zmy
 Yg8ELIVANwWxzIJTl7Q==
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
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134806
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Sources say 'either version 2.1 of the License, or (at your option)
version 3.0 of the License', matching the COPYING.lgpl-2.1 and
COPYING.lgpl-3 files already in LIC_FILES_CHKSUM.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit fcc89d9a11bee646b7c0bb84ae528d5b2a203b2a)
[Anuj: use & and | license operators for wrynose]
Signed-off-by: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
---
 meta-oe/recipes-graphics/libyui/libyui-ncurses_4.6.2.bb | 2 +-
 meta-oe/recipes-graphics/libyui/libyui_4.6.2.bb         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-oe/recipes-graphics/libyui/libyui-ncurses_4.6.2.bb b/meta-oe/recipes-graphics/libyui/libyui-ncurses_4.6.2.bb
index d7c96492b2..00d90304c1 100644
--- a/meta-oe/recipes-graphics/libyui/libyui-ncurses_4.6.2.bb
+++ b/meta-oe/recipes-graphics/libyui/libyui-ncurses_4.6.2.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Character Based User Interface for libyui"
-LICENSE = "LGPL-3.0-only"
+LICENSE = "LGPL-2.1-only | LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://../COPYING.lgpl-3;md5=e6a600fd5e1d9cbde2d983680233ad02 \
     file://../COPYING.lgpl-2.1;md5=4fbd65380cdd255951079008b364516c \
 "
diff --git a/meta-oe/recipes-graphics/libyui/libyui_4.6.2.bb b/meta-oe/recipes-graphics/libyui/libyui_4.6.2.bb
index d86aa4da91..4027f81727 100644
--- a/meta-oe/recipes-graphics/libyui/libyui_4.6.2.bb
+++ b/meta-oe/recipes-graphics/libyui/libyui_4.6.2.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Libyui is a widget abstraction library providing Qt, GTK and ncurses frontends."
-LICENSE = "LGPL-3.0-only"
+LICENSE = "LGPL-2.1-only | LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://../COPYING.gpl-3;md5=d32239bcb673463ab874e80d47fae504 \
                     file://../COPYING.lgpl-2.1;md5=4fbd65380cdd255951079008b364516c \
                     file://../COPYING.lgpl-3;md5=e6a600fd5e1d9cbde2d983680233ad02 \
-- 
2.55.0

