Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2386.1796090154059000512
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tWYbyUMq;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5561705b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090153; x=1796694953; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EU8qe6LzFGOL5INYduNf0wdtVD6DtrxKPMCgmzPQyz4=;
        b=tWYbyUMqti/LR5dfX7bSjFQaavwUxb3CSTv3pomOMCiMAniRq7FrxAUrKP5gyC8kUF
         /2hc4eV3+KEZcf3nfonk5FSyMQSA8z9e1qJXpdmCOblHMlL4eByZ8LbZWNGhKrvkpk+o
         9U0FELDmZ032f3ozIYeu3vK9+2G2/kqEgU1wQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090153; x=1796694953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EU8qe6LzFGOL5INYduNf0wdtVD6DtrxKPMCgmzPQyz4=;
        b=ZdeF4mKkPxdRHGLr+lXyFr35Wk3ULG189OwmZZWLYDbnszm0Rkgrg38T96yicdAhpg
         J0Sf5PiNiGgAxBOJ0eDHxhmdVa6ho+xJSiHE2uTdInDymcV3cksLVCYL5UoTcCv/D9Tl
         t4W5P3dIVsETWQqYbq+pebI3MucP9MMwpAy3Q36mIRy+0rUstC2WZi8DlG40oC3hh5yj
         Wrq7XZJjys2Rf54zCfXsp/zvXLgTJixY0XCrXmO5BxhgzWoe/eWopOT/e/NCLod7GnJM
         IVj36G7UgJ1Yl5ZsWpAtRgMhtN1e8W6y2uSMIolr/2DkVeKnDxqu7ntlrRAHM3HvTIuo
         yirg==
X-Gm-Message-State: APuU4Z+tHdsERMGWSZ6umCH45r1phBYhJeXZRhftWjAkQaU4GGsHNX3Q
	4Yl4k3fr2uFGQJqjLYH/J1vNOX+wzx4K6cJpMe01ihnRUUUN6kZrK3lY0o+3uMesqJV91E6NPeM
	cCRaI
X-Gm-Gg: AZFdTZctNnEFIL2hOh1iZGix85mn2+/F70kj7nXbRB4cD9lWAOSA7FupOnuD5C0bJb5
	/4xt+o7zxzFJnn5pyDBbT8nHFYlNctalskG7A28vJu35YGhV6L93EwGl59XNyxTYhgECMFQxmM/
	L4vRNAWYPhZCOOf6TRXHkbwgzUfwgiXmsqNkkq2NYTwVNtNFcGj96yBhKh8Ci0CHqEia/z/e9VT
	6tU5wmu0AiBZzMUKIhJ5Q3vXC4wCl0SRRVPbyrmgWp68dQ6iRbPP7Q08srXcNI6WjYrlo8OPR3m
	5Q8geyMrtIRqo874NepmCxWjJmj/hJvsAzgiGibHAC+yYi3aK5fCcFDS5ilT6l5EKAJUXgPAu+n
	IzPlgYqRcd+KypmUyAa33N66f8Y3eaTKq1xneP9ncQV3wvtYHcMqVA8Owl49S1Sxrnsve8iiwOz
	Ryz3bsrtvHqIKUWLQw+RAcjtYhWmbr25EAOJR4+uQyAzsOBFBWzwhs0P63BSysq8ARASkDkmeKg
	c2V3/xp5u1mFA2tKVKp7JoI0XuhzxL2guouVhaONMNPd32YZvOayYRofLnf+DQo7v9L1IrGip+I
	yirRG9c1svr34jALY0+PoynBEqXICscHRF2I4zINgOtRu9e3oAgzGjuc/DZ4pdkQR9TACTDKRjw
	CSwwg1ly6620zcNYtB5VIoMJbQ2yn4JmiwUPbd95vPOFWTBBT
X-Received: by 2002:a17:903:b4f:b0:2ef:e680:4a02 with SMTP id d9443c01a7336-2f03f1d188bmr372039005ad.61.1796090153410;
        Mon, 30 Nov 2026 17:55:53 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:53 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 13/26] libdbi-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:26 -0800
Message-ID: <20261201015526.1956497-14-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133632
Content-Type: text/plain; charset="utf-8"

DBD::File, DBD::DBM and the DBD::Gofer modules use base, DBD::DBM uses
Module::Load, the DBD::Gofer transports use Data::Dumper, IO::Select and
IPC::Open3, and dbiprof and DBI::ProxyServer use Getopt::Long. Nothing
in RDEPENDS pulls in the matching perl-module packages, before or after
"perl: generate perl-rdepends.txt with perl.req" in oe-core, so these
modules fail to load unless something else installs them. Found by the
perl-rdeps QA check and by loading each module on qemux86-64 with only
the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libdbi-perl_1.656.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-oe/recipes-devtools/perl/libdbi-perl_1.656.bb b/meta-oe/recipes-devtools/perl/libdbi-perl_1.656.bb
index ada346b4e8..e833f21ae1 100644
--- a/meta-oe/recipes-devtools/perl/libdbi-perl_1.656.bb
+++ b/meta-oe/recipes-devtools/perl/libdbi-perl_1.656.bb
@@ -33,13 +33,19 @@ do_install:append() {
 
 RDEPENDS:${PN}:class-target = " \
     perl \
+    perl-module-base \
     perl-module-carp \
     perl-module-exporter \
     perl-module-exporter-heavy \
     perl-module-dynaloader \
     perl-module-io-dir \
+    perl-module-load \
     perl-module-scalar-util \
     perl-module-universal \
+    perl-module-data-dumper \
+    perl-module-getopt-long \
+    perl-module-io-select \
+    perl-module-ipc-open3 \
 "
 
 RDEPENDS:${PN}-ptest += " \
-- 
2.47.3

