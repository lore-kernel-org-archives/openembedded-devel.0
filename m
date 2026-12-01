Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3001.1796092565448046245
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=q+/7et+E;
 spf=pass (domain: konsulko.com, ip: 209.85.210.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so7105693b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092565; x=1796697365; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D52SQ6Nw1GEwoh01ZBXNPTiHFDDQrWyx2oFO1qFjWG8=;
        b=q+/7et+Eo/zBTaIFhToomUPSJnS4JqPV546qPtKqZdjenC8MCNPPYId3PnQdLfYzZx
         4kG3IyEplwInO3JtF7t/oH0Xt8CtLBZv/twd5+N+lVOredZi/UwTssRVu7/uMJxwJd0o
         1+ewgUDB+pUEuBrbMCtv9eZO1whAnP/I1D4DM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092565; x=1796697365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D52SQ6Nw1GEwoh01ZBXNPTiHFDDQrWyx2oFO1qFjWG8=;
        b=uQneFdhYQC9OpqNwbQhGr2ii//NBSe9pMNBFhtKXVUxMFHfz+s8sw/fmAN5reTTwwx
         z2qUDejzydSM3/jz6r8OyOpWj3GKuaIuW3lKOJ4Z0jc1C8Yld7khZ/PTPsdPW3bOYNiZ
         WQfNxTBpQmCQZjJGfeoDAtLZdQnynpuN8NqpPda8JUXomI+tIKmiOIJ/oxLmFEJOhQX3
         C/CWRxt4uTmyTnDk+aYlZe2oFQf+YW9Pe8wDklQo7mtVfIPKn1hL4SsyEVaxhtvudjhu
         XIW4uAkW1AsJfriBLJTEq6itgI2HQaA+uF0Bs5/0xaxWPGGVRn4TO3z615QwMCl7eji2
         it3g==
X-Gm-Message-State: APuU4Z+F8lpW0q+Lw3AOAuvBR0QEBFe0KIylkUKv4W90BXAWWp94/6zM
	ht53KsqlXKDfLCgWC2jmUSDyUSF+rMiVNTg8ykLe2A2RQxS78K7XLdb7YD39gRB8CVr1LI7Jjfy
	fznZ4
X-Gm-Gg: AZFdTZcb2fBDTXsTnIARzIrPQ+BYhKKiBwkPFtP08+nKAhnQ4s6+k2IW4lPSYTED3fa
	r6xpMI91YKwP8Av98klyudjpLZlcPuZZ6wRYzehhyRHvNovMQyqRdxnGq2wypYelqTrfn3BDGgV
	D/IFhjZxwPaX9CBUQxhzjZc2CdBq2tnBjMPlaSqp8LpW6BGp5T2D1Md8lOjqUStDl1WKB9J/tRc
	Pg6BayHPVcSM7cbywfqQeSU2x3uIToPcF8BgTG6LE+qfRRFLYDRlEiJ3aRSq3yZaIIhESOtBKmH
	2YrNmgaM9EZe8jirI1FUvofsTRGjyB2djtyGDch6Xsb8jWsFRhlBrWAFZSwzDZyltR/jmxayHLQ
	R2nNmULrmWYFl8nXn+QknEPbjznIO9mFyrLJGqQVVZWvFHwkMDlcgXDLn2LW37Fa3MpwZaU6rZ4
	Zgv9F5x9LvwJg31EuczNHPJmdLj93GwCoaJHHLH2ODobM02r4gTRmWYQAt1TR+xQ0V8gp2++tkS
	RQ/Azoq/Py+JB4EEPnNOMtSX6HlB6BPG5+n1/53ourIUtlPUkBxEYzOIVNPPqP1s8zFrgc/Aitp
	xALi61ZWZ9kaGmkSiBZBfKcI2Dwsy041WiV5YKajUQ1f616u8WkjCG0L38vj3HgU0qQFZdGV2gd
	ARfZdZPaIqWaZI4B0X1K5cRW0SXlz9knj3nSRBeYzHG14k2b/
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr37734646b3a.22.1796092564873;
        Mon, 30 Nov 2026 18:36:04 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:04 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 17/31] libipc-signal-perl: add perl-module-exporter to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:17 -0800
Message-ID: <20261201023529.2821291-18-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133669
Content-Type: text/plain; charset="utf-8"

The modules in libipc-signal-perl need perl-module-exporter, but nothing
in RDEPENDS pulls it in, so they fail to load unless something else
installs it. This was the case before "perl: generate perl-rdepends.txt
with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libipc/libipc-signal-perl_1.00.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libipc/libipc-signal-perl_1.00.bb b/meta-perl/recipes-perl/libipc/libipc-signal-perl_1.00.bb
index 01bb25c4ec..14a9466ea8 100644
--- a/meta-perl/recipes-perl/libipc/libipc-signal-perl_1.00.bb
+++ b/meta-perl/recipes-perl/libipc/libipc-signal-perl_1.00.bb
@@ -15,3 +15,5 @@ SRC_URI = "${CPAN_MIRROR}/authors/id/R/RO/ROSCH/IPC-Signal-${PV}.tar.gz"
 SRC_URI[sha256sum] = "7c21f9c8c2d0c0f0f0f46e77de7c3d879dd562668ddf0525875c38cef2076fd0"
 
 inherit cpan
+
+RDEPENDS:${PN} += "perl-module-exporter"
-- 
2.47.3

