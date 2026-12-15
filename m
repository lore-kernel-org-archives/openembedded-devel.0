Received: from mx07-0040c702.pphosted.com (mx07-0040c702.pphosted.com [205.220.184.135])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102299.1797348072696017219
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:21:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@karlstorz.com header.s=S-DKIM-20210427 header.b=lH6CkAYd;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: karlstorz.com, ip: 205.220.184.135, mailfrom: prvs=2809c0bddf=pascal.weisser.ext@karlstorz.com)
Received: from pps.filterd (m0267679.ppops.net [127.0.0.1])
	by mx07-0040c702.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD12g94051801
	for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=karlstorz.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=S-DKIM-20210427; bh=/F/r1
	yBg/6JQmLAHNuNUcV+t6URbYTc93F+iBCRX8fM=; b=lH6CkAYddzqBRuYDwO2RA
	qIMU7EAfhnMOdsYNglidG0doxWg9ZtOtHK7NEBUlftpKRm7a43aiwrqNSqBOR4NQ
	nb7sym91QAQ/c51QOA9AaosEjn6xJk53zqy3xpSzGGUa/m+uC5geWofspoj96Wu6
	6r89Sa5dAPXU0/SID9LPwlFV+EKqKyIqgmLqH56cA/XWan4rqyZoJ2wiY2TWSW65
	N2WA5U/6VPYyhG8FojCNfmIJbFt65LVhO9YuICqeOK0fDGomC+fwEx7K//4qDE8q
	RRj6zr6C8mUvcsQV54EF5eIErDkhSjp/oJAuilvqz8MYn4jWCDHe/T4jwfw9Xt+X
	Q==
Received: from tut-ex02-pv.kstg.corp ([62.134.76.232])
	by mx07-0040c702.pphosted.com (PPS) with ESMTPS id 4jk1fn9nxf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:10 +0000 (GMT)
Received: from TUT-EX01-PV.KSTG.corp (10.0.10.190) by TUT-EX02-PV.KSTG.corp
 (10.0.10.191) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 16:21:09 +0100
Received: from TUTN-GJJX4N4.fritz.box (10.0.10.41) by
 InternalSMTPRelay.KSTG.corp (10.0.10.190) with Microsoft SMTP Server id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 16:21:09 +0100
From: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
To: <openembedded-devel@lists.openembedded.org>
CC: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>
Subject: [meta-oe][PATCH] xmlsec1: provide actual license file via LIC_FILES_CHECKSUM
Date: Tue, 15 Dec 2026 16:20:36 +0100
Message-ID: <20261215152037.185866-1-pascal.weisser.ext@karlstorz.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=bKCDs/+Z c=1 sm=1 tr=0 ts=6b215ae6 cx=c_pps
 a=OToaj9FDvIz41JSycRbD4A==:117 a=OToaj9FDvIz41JSycRbD4A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=DBWTBMGyQNCzyBkTEoZL:22
 a=Mf5tFF2oQ1p1YQ6vkpes:22 a=PjL9yVGjAAAA:8 a=n9SCklZpAAAA:8
 a=93ym1boKq1AtgF9E_-AA:9 a=EO-MHUxLLT6bydkwyJ4X:22 a=MDYma9B3dblYkEs0OMj2:22
X-Proofpoint-GUID: Ob1hQ5RANOqUNO2QDy5zuB9dOa1Z5Dye
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX7NVRIzGi/WEP
 wNDnAk9S2apBMHM/KNLLbJlswddE2MJkadGmwlODas4ckkxvDpBQo6VVspHKJ6kzjMPpnTYgi/a
 RqOg8EK8O+Z0dXK6uBdxtj1qJ6u346PZLyyEIHEG4cmgYjEhoQkukl58ICnR9q0vOKwDIqcyLJ/
 Xp1yw2fCwEocTQq1iqDkRmgapE5UKH2fbO7zHTYh9JE3rrXbObCErlpF1wJqi19rWbUym5pBccM
 cQv9w7eaYBInzdo23TzcwCm7A91LGs64s5hT5voFFbiKZ3mpW6siktyI5mk425SWjHhLjHMRLww
 be7KZV4up88fegCT361gEhcGFHpDvccD+HUf6FuQNl42AWKZUyV0OpGG1E3IY8oMKZU5Zton04m
 eJ8nd0zlvvAwZvdnlhVUZANpjaA6VxKHe919hzGYjHSwUTRd4QzD43R5HSuiW7vIlY44RPKBSdm
 UJSyoFPvKKLcdht3y/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX3Kb7q2bo9bxF
 ytTPNi7bwoFTr9Xhbai9p+Ssp45WbFXGovHn2kQ1Yeht2qv7bIeonqq3jpsjQ/8FcObVWTqagk2
 Jww/kMy6Pxblleypkj4nHTaLk3pb8YJ481gZAe2F1wASKcGsj4Hp
X-Proofpoint-ORIG-GUID: Ob1hQ5RANOqUNO2QDy5zuB9dOa1Z5Dye
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:21:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134468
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

