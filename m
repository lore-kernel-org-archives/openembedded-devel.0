Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2393.1796090167466081037
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Tdx8wSJL;
 spf=pass (domain: konsulko.com, ip: 209.85.214.171, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso75673655ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090167; x=1796694967; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NStWXY93PEdXLM6h7rS1wC9iK7Xy7m84ueNJ7RinGeo=;
        b=Tdx8wSJLgr0j1Tqd6qLJN4/TDqenwzO2fIreDaYdl97HFp+M0O1RjA8AKsVtP4k7M+
         AUTpgIkRPh2uH2ROA3b/9VFKMb03OLySDNc/rVbDX+9VoM8G9Yk+2J1RP2tcDbwBSxnh
         vXyBe/QDM/l66kaCdTxYMYolURnPJK8KDEbl4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090167; x=1796694967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NStWXY93PEdXLM6h7rS1wC9iK7Xy7m84ueNJ7RinGeo=;
        b=A6PBVpGO6hgkqTVSTqClKToRoN7dqK4H8lyFRl29WlMqXyJ6XSNQjH7Q2XiHSNUM1g
         Czjnw58fwEGSffdbSBJrUDANmpVSKIk7RF/p68C0Yd2MMmHbMjCRkh2+OADPta3MWk7N
         f06yCKJkD2AQNba6ffjei8BW8J6MO8iHEO8w0ioIGfsgKaLTFpU/mYCrcIp5/dWgfBXZ
         d+BcFG1UNfjTYzz0uNnonYAvXTfRmKnEIaCwJJ/eV5Lb2iOBZNmR9WMqkVcmOxGfN6bN
         gPkWeI+yZkhDgEcm2gHV14n0UXHh7G+9zl8z3EoDadhzeQQp3GM5fYdAfCdlMtuCewdj
         xdXQ==
X-Gm-Message-State: APuU4Z/XbXJwwgbj2iUMPwj+iuOXofRSVDCQRS7qQ0vgfZYE++nhKJQF
	lNr8hVBHXcomOBtoY42xRfM/W4ST+0XWHTN9BO9okW9ZEj0Jbppgg6Fqw4BTTz3mK84XCDkMUpS
	rs0in
X-Gm-Gg: AZFdTZfb/f6UMdIf376BiAZ5iV8YClRQLlfw0FGnbGUhjQiivhLL2VNsM6X9gG63U0j
	3pP7570GP3os+Ur1TZ2jiEBhdO1Hj3DnO/I3cgyXijbehmhJGUZ3CzV7KuzbB+AM2JFjSohZ+qH
	MsP+a4QCm/CQaRAfox+dchmli5FGnPObm20gWbClhFOcBlaRhUOU4rK7emcJ0ezJRCOlVNq16Vv
	Or5/faSk3HrpIniNMYKr2KYRp9+GidBPbl1i/OADY5sO40OfXdT/VyErIuPwpc+SDY2Z/HgiAxu
	x2n09/OxJOnCkDjSVU2PJuyWrrQXMA5DzlZQDhIEs/JbNCJtbKkldzA5dlBJncmUySTtQZpQ37X
	B1eN0AlsYy7N2c2UHVI5Qytt3uBGLssxHOeHMUibkQDEtvnJaFvvlh6bxO9NLNkqu67zd4o7mah
	3A1BJEgEEtNhzBHLRwujEZyE0BwzRxAiBdbhctnANs/ICp13V4oEerTGKsyXRTJB17MCgMEyby5
	Qy8sWraNvRP639I1E/Gyl1eBQhYL8m3bsV4fSQ014wW9o8UhbB7kjnszCnMLAaMZurQY9WBJIfp
	FF6kuUHTjhovghRSY4Ys13eHVNf6MjjSmmdFhpCv3X2hOoI8X87AQRAqFQWiqcpizTEShqEMxqp
	iQa+hPQxDpSAZIzZ/BL4Y5e0AZ2pX198IXsedyus/ZGBz1Yvh
X-Received: by 2002:a17:902:e948:b0:2df:b510:cebb with SMTP id d9443c01a7336-2f03efa4028mr261757935ad.6.1796090166849;
        Mon, 30 Nov 2026 17:56:06 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:06 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 21/26] libtext-iconv-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:34 -0800
Message-ID: <20261201015526.1956497-22-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133640
Content-Type: text/plain; charset="utf-8"

Text::Iconv loads its XS code with DynaLoader and uses AutoLoader, but
nothing in its RDEPENDS pulls in perl-module-dynaloader or
perl-module-autoloader, before or after "perl: generate
perl-rdepends.txt with perl.req" in oe-core, so the module fails to load
unless something else installs them. Found by the perl-rdeps QA check
and by loading the module on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libtext/libtext-iconv-perl_1.7.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libtext/libtext-iconv-perl_1.7.bb b/meta-perl/recipes-perl/libtext/libtext-iconv-perl_1.7.bb
index e30593da8e..747e90ee47 100644
--- a/meta-perl/recipes-perl/libtext/libtext-iconv-perl_1.7.bb
+++ b/meta-perl/recipes-perl/libtext/libtext-iconv-perl_1.7.bb
@@ -22,3 +22,5 @@ S = "${UNPACKDIR}/Text-Iconv-${PV}"
 inherit cpan
 
 FILES:${PN}-dbg += "${libdir}/perl/vendor_perl/*/auto/Text/Iconv/.debug/"
+
+RDEPENDS:${PN} += "perl-module-autoloader perl-module-dynaloader"
-- 
2.47.3

