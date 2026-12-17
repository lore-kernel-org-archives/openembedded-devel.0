Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.407.1797525062895265778
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:31:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tPaCRyya;
 spf=pass (domain: konsulko.com, ip: 209.85.221.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso599383f8f.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797525061; x=1798129861; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRm++v6leDv00Gjqtga996JJgiRPIJPHRwbTKaQV1j0=;
        b=tPaCRyyaOGJ8zTAC677XfPfqYHPrEJu8dVoInpogXX2q+pbziegxd60kCMD2ez2Y23
         MG2a9/D8TBGU51XBkAUDdSdDK16TSVwqJEtm/V8vTjL+PtEDX1B8N2N38MIFO/UGIdzb
         F1hqn9ko8DHuuTQbjJG1bGq9PZs5yJTdqF59k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525061; x=1798129861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRm++v6leDv00Gjqtga996JJgiRPIJPHRwbTKaQV1j0=;
        b=tAIQ2NMsjq6i4nkcrSkUGVbXu/4x2Foa7raXhy6J7JdgDhq/gVBmYGXknVUIUu+nZk
         EP+JiWGr/nbVogsdG0T9BlLp8/K+zvXFiKSCdx5O479s57iTFvAV0qUa6SKkDJriWaFz
         UAOI1RlrtZe3P+K7Wcl2F1PbYvDuD8gEifsQ3xJIEygbXlgx3nRU8fxmegWMWj1Hnu3z
         Is31Jy4GLAnT0p20TTrJa8lEzavXNrK/T/MUMPoKU3J6Z6Y8GJkjEWNnz8eDehQoxXf/
         s45+BCyw1BBLZJNnh6PrrvkZOVXWJXfh8EX3pp5caAcUoXV42R/mGHQa7ixB2Wkgo6gF
         IDIg==
X-Gm-Message-State: AB4q+uG8ct0xuyip6fYFTCDnKi1C7Dv4Tq6UwsqEfZim3gQOXhSwjUmn
	Lapi0GNFMk189kVR/lC5KEY553W3BHXsbs0tWM7j6ubqn6jqZiXpc1rlFopwTHi5dAacyAE6hdt
	l1zcfJUM=
X-Gm-Gg: AZFdTZeXf0JbUaNvM1r0Q1PhoAQAKxUIkUUscfm1bhHIqGe3cNeCffUs8nfygVrDjmw
	NYByRdvRCo+6NXXGlnqGgTPnk+KHME1ZCgAqfmQ1RcwAFOWKXZycfWKD47sowZf8yPkl987dvWM
	v79lVh+Ib8GvNKStnMA0/yhigqzy2PKBYSt+W7mJ2ErQrqvYPGLr+gQjNbRsEgjC2DiilI1qkp2
	PV1xmQfjZSTJ++poQpf17f7s2eNaDFQOcQrkwX0GMzuw+Bo9z1Z/r3vNMOiAP5K/Y0jFnVMMdpP
	GdbG5Ydx9TB+HZUXakPXoZB9Gdacmn6G4i82QI3jj2e53uqhyW7NNVAPaLagaAMT240pME3pm0D
	N7flfmy+yjBVBsSXL8XVCH/oBXBGKlPlmdjQrxcxKqujSWDGf41F6Ec44MafHxmgIx8Gt94v4u+
	mHcvOaogFGRjavaMIvuGb1KVa2ftpEa1aa4i4nL0NhaQBbKRYLqYp899gUw2pxmtyOv6BQ6r6yL
	lOuNSXduTA7rOQYACcWOt132DShjgPvH7AobQ6jbOqouysbv4P/QnJPscXdz7XXnJegdLVbfH6E
	xeJdjuaTlIY5Tei8qu/NW2y+fJl4Ub7+6nLcj8AxtMig3HURkeyPY8RIjWAbe2SHNawHeu6AXTf
	uE+5R1xCNW2HH6HZKRvo7RhgwFtlLTO+4SvrDlrLFLRwM013NHJLRtCUDyF4H8CeDLSAS1E/xB7
	k=
X-Received: by 2002:a05:600c:1d29:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bd9e0cc8a9mr44591045e9.13.1797525061465;
        Thu, 17 Dec 2026 08:31:01 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm284809225e9.2.2026.12.17.08.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:31:01 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-perl][PATCH 1/2] libauthen-radius-perl: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:30:58 +0200
Message-ID: <20261217163059.583085-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:31:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134619
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-perl/libauthen/libauthen-radius-perl_0.22.bb      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb b/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
index 2eddf8eb58..ba4fd2926d 100644
--- a/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
+++ b/meta-perl/recipes-perl/libauthen/libauthen-radius-perl_0.22.bb
@@ -34,13 +34,13 @@ RDEPENDS:${PN} += "\
     perl-module-io-socket \
 "
 RDEPENDS:${PN}-ptest += " \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'freeradius', '', d)} \
+    ${@'freeradius' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 
 BBCLASSEXTEND = "native"
 
 python() {
-    if bb.utils.contains('PTEST_ENABLED', '1', 'True', 'False', d) and \
+    if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) and \
        not bb.utils.have_layer('meta-oe-networking', d):
         raise bb.parse.SkipRecipe('ptest requires meta-networking to be present.')
 }
-- 
2.47.3

