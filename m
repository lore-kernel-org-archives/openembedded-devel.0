Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2395.1796090171178952000
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DPg6jq6u;
 spf=pass (domain: konsulko.com, ip: 209.85.214.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f05bc71e01so47100775ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090170; x=1796694970; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AZqbRCdBn5SIScoSAB8yD8wxK5MoHtDinIYttkj0qM=;
        b=DPg6jq6u7Mwr56OUty+/Nb3okT/+Bf1AdzD26h3A2dMotorsYurcj1ThR1k6EK+HEO
         ETS0zHj3C2t/M3DmkYJ8eMOln54lykI3DTUwStbFzdMMNN51LnURyvjz09ADeisqm18+
         jxF0aeDOBZoSn25kaNfGtKvU09x57/OtEONzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090170; x=1796694970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AZqbRCdBn5SIScoSAB8yD8wxK5MoHtDinIYttkj0qM=;
        b=1zy8eW+TYRLp28Qk3RwAnBQvl6LBmTq6Yw3ENYQFaPGtvDinNRcVOpvs/MtiSNf6hE
         Ff81Oz4Ioi0xqw+NkKHJ6DaVNMXCN2m5sr9PfFw39CRbPkUd+/M2WyGQFSkiCG7Kg5i7
         HAAKUUcMw3YiGGMGLs4WoqER43q2vbieqRQCn6rjZJXAItmRB2jy0yGby5N/xR3mg8dI
         b6l21q2aEmCPZ/jryTbIQfQ7nYhGT4hnIUG/DU8i7+Cdu0uq05EauTsT2vHJsUfDxisH
         WC88VEEH1m0hGELEfL1KcMz1xZI5nZLHubSwK4QOyhtpM237vesV7Rc1eJCMjfhsndHa
         u1ag==
X-Gm-Message-State: APuU4Z9BfPPAOo8KfRi/LTvnbpQ9aRbeEsClrmY3YpxGZbvaSa1Q8u2n
	3QKzWCVSbxxn3jRutTEBEWfZJaxOwLrTgIhC8Ld3NmtC4/+giGEzKgmR78s3in9dc0K0m4YV5f8
	UgEDc
X-Gm-Gg: AZFdTZer1GdpRT9IS+q7JNP9/IpxV6oooZp2LFOJEpqiBuUzaW9ftX7KBhsh5Hji59d
	tnphuYZKSdVXIVOKUQS3cd5qzmDfygcRHL6Kt+jpRT5eIT7LGMUts+5KUyPBwwCuPztAlwRQmiS
	OiT3D2TzcVBLSLOP6la9jkGwMFTY78kAZmSri/yL/bNP8YqSqLt9rC89wLjYRUmEDTJQQanYgFc
	wiBoIdx5d4kp0RcQvsv+iDelAv1zIsBGu0o5lCj7Yk2wVrZRzD57mNoNtv/gpwQrF+oi6aM5Yzb
	Q5P/3MUs1CxwMGxH+QJWNf3sm6rrBEJ1X/4GUQUBcPen3363DjVdYLSjzNMxDz6RtYsLZOHoS7Y
	1sH5RbEaUN2bKPG0SV1xW0uUoaoC3k6bXj1YByojii7seXRQ0MZOr7cvUP+WePsy9nZMySdshlL
	4Ukd28whCIsMR+KSvtN513V5v3uYc/5ZsoQdg12pTk0Wo/O6WS7kKAcXOQXhbR1bn17oJM7RXHb
	aM8pg55EGKqF4679nyOnWmelScOTmmoxa8W7HPtpnkxCGS7HgAeKbkfhww3UNV+tZZc+OCR/UgS
	Rh2yJrOon1dlOIS0KWc+Agz46+umLs4YXrFHorz6WCTVqDahieuUbKBTPC18MfDmGiQ5m4Wty7q
	UcfV6XO0XEmydp+DBF4OPEzySKoA=
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr377102225ad.4.1796090170538;
        Mon, 30 Nov 2026 17:56:10 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:10 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 23/26] rrdtool: package the perl bindings in rrdtool-perl
Date: Mon, 30 Nov 2026 17:54:36 -0800
Message-ID: <20261201015526.1956497-24-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133642
Content-Type: text/plain; charset="utf-8"

FILES:${PN}-perl uses ${libdir}/perl/vendor_perl, but the bindings are
installed in ${libdir}/perl5/vendor_perl, so rrdtool-perl is empty and
RRDs.pm, RRDp.pm and RRDs.so end up in rrdtool without the RDEPENDS of
rrdtool-perl. RRDp then fails to load with "Can't locate IPC/Open2.pm".

Fix the FILES paths for rrdtool-perl and rrdtool-dbg, and add the
modules the bindings use that are missing from RDEPENDS:${PN}-perl:
Carp, DynaLoader, Fcntl and IO::Handle. Found by the perl-rdeps QA
check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-extended/rrdtool/rrdtool_1.11.0.bb | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/meta-oe/recipes-extended/rrdtool/rrdtool_1.11.0.bb b/meta-oe/recipes-extended/rrdtool/rrdtool_1.11.0.bb
index fff3cb2ebf..2f2d862cd0 100644
--- a/meta-oe/recipes-extended/rrdtool/rrdtool_1.11.0.bb
+++ b/meta-oe/recipes-extended/rrdtool/rrdtool_1.11.0.bb
@@ -135,17 +135,19 @@ FILES:${PN}-doc += "${datadir}/rrdtool/examples"
 
 DESCRIPTION:${PN}-perl = \
 "The ${PN}-perl package includes RRDtool bindings for perl."
-FILES:${PN}-perl = "${libdir}/perl/vendor_perl/*/*.pm \
-    ${libdir}/perl/vendor_perl/*/auto/RRDs/RRDs.*"
+FILES:${PN}-perl = "${libdir}/perl5/vendor_perl/*/*.pm \
+    ${libdir}/perl5/vendor_perl/*/*/*.pm \
+    ${libdir}/perl5/vendor_perl/*/*/auto/RRDs/RRDs.*"
 RDEPENDS:${PN}-perl = "perl perl-module-lib perl-module-getopt-long perl-module-time-hires \
-    perl-module-io-file perl-module-ipc-open2 perl-module-io-socket"
+    perl-module-io-file perl-module-ipc-open2 perl-module-io-socket \
+    perl-module-carp perl-module-dynaloader perl-module-fcntl perl-module-io-handle"
 
 DESCRIPTION:${PN}-python = \
 "The ${PN}-python package includes RRDtool bindings for python."
 FILES:${PN}-python = "${PYTHON_SITEPACKAGES_DIR}/*"
 RDEPENDS:${PN}-python = "python3"
 
-FILES:${PN}-dbg += "${libdir}/perl/vendor_perl/*/auto/RRDs/.debug \
+FILES:${PN}-dbg += "${libdir}/perl5/vendor_perl/*/*/auto/RRDs/.debug \
     ${PYTHON_SITEPACKAGES_DIR}/.debug"
 
 # http://errors.yoctoproject.org/Errors/Details/766911/
-- 
2.47.3

