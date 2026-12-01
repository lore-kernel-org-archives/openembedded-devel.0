Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3042.1796092673795023209
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:37:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=cUJ72JrF;
 spf=pass (domain: konsulko.com, ip: 209.85.215.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cddc250d815so4283713a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092673; x=1796697473; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SD+/0MtG9jk6lellpQvDaZa/5wVLukjNcw9Y33oK1n4=;
        b=cUJ72JrFzaFJKFXHeeaYE69jy8DzbFeeX9urjeVA13XPz60fWF5N6gByNp6oQT2aCg
         8xK346jJBG4yEZ5JfHsKf1y6FwNZkVudpcCI3mKUpLIySsz+r2f5D7yCg54nI4VYpFpd
         cjuvfQFCZUoDJYX3iw0QVN3cn9d6uDdTgC6h0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092673; x=1796697473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SD+/0MtG9jk6lellpQvDaZa/5wVLukjNcw9Y33oK1n4=;
        b=OxodsK7vzdaFTCUy3S3pSWmalDytNvRzliu3ATA2B8zLFMfeeGTMryb6zbdqOndf2z
         A3rhL/bkRq3REOWz2ACAjVxj7pVNqcZXxSwyAhXFprjuCBhf7/YKwPwPE/XAUN5AXHch
         OtbTFVggnGFvMbPj87m7/+LK4abudF8yUd7AkfdemlL+XYxyhbgIbMrTqodL+LQFkdbQ
         47b78l+eCWwNXaakrT8TTKHICG+pyW0M3YeJM01FM+ROfQXwJZQe8QXHH1T9GTjFRds8
         22TbwKZJgAhwuPXnRyz90x9B38M7cH6mbnKGJBlHlYq2Zhw17mt8Y1fPTK9+BRSiQ28B
         EDPg==
X-Gm-Message-State: APuU4Z+A5PD6Z33VI4CZaJP+ITBJLOlqiCbVyvMx1Ii33ym5nuEiMFQj
	GPlTJUwKMfg1Sd/OKSzTgmp7pUyTKMB8l/liz/hGWGzMtOwvAexvHFbLv5M4DhxjxsYZmkKUy8W
	j09ED
X-Gm-Gg: AZFdTZe6R8vIHI1QiRHQppcUudCq9Hieoix6M9ZvExydu7qROaT7bmlhw1H58ufhhiU
	ImO5A76EU3iCCPCNyc6i/Rp5BUSMKSU17hAo+HPpaXxFcFiSbSt/9xXfyvRScqHtiMByFPdsI57
	hKDGQzcxTmwKbLYPxpxk2nq+22VUqkV++7xAAt1tiugXnyWoijjKyyi4Qbrv8O8RheGcq+pmXNl
	fC9tOi/2OfPJxDx7s+FhDNMNBeOVakHRxcKPSM66fzB4gnIMeI3fs9Bp0kHuuEdbHnrrcYHmP0M
	GPLPCmTx+KAO7mjJsIUAJbWsVp+TyWPli3tTpzn1hM/dsGs/OcKxploNE4rBa4COqqs3VPWkvEm
	EueISEFmJ04nkwz3wTe590i+bbZI0XqOd8XOXqO+gCfkP6ebAbprR2Du4ONJbMezXYp6/3rwdaM
	lKATZHazVtcQeToRKU2Oh1qkPGEy4CdLehO72QCMRJSt+MurKHFhF/OG3aM/Epp+u9u2SA6zv+T
	A3L6Sqzd1Hb2p7bP0vf4T3U2okMm/+QRD0dZHmXOJ0mDat5GvNC2Z+QKf0LaoC6+t/iQlp3bZtB
	RYbiUpe3h485b7GsWUqE6MzF13ry+fOySGRIkqq0M18kDH4+/d4Q0TOnPWT9WRvHeswpCJncdyO
	DlxcsbGsju2WyiDk5S6eMkX20Mhk=
X-Received: by 2002:a05:6a20:7d8b:b0:3eb:a7ca:4d71 with SMTP id adf61e73a8af0-4014e0636damr47035599637.43.1796092673087;
        Mon, 30 Nov 2026 18:37:53 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm18806217b3a.32.2026.11.30.18.37.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:37:52 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 2/2] libmoo-perl: fix missing Sub::Quote and Carp::Heavy
Date: Mon, 30 Nov 2026 18:37:42 -0800
Message-ID: <20261201023749.2889164-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023749.2889164-1-tim.orling@konsulko.com>
References: <20261201023749.2889164-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:37:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133685
Content-Type: text/plain; charset="utf-8"

Moo no longer ships Sub::Quote and Sub::Defer, but the recipe still
lists libsub-quote-perl and libsub-defer-perl in RPROVIDES, so nothing
installs them. Any class with a "has" attribute then fails with
"Can't locate Sub/Quote.pm". Method::Generate::Constructor also uses
Carp::Heavy, which nothing in RDEPENDS pulls in.

Drop the stale RPROVIDES and add libsub-quote-perl and
perl-module-carp-heavy to RDEPENDS. Tested on qemux86-64 with a Moo
class with default and required attributes.

While here, use single quotes instead of escaped double quotes in
DESCRIPTION. oelint-adv's multilineident rule crashes on escaped
quotes in the first line of a multi-line value.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libmoo/libmoo-perl_2.005005.bb | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta-perl/recipes-perl/libmoo/libmoo-perl_2.005005.bb b/meta-perl/recipes-perl/libmoo/libmoo-perl_2.005005.bb
index cd1343f82f..80434436b4 100644
--- a/meta-perl/recipes-perl/libmoo/libmoo-perl_2.005005.bb
+++ b/meta-perl/recipes-perl/libmoo/libmoo-perl_2.005005.bb
@@ -1,6 +1,6 @@
 SUMMARY = "Moo - Minimalist Object Orientation (with Moose compatibility)"
-DESCRIPTION = "This module us an extremely light-weight subset of \"Moose\" \
-optimised for rapid startup and \"pay only for what you use\"."
+DESCRIPTION = "This module us an extremely light-weight subset of 'Moose' \
+optimised for rapid startup and 'pay only for what you use'."
 
 SECTION = "libs"
 
@@ -20,6 +20,8 @@ RDEPENDS:${PN} = " libclass-method-modifiers-perl \
                    libdevel-globaldestruction-perl \
                    libmodule-runtime-perl \
                    librole-tiny-perl \
+                   libsub-quote-perl \
+                   perl-module-carp-heavy \
                    perl-module-constant \
                    perl-module-exporter \
                    perl-module-mro \
@@ -36,8 +38,6 @@ RPROVIDES:${PN} = " libmethod-inliner-perl \
                     libmoo-handlemoose-fakemetaclass-perl \
                     libmoo-object-perl \
                     libmoo-role-perl \
-                    libsub-defer-perl \
-                    libsub-quote-perl \
 "
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

