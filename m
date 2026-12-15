Received: from mx07-0040c702.pphosted.com (mx07-0040c702.pphosted.com [205.220.184.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102322.1797348108849508673
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:21:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@karlstorz.com header.s=S-DKIM-20210427 header.b=AQpNhn+J;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: karlstorz.com, ip: 205.220.184.135, mailfrom: prvs=2809c0bddf=pascal.weisser.ext@karlstorz.com)
Received: from pps.filterd (m0267679.ppops.net [127.0.0.1])
	by mx07-0040c702.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0hK04051484
	for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=karlstorz.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	S-DKIM-20210427; bh=/F/r1yBg/6JQmLAHNuNUcV+t6URbYTc93F+iBCRX8fM=; b=
	AQpNhn+Jp2pRCInouzIiCtWDYOI1oAP8N7r7g8rgRzzcIsVNZMQF0AixkuvHLhT+
	iuTKVrH7UWahbzlyqr3HibqwuuC5GHWIZ/XTS2gEPlkPI919x1wH1XT0nvvsO2W/
	0R1/SZXa6ac2Cnp1S353e/KcwCgiPdPNlIemMf8IWM+UJkoznCdmexTaFbhHR7pV
	R98iN6JBN7aCdCOEXf9bBkIjkhtJ9nzkVzkkyj1IX1BF5jbYeZDJ2r5J4yICfM3Q
	k9Y6jCbb2rsj32D5BxVdsE6pFBbAdHHsNhxCcaFZnAZz6KGZatlOm9ajKq46fo5I
	LwGvIfv+QmFV7b1+54bHEA==
Received: from tut-ex01-pv.kstg.corp ([62.134.76.232])
	by mx07-0040c702.pphosted.com (PPS) with ESMTPS id 4jk1fn9p1d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:46 +0000 (GMT)
Received: from TUT-EX01-PV.KSTG.corp (10.0.10.190) by TUT-EX01-PV.KSTG.corp
 (10.0.10.190) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:21:46 +0100
Received: from TUTN-GJJX4N4.fritz.box (10.0.10.41) by
 InternalSMTPRelay.KSTG.corp (10.0.10.190) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 16:21:46 +0100
From: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
To: <openembedded-devel@lists.openembedded.org>
CC: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
Subject: [meta-oe][PATCH] xmlsec1: provide actual license file via LIC_FILES_CHECKSUM
Date: Tue, 15 Dec 2026 16:20:37 +0100
Message-ID: <20261215152037.185866-2-pascal.weisser.ext@karlstorz.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152037.185866-1-pascal.weisser.ext@karlstorz.com>
References: <20261215152037.185866-1-pascal.weisser.ext@karlstorz.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=bKCDs/+Z c=1 sm=1 tr=0 ts=6b215b0a cx=c_pps
 a=OToaj9FDvIz41JSycRbD4A==:117 a=OToaj9FDvIz41JSycRbD4A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=DBWTBMGyQNCzyBkTEoZL:22
 a=Mf5tFF2oQ1p1YQ6vkpes:22 a=PjL9yVGjAAAA:8 a=n9SCklZpAAAA:8
 a=93ym1boKq1AtgF9E_-AA:9 a=EO-MHUxLLT6bydkwyJ4X:22 a=MDYma9B3dblYkEs0OMj2:22
X-Proofpoint-GUID: evGWhvAjNO8WVzD_nURLeI_cjqQt0Iz8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX3MyLoDmoCWyy
 wJ4VfhI2TWCQV8gdCZLTcnth4ADT3mBQcnVQQ81L05/lJHzfxbE3sml/1x1L9wF6Opx0T2hcVLu
 EJvIVhqr1vFViFTbOMFM7g2qsG7Uadm7rTSNV9EIXBuKo5ERKA5XY3Kx4SwMiTmKtnJ53MD8FAZ
 RaBik8YDHbOGFZ6kbZ/kNNCOSQ30cOF96zJOljvEDYIGqy98JryWF4wBLF4o4xmPFPhljLprHvY
 OHrgi3NBbjm6/VK8Kn3TuONexrpIZZ7z4kVx00jR/64gx42X4dl9R9gH4kpY4RUOL9ZDCcgEVvq
 fftN/fVQxCBhFP6l6X8ahOdw7PHj94qtCHjHwUBBFB7MMpS6XZrmCKRD35f3m8tQ+hNHWY31ppa
 iTLMBdX6gJAhNTOjX51ZHs0tDZqv3aZyPDc7WOv1Awk3ICtDyGD44i4Upm7K9BAjGrKimplI7Cw
 MoF5hX6pnOIBgOo2NfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX9nF5A26XYwrv
 F3RxxBf9Rg2aUkIIdgMS3qSIc5yhd+vQoxWdevQYZO9vftxolw4oHEkH1ugB0Om/LYlnYEmeLtP
 qZvFu88RtT+5AGsXMNpSZFAaLTUaIHHEiY3P5PQdv1Hu90twPOUm
X-Proofpoint-ORIG-GUID: evGWhvAjNO8WVzD_nURLeI_cjqQt0Iz8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134469
Content-Type: text/plain; charset="utf-8"

The COPYING file tracked by LIC_FILES_CHECKSUM until now just refers to the
Copyright file which contains the actual license. Adapt LIC_FILES_CHECKSUM
to refer to the Copyright file directly.

This ensures that license file changes are tracked and that the actual
license text accompanies the package if desired.

Signed-off-by: Weisser, Pascal <pascal.weisser.ext@karlstorz.com>
---
 meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
index ed0cea811d..bf5d0a09c1 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "http://www.aleksey.com/xmlsec/"
 DEPENDS = "libtool libxml2 libxslt zlib"
 
 LICENSE = "MIT"
-LIC_FILES_CHKSUM = "file://COPYING;md5=9d595462ce402837a45beefc1ef6c70a"
+LIC_FILES_CHKSUM = "file://Copyright;md5=8d568fb1943269cc991fb280de97eca5"
 
 SECTION = "libs"
 
-- 
2.56.1

