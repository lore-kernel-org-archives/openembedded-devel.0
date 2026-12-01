Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3070.1796092569565108545
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=cR3PLDuL;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7329930b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092569; x=1796697369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2rA8Ba4gY3NmoK71AC/yT188Bnk6N7PaZkx9+lKN0Q=;
        b=cR3PLDuLyRsbTGvSNtJTN9yyRHulYpbl1Hn+8/rAZ1sQNwRJkz3W+9kshE9txtUZ9b
         5AWrTWuAxIbdVeVrz4QcO6gfYLOjH5Z7DDgRrri5H7dmAsrjxNbY1/LchDIdp1DfJeQT
         nfcjOuGdpK4WdaHZiUnKDmpxQCkq98aU6gqw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092569; x=1796697369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2rA8Ba4gY3NmoK71AC/yT188Bnk6N7PaZkx9+lKN0Q=;
        b=dXpOsDulmmqlHZXi9mwz3nu5kQjYScyTQ1udVmPyBf4521VOqwRmpLM88xi7orw8Ub
         BsLMOmYQRRLPQESSYBZESBUEc6eTHizkW6d03o2eNvfDl+VKv69nihOCkb/gP00vjMMn
         wMW5DDRbgSKk0BscKfYzaSzHdjvmW1VvM6thMDSqCW9tkc6/O1ZvObfPYkZzc/d0KHmy
         DQwGVrMYWvCCWQvMY161YOcVYWmvrN9afeu6semQGtdeNvZaNmMrB9/WNulhlJGkhxp6
         Cs2igaum1049lqiSYxkqJT592cCokU4r9F8Oaj0kywrIcEjNEBcTYmG9PrZ5VPTUoviR
         KF4Q==
X-Gm-Message-State: APuU4Z8LhycApZf6VEfBswfL7JJie14k6ALPHfVumr1p6yVWGxUTScrk
	rf+RHwwAq884gcbwnc3n17j4Lb+bththOJpqmypYtrWvlVDjXYC8nq8kFduc8GxCUhhTTBbLrXd
	aTJXi
X-Gm-Gg: AZFdTZf2z5/pDEKUVQizT6kNNa0truiaSAQRWGm5thzulwjrRhjoZ0fJyGi3FujDpa9
	q3waLkzuphzMalmxZejkv+Q5pYvpo1KAjbFFJcKYr9Wynl8Z2NoTmbh696jnrTn7kijgM2ZYkZk
	pplVuzN88rZgQknTqZSZRUaZMcGYNzjVd51FDyx5mUOmswPmo89SPcVZra2F5Gc9qoVnw0xBnag
	1SbD1CyO92riQQzwRPwuamZJh4z1B4xkj5F7kZepDETD6phHKxUDmjlHFX9r/dwKGtFkXHnIdSZ
	h/gwOptbdLe+Bv3KlincjTedgIITZYvCUyiLrJqFyP/k1kn05mpoOsNML4rD4sEXue5DXUrbk+V
	Sq46cFRS79ImboIR5+M4YtjLUq2UsFXax6YlfY51MRqGDBK/YIksk3vG1mVCxqQwXvPGTrCwxaj
	zxEL8+CZ2SmjlkJkKTDmEgnhQoTYh5qhZlD/5kNNHn/I9OzfYDkh41c4G/OglCzoq5jjdegrj8z
	MwVaujiJA/XpSIf5OisWoZ0qH/EAExrYyFbyMTkfb3Df/qVAMc14n+RdQec7ZSUL4RV5WoajYBe
	VffyaU1XO2ggiQDT/lNIDS5Ixbytcl23c3MrvoGdp+fvpPjxXYxpE50t8tTsYSCC6iUIOhMK7+5
	MvMw7FGLrbjJLPHwvpBU10rRou/M=
X-Received: by 2002:a05:6a00:88f:b0:882:956c:58e2 with SMTP id d2e1a72fcca58-8c87bdb42edmr38828970b3a.17.1796092569009;
        Mon, 30 Nov 2026 18:36:09 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:08 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 20/31] libmime-charset-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:20 -0800
Message-ID: <20261201023529.2821291-21-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133672
Content-Type: text/plain; charset="utf-8"

The modules in libmime-charset-perl need perl-module-carp,
perl-module-constant, perl-module-encode-encoding and
perl-module-exporter, but nothing in RDEPENDS pulls them in, so they
fail to load unless something else installs them. This was the case
before "perl: generate perl-rdepends.txt with perl.req" in oe-core as
well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libmime/libmime-charset-perl_1.013.1.bb   | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/meta-perl/recipes-perl/libmime/libmime-charset-perl_1.013.1.bb b/meta-perl/recipes-perl/libmime/libmime-charset-perl_1.013.1.bb
index 415457fadd..62c1dc7b4a 100644
--- a/meta-perl/recipes-perl/libmime/libmime-charset-perl_1.013.1.bb
+++ b/meta-perl/recipes-perl/libmime/libmime-charset-perl_1.013.1.bb
@@ -17,4 +17,11 @@ UPSTREAM_CHECK_REGEX = "MIME-Charset-(?P<pver>\d+\.\d+(\.\d+)?)\.tar\.gz"
 
 inherit cpan
 
+RDEPENDS:${PN} += "\
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-encode-encoding \
+    perl-module-exporter \
+"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

