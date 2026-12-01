Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2364.1796090157819812089
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=BZv8DKv2;
 spf=pass (domain: konsulko.com, ip: 209.85.214.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0458cc9easo86948875ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090157; x=1796694957; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhRTax5xB25Juf+0EH4XIY+HbJufBJo1F773e9JwI30=;
        b=BZv8DKv2aUKfBzkU0nJnhSfLi1v3puWRYYPCuFYJ6L/P2q/4Uax+SyuqRaGusImtWY
         AHG9LuNy/RpBZXAGJjJAimVRibH96Dwo5RNzvrk0T5QZwytMg3UZgr/jtcvugD2Sb1d2
         CPJU7bgpQWitbAZ0pdJjmgpNJ615c7fjlOJ10=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090157; x=1796694957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhRTax5xB25Juf+0EH4XIY+HbJufBJo1F773e9JwI30=;
        b=1PG/ebi9MwuEUtgQea2hSzaQbevma46X7V4inSiUZwhP3N6bsa2caSscpjg69u9h43
         roTiAIOC+9fMw6DBiDr49yGBuWqySpScWipyC032IuKIJMoQIjILf0fBMoCQAsjclKMd
         dVmr0IWeLcZTUPbpKP8iqtvtjBdQwk5q0+6wUuYsiJJn+T205fQEN+2HMSI0EDM8d3yq
         0GtzwggDwvCec/26ebbgOEnJlCvDcRI6jOjeKYrQLjHyyOo7PxsKoaz+zBRXglQCVi+z
         epU4lGJz7UoBDOYK028d6QBv93RX1azpS6qfQlw04dLgVoG3BN6euHIDeHE/v39X9kVS
         U73w==
X-Gm-Message-State: APuU4Z+Coc5sDfbLY5ag1YhL/149DF9ejhyOJfQZM/+5CtEAsGqm2s0U
	QiTdwKgSNooz+6YpzYd/Pp7uTqU1/u34XPOsxu5jdtAhKASCKbEXTaoKD7ILE4cyZhhE0fQbVCO
	vJwSI
X-Gm-Gg: AZFdTZdG16yM6Qyir1oJM5Rb057yCmhAp7lKXD3ErpyMB6QSvL3geuwCFZZ/kuB/Blr
	wXb2jTWaLPfn+IRlbO03HdnAuFiP6g3yFMPZoseoKNbNw2or8ZkGJpHIKHJlt58f1SJMa4JfDZS
	WmodBQx2lpUcxGw98hIkhQQ36e15/ceopiziSlm2Mqci91N7PHWSOdw0xz252meWMBjUiyUu1Cw
	Md3+VGZEozXmHc8pE3wmqzzK3sQ6zB2iyGNCDmnG2/uimb13aJygrzA6CGTZ7wRs1uXJ8CtrM8s
	0x9LHfjlq+NUcK3EOh6nYUe6vQ0C2+6GaPUz3YC3GOe4VtQsaobmkmeCARYEqPY9PUUS9B0jIXa
	F8YXSU6wEWUVwv5aEDvvuEEMLYg/gMTDVVEQJ9ZGhZnVoGxCx/EpXXXfgWfDNk4R0Mpfr7hPqyp
	992T4YCsvbrxFrrVnkJgb3FFXqoiGruJBau1Ut4LLSb8bjz3LLa14LSJObGduQl3Kvpvvvgay6R
	VlJxTUnK7djf1KOl4EppiB9kOcAASM/QSBzXfH+Hm/dh6Xt7aZOetUbqwIz4JNgguMjvH49nVbn
	KxpJpmuKTXSeEpO7Kc5FGv96D99wy846YvUb2PtitvzV53WhzXznz7/CMtLnoontOZxjXRxrF4w
	vav8hEgjblRwrMO0EVA/QcWfIGN4=
X-Received: by 2002:a17:903:1b4c:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f0dc64fcbdmr221314715ad.18.1796090157195;
        Mon, 30 Nov 2026 17:55:57 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:56 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 15/26] libxml-filter-buffertext-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:28 -0800
Message-ID: <20261201015526.1956497-16-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133634
Content-Type: text/plain; charset="utf-8"

XML::Filter::BufferText uses "use base". Nothing in its RDEPENDS pulls
in perl-module-base, before or after "perl: generate perl-rdepends.txt
with perl.req" in oe-core, so the module fails to load unless something
else installs it. Found by the perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libxml/libxml-filter-buffertext-perl_1.01.bb   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libxml/libxml-filter-buffertext-perl_1.01.bb b/meta-perl/recipes-perl/libxml/libxml-filter-buffertext-perl_1.01.bb
index 86c5f298bf..431e5c5d64 100644
--- a/meta-perl/recipes-perl/libxml/libxml-filter-buffertext-perl_1.01.bb
+++ b/meta-perl/recipes-perl/libxml/libxml-filter-buffertext-perl_1.01.bb
@@ -10,7 +10,7 @@ SECTION = "libs"
 LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 HOMEPAGE = "https://metacpan.org/dist/XML-Filter-BufferText"
 DEPENDS += "libxml-sax-perl-native"
-RDEPENDS:${PN} += "libxml-sax-perl"
+RDEPENDS:${PN} += "libxml-sax-perl perl-module-base"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/R/RB/RBERJON/XML-Filter-BufferText-${PV}.tar.gz"
 SRC_URI[sha256sum] = "8fd2126d3beec554df852919f4739e689202cbba6a17506e9b66ea165841a75c"
-- 
2.47.3

