Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2373.1796090169116306352
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DZgaMr2I;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0458cc9easo86949545ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090168; x=1796694968; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9SfLq8Nch8tFc4Is8UBZICck1moV5O5xG71zn2Cfr3g=;
        b=DZgaMr2IQX1LY508vIfOBF1FZHhHcTFUveypXVIq4GUCNuZFKAd3JB8QC3JhY7zRhM
         AyCVxYureAiIXXFkD+Lx2Xgc4K2vba/ZBumrYRayylFjS4uX5ZMOYMSW9f0FeeDRusdm
         jyD68HvRYRDOWDXvkrOhACW1MKAOtJxsWf0fY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090168; x=1796694968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9SfLq8Nch8tFc4Is8UBZICck1moV5O5xG71zn2Cfr3g=;
        b=ityOx8T98dSFpCP1rRjg+9qXDeDGRei2ucp0VpZo6i7p37hR3QNwHNFVUtDCbn8crj
         1JuloCwjLwY6sC5YrGpX1b+dgB/qQYyfjvssYQuwI3WEsvbp7xPUFDf9CBJmSS+2PiS9
         l2UBSm3sRMGbvCTjpzzRtdpAuA03Igbyqax5Znyv1ggSaMZwUUIBJNuGk48DTzREqksi
         IE/gUT0hTQcqRIRWEUXQAGC3wlTSHjhJM7YD7yngM/eMMCOCfmPtC7vl78ChqA8kPXOv
         ASIpPZuIYkOS37oI2Nmd8s7sFYVcHoirwBhAhyiX8K+kmQqhPZucXKys0D/7lyHlFOvW
         v6Yw==
X-Gm-Message-State: APuU4Z+9jree5/nY1DQlmtLZcNsXNbTVcA6YS5VHs12krYEoxpZ4Riqy
	EJ/H//9tmw5FF2VGgTzVrX/qrkC4X1yh7yHwf/Qs5QWa6MSnNEk9Dm6RZ8ZPR2LV6aEEfCSX//8
	SVx4N
X-Gm-Gg: AZFdTZfn39ujli/IdLCvGAwwTQFrlU6w+7ZI7v7RObeeLVHMUxy4L3IAzrIy05WfPiC
	/L4SUl0TPXkOjIcU15SfCfNgwys1Z3S9wu5J9Ofuy2GrYFJcBJ9xLrpgyORbJS7WPit+FV6RMTG
	IQ+75sDJVqFnH/89N0k0uvUGuh5bnmC3Va9VGpjxWpDf2Tx7bOWkzqtBBORKr4Rgmllqk1ZzXz9
	Nv9Ec+x68aKRQdoNuBMzY0PMglVMwRw4Rzssmwy74lp7VHy2oK6c7dGY/lSu8MgitGa1iOJxeG5
	0Z/hVDn6CMT6CLttPfaV5q9HgCXwczQVD644f1MRX2GDav941rGx9yFncuTqHdsOzaXFhQFPFOq
	xtkXW51coFl7Rks3WRgKNtyhdnIBmYBDZh6uvVcZo1IexX4dAz7/0w1kO/rKjDgsF8W9ZxyU+0H
	+MArtuYh8BoOhXlcgFbgf3e2/b5qsRy19EHJtL8wFfohU9LuA4O6oDZsZmOuRjZ1WIMw7lj0toc
	c9s5cGkv8FPSp+tM9s6pcsVZB4ti3GPu424KurhqEMVqc+Ruvt3p9x/SLbxdOdeLNYNLpvYLGHY
	7sEN6ha+OhqB1KBHQjovltbD3U1HsBB7ubaunKsfD0RPpdbeJPVSeluWPbicPCNuNbB1cAJkcEU
	PNMBZuXfECFrsJ6RmuB2ExumStf4=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr417500875ad.58.1796090168478;
        Mon, 30 Nov 2026 17:56:08 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:08 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 22/26] ipc-run: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:35 -0800
Message-ID: <20261201015526.1956497-23-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133641
Content-Type: text/plain; charset="utf-8"

IPC::Run and its IPC::Run::Debug, IO and Timer modules use base, bytes,
Carp, constant, Errno, Exporter, Fcntl, File::Spec, IO::Handle,
overload, POSIX, Scalar::Util, Socket, Symbol and Text::ParseWords, and
IPC::Run loads File::Basename with a string eval, which perl.req cannot
see. The package only RDEPENDS on perl, so these modules fail to load
unless something else installs them. Found by the perl-rdeps QA check
and by loading each module on qemux86-64 with only the package and its
RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../perl/ipc-run_20260402.0.bb                | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/meta-oe/recipes-devtools/perl/ipc-run_20260402.0.bb b/meta-oe/recipes-devtools/perl/ipc-run_20260402.0.bb
index fa4ffd5907..583197bc2f 100644
--- a/meta-oe/recipes-devtools/perl/ipc-run_20260402.0.bb
+++ b/meta-oe/recipes-devtools/perl/ipc-run_20260402.0.bb
@@ -17,6 +17,25 @@ inherit cpan
 
 EXTRA_CPANFLAGS = "EXPATLIBPATH=${STAGING_LIBDIR} EXPATINCPATH=${STAGING_INCDIR}"
 
+RDEPENDS:${PN} += "\
+    perl-module-base \
+    perl-module-bytes \
+    perl-module-carp \
+    perl-module-constant \
+    perl-module-errno \
+    perl-module-exporter \
+    perl-module-fcntl \
+    perl-module-file-basename \
+    perl-module-file-spec \
+    perl-module-io-handle \
+    perl-module-overload \
+    perl-module-posix \
+    perl-module-scalar-util \
+    perl-module-socket \
+    perl-module-symbol \
+    perl-module-text-parsewords \
+"
+
 do_compile() {
     export LIBC="$(find ${STAGING_DIR_TARGET}/${base_libdir}/ -name 'libc-*.so')"
     cpan_do_compile
-- 
2.47.3

