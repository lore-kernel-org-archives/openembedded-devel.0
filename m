Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77461.1797261571799291400
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Iebsszfo;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so15840245e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797261570; x=1797866370; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/ruP7A+D36KXw2TNyhRO3YToeJu+g7YXMCrdH4/J/Q=;
        b=IebsszfoivbLLK1y5u8ulnRMIhdZBafvhQ5WF/TX5Vrx6R0qz6i/DJVK9Ktmb8Uhgu
         oJJP6x/fkfuFa+Q1FTAMRRF0XVC88t/h5rBHeA/sxBl1BxfLCEQyjju1JKIDs6SLfFVS
         NZL4COuon5Xl0WmaXZvhN6Uhjgz6IqHaJvcqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261570; x=1797866370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/ruP7A+D36KXw2TNyhRO3YToeJu+g7YXMCrdH4/J/Q=;
        b=IU08qMFfnfuitiv5cTLiATUONT++dM6nEIL1T1HsTQbAuvGdU5hCRnLzieIcFwn1IA
         egW7D1cnsqMZgM+rtdQXirJFJbccqoBMtLEyaQ2QGaYB23ViTqpjljVZ1hzxWoJI2VfQ
         q9wJDmkDFCKCeR7eLkXtPWtrdfrzI3WWcAVNm4awzkkIdbhHNi1tRHe2FfToAhT97XsB
         Ql9dxZYIz/FQmaesyqlsQHMAq8r+boEp0AnVSRRxr5PhkwIl9X6LewoIr/FseFEnGLOG
         pDAXyAeGRUechsGXZpBhq79UJvx938xlJNh1K6x2xrEmSmtDGjuCza5J/Hk4c6M5wXpO
         apvQ==
X-Gm-Message-State: APuU4Z/U1HgWSoGdtGDsAwirRko35u9AcbC7wRgLCWEHGlH5wHMXoTb/
	maYOxXeCiLwMY/3FDVoQ/eg3Obc7Zyavp9Te3sRtfCtp1u0A61E3iaquPrRMPxGg4DYMSD8nk7M
	lBXLK
X-Gm-Gg: AZFdTZfz9nLO8YJCoCanRSoHKyEPTVBsvJ8ittp064KjBLLoXJlEDACkCPw9B4d2k7P
	X9n+sY3JSuBxq833Bmx0SYmVEOh1BtWuiGw0aI/9Oq0lQXbtsE0282h8b33FEavanuqE4UpgJKg
	v1qHKIjiYYUYDUMV2doIVbOdm5AdWDfeZ+lsOsTr2WoVwohGYu2N+kLGCC1otjLTbELzreMxjQu
	OYk9CTI2lPPXg3yPpjqKEl8iXQbvuHRoESCpumqaLhWkoBXHpDjmByITQ7604cEcrcrwIvsywiJ
	fCa6T/5+eg3T7p2pW/Gf4TcJGq4sbOV1JQudTCpHa94zxXsgivgKZRZRLhUys3IbnavB/xP+cgk
	DFiee60gaE+aJSHd9P0jILeKMeEvQ0qxN4EDKQDEH4X3bfV0I7SMoNzPoBf9S6TXeFIqWNHo0D9
	HdmgcpqLFfcDoSzH3IXSNNi1x3tojc6OgQrTKtsY8qph8nLchuvnI6vWmedYz8WkFOKflmgHVo8
	60ZIppqliXHgUAh1iLeMTOfoMzFG7ohl2PY81R3MPtzu3GGMjnsN1X2/H7LUh2dSf07fHmQ54Z4
	J2Qzv2XKgYf4VUyp4xCfXldndnJVXvd9XLj2KvaMQpnrDbkdDU3htFsdi3ON+RvFhjt23Xoa8b3
	THEfVUnjvak0HmNPMCV+SqwTcIyb/ks2lP5mIoBtzb5X0u5fpKWtO+Ct0yeOkoPVBlqiDKU6kQV
	A=
X-Received: by 2002:a05:600c:3e8d:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bc3ac7aed1mr95736865e9.19.1797261570456;
        Mon, 14 Dec 2026 07:19:30 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm5788065e9.3.2026.12.14.07.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:29 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 4/5] psutils: Upgrade 3.3.17 -> 3.3.18
Date: Mon, 14 Dec 2026 17:19:23 +0200
Message-ID: <20261214151924.3509364-4-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151924.3509364-1-leon.anavi@konsulko.com>
References: <20261214151924.3509364-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134433
Content-Type: text/plain; charset="utf-8"

Upgrade to release 3.3.18:

Improves parsing of PostScript BoundingBox comments, coping with
negative coordinates, and giving better error messages.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb} (93%)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
similarity index 93%
rename from meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb
rename to meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
index 93b7d2d729..c2911c5228 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.17.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/psutils_3.3.18.bb
@@ -7,7 +7,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=87212b5f1ae096371049a12f80034f32"
 
 SRC_URI = "https://github.com/rrthomas/psutils/releases/download/v${PV}/psutils-${PV}.tar.gz"
-SRC_URI[sha256sum] = "3ff76cc9f9fb535ec553d1591de56d6dbaa0d9f4df86778f6a49731ebd764cdf"
+SRC_URI[sha256sum] = "919009e207d0620897a564af64f1f4b598764afd2900f3a3facfdd219f06739b"
 
 UPSTREAM_CHECK_URI = "https://github.com/rrthomas/psutils/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
-- 
2.47.3

