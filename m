Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2384.1796090150884350993
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=BJruAZx8;
 spf=pass (domain: konsulko.com, ip: 209.85.214.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so82990575ad.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090150; x=1796694950; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XFLL7XdURtrQEZrioQxMUb2EyBQMrR3tnTj81qBQBA=;
        b=BJruAZx8O3QRy/HRW7vP3r2vbU/PywZraH9mqSPT9loyS7RbgKX84K9J5CCRhf5RZ9
         J0BvOOZ459bsOauyqc+y9o4+jy0SJZ4tIzyzB0BREMIqFvFuoNoXdYfXOGYdFKuznbTU
         gOgHKegCgbiEyzCLOhJapoPuZBX4dpSkEqaEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090150; x=1796694950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0XFLL7XdURtrQEZrioQxMUb2EyBQMrR3tnTj81qBQBA=;
        b=wgro9NRZjEV+6DahdWyybPB8wEDdUbrj6a4zspwT4qPyFQfECacyHymE6sGiQ/s1mX
         UzgxwTR4VZVod/DVp8qxOb3clIY1PxOLhdog13uY7ayB2dC4AC5JXG3egGndV2xCz3ho
         NWxGf097d/7KIU0s8iHh5DVeDPFK0hrT5zkyRkpb42w2nCrPefJjztsrETM272OcJp9d
         cX/ndn9Ze+0PwdZv0VL/Qe77UD9+wLBZqRGdKdDtPuRVQg4eWTK/oYRehCvKzdHZDvVt
         WN9H/Kx/uAOTxm77LjJz7g8G6DfL49VIR2YXJcHmlCqdQv+hbBj0iTx1M+VU3jJ856Xy
         hf2A==
X-Gm-Message-State: APuU4Z/oxlQNzw714GqfhISRqXRjnTemQTCGq2jLJBv3/dbqarOsBc8J
	22FIUbdjlugn3J3CBCDI7k5vo55D9E2N+hs6Dv/vn8HzG2BUPYnvz5/q0IqSeRfsiD89+48enTw
	D70xG
X-Gm-Gg: AZFdTZceMK0PamCBM2uKt+EL01Tso/LA4wxBSBbe5KxDiKEz5ovPVwWXpszyCfzgK9L
	HeaJFjNbX8sLRVocv6x0mHYw2HeJzIUOd6wShkvH3ZnGN3mJNVkwJhhJgiQh7ev0sqzQ+YvMxuQ
	WSgogQN1heRXfd6GqAeO+H7MaSN1YjydauB0ySGGB8v9H9zfaJGDFIMwx4Q/j8EQ9bGp2wK+XAM
	y6p+JULclSKszyOI37mFgT9IV9efX01ovuRpUAdQ9j27Es3Va0VugnFvGDKxAHnlPo9beNzi/Lr
	a38ZZPZQC+5vcWhyLLfxtyOLPiaXa7FUy9gNTfmH5aqqqgLL159O4rFp4HRUAtDAvINnG/2/33o
	XssE5ReAjy67BurZQMqVkojwmnbdImFc+izBS9mlnD3PadN3dTr1wIQp26S2C6hDNJScUt2qjN7
	rj/8xK1xNk7nXoHJQYwlVy5DUYREAp5KuIJ593KDFK5LSIMy3ndKCPkPlLCv1Qn7ZXdPhG1DTie
	xgYt4FT9SVVyLXJLxyFgs3df9GkdfLiD/rt0kfJ64rLWXU7sgVQEW+M6eKeXPeA1HoBdYHGIKDJ
	GOjcnla6/7dqjWvUXCH83ePunxGc36Tb5Y/5YSYnTus1Tf63guVcknPAz0UEVXtxMFTEPTqKhZA
	/beIu6a0Bfb18V6lTWvr5Q/JEbRqQ
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr276353675ad.31.1796090150160;
        Mon, 30 Nov 2026 17:55:50 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:49 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 11/26] libconfig-general-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:24 -0800
Message-ID: <20261201015526.1956497-12-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133630
Content-Type: text/plain; charset="utf-8"

Config::General uses base, bytes, English, IO::File, FileHandle,
File::Spec::Functions, File::Glob, Data::Dumper, Carp::Heavy and
constant, but nothing in its RDEPENDS pulls in the matching perl-module
packages, before or after "perl: generate perl-rdepends.txt with
perl.req" in oe-core, so the module fails to load unless something else
installs them. Found by the perl-rdeps QA check and by loading each
module on qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../perl/libconfig-general-perl_2.69.bb             | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/meta-oe/recipes-devtools/perl/libconfig-general-perl_2.69.bb b/meta-oe/recipes-devtools/perl/libconfig-general-perl_2.69.bb
index a3bb37e17c..18a51a479e 100644
--- a/meta-oe/recipes-devtools/perl/libconfig-general-perl_2.69.bb
+++ b/meta-oe/recipes-devtools/perl/libconfig-general-perl_2.69.bb
@@ -16,6 +16,19 @@ EXTRA_CPANFLAGS = "EXPATLIBPATH=${STAGING_LIBDIR} EXPATINCPATH=${STAGING_INCDIR}
 
 inherit cpan
 
+RDEPENDS:${PN} += "\
+    perl-module-base \
+    perl-module-bytes \
+    perl-module-carp-heavy \
+    perl-module-constant \
+    perl-module-data-dumper \
+    perl-module-english \
+    perl-module-file-glob \
+    perl-module-file-spec-functions \
+    perl-module-filehandle \
+    perl-module-io-file \
+"
+
 do_compile() {
     export LIBC="$(find ${STAGING_DIR_TARGET}/${base_libdir}/ -name 'libc-*.so')"
     cpan_do_compile
-- 
2.47.3

