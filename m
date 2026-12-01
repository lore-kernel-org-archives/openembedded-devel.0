Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3041.1796092672021816194
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:37:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=TDi0XJju;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so6643105b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092671; x=1796697471; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P+Pe3f2dUuQoZbXAhlcf0WUw8FlwOwrIKQy2XZl8XlE=;
        b=TDi0XJjuD+1VWSpRT2Z99kTJhZSWy4oampuYrMIkJy7kGqBXRW44mJ5UU2ePVzjE2U
         8QydQJXVbL1KXbUWLDEgBRMPS28uUVSeeEnjrHNi1oNtriQBvvJgdU38fG4HMyPEWGrj
         2TwsxUj5kMezoYvpWiR6q/cFk/xq0EIiVsapM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092671; x=1796697471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+Pe3f2dUuQoZbXAhlcf0WUw8FlwOwrIKQy2XZl8XlE=;
        b=L9Gb5ZhrZGM3rPSXk9BXFev7iwanRQD+OpUsVUIubrAnkYYEUDB4TVYW4JX39uDA5q
         gHdcDNWCR5pA4SncrTSUmZ6YEQaPAtfbUElELt6uLhP6nJy8v2OctntjnU34y8A5tL9M
         m6s/Q2puoncD2cNuPOxiqvqkDBm9cUr4zXsze73VAPrQavLZPSbgEMRNoldggHa2ni0s
         WW+d+CmlQh+CxtkhKsYi9byfhz4TyGGYLbdnnSM51ZIC9zvALbh2YB6dzgUEUdjoNMtR
         ysD+b9Nj+fYcwU9ydkS/WzhpgO/ddQ8DLJJ9uMbeN3Jgq24EIn7DLqLPYpAJBb9L4iKV
         Gkhg==
X-Gm-Message-State: APuU4Z/ZqLZZyRPo4aHDpfvFtmD+OrNGE/HfCPa52DDXcVLOTAbnyaO6
	jLH5mbvByQxb0lU8kppFVAQ0WCF8FUS8HddnyKAt68MZoKBgX/+daw5oBdRibT4UODc63DQyeht
	JFNK7
X-Gm-Gg: AZFdTZfEgQXyoAwb4DJnpAXIR1sJEAUCY9lOyFYo55YwYWLIuVQBHvWn3M7ZXqouLe8
	EJZxfdqjoURWDuePIv54IVqL4n26i0qOG2lkxB0hlr7CG/IVHv/LLICoe5O6UInebW28zdMcv4e
	MRDviBBaXh+6cDIfZRv3aWHOJa7euJaf8uccElRjZcP1qcjjPFZX68hXeoRkxU55D9zLD5uPweN
	M/dQfwJPCa+YYugr/bdgdz3liFfhl35OTNp+6ItJOVs37rp6wz1dIuzEkGLTIArWPdGgaY8p1bl
	D9MfS2dtosu3TvJZBBanf9KznZZFNsP1ulN5l+vMqJk5KjLwqahsZg08CBnxoxCsis5w6pljUqb
	SQxaLw9yw9nJ9s8RN4uTuSKl2iNtUVyU7cpKMq7oerplEq/4XZdq4qe4+2ZpM6Gu6XERVI6q3zM
	q3DvlCWUzGcFJyUUGI8JPMYz1mn0WvW/0ftWnrIvs18cCk7tPvHbJ8Kk5S2TbUBkVjqBd5rIu3P
	cZvjs+gVQayBeO1FNOV7qz0gQkZRAppPbRtZzwdW9mgC5DyWUiwwCiVg+yzbqgufTVZzZeDDkMz
	XKEGUVX2c2nHjNYmkZh62HHm6SqzXDRueLd2cOC3UO5+VwnqJ4Qx6R8oDQxpHDDsuzvsoxds0Nv
	TRUakYuQZt/Ua/gMqntFcLZfVHkY=
X-Received: by 2002:a05:6a20:88aa:b0:40a:4b3f:4d68 with SMTP id adf61e73a8af0-40a4b4ed82emr8472943637.12.1796092671376;
        Mon, 30 Nov 2026 18:37:51 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm18806217b3a.32.2026.11.30.18.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:37:51 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 1/2] libsub-quote-perl: add recipe
Date: Mon, 30 Nov 2026 18:37:41 -0800
Message-ID: <20261201023749.2889164-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:37:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133684
Content-Type: text/plain; charset="utf-8"

Sub::Quote and Sub::Defer were split out of Moo into the Sub-Quote
distribution, and Moo needs them to generate accessors and constructors.
Add a recipe for Sub-Quote 2.006008, with a ptest.

The ptest passes on qemux86-64 (15 pass), so add it to
PTESTS_FAST_META_PERL.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../include/ptest-packagelists-meta-perl.inc  |  1 +
 .../libsub/libsub-quote-perl_2.006008.bb      | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 meta-perl/recipes-perl/libsub/libsub-quote-perl_2.006008.bb

diff --git a/meta-perl/conf/include/ptest-packagelists-meta-perl.inc b/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
index 8a97fb2a4a..dc699f0ba5 100644
--- a/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
+++ b/meta-perl/conf/include/ptest-packagelists-meta-perl.inc
@@ -32,6 +32,7 @@ PTESTS_FAST_META_PERL = "\
     libnet-ldap-perl \
     libnet-ssleay-perl \
     libstrictures-perl \
+    libsub-quote-perl \
     libsub-uplevel-perl \
     libterm-readkey-perl \
     libtest-deep-perl \
diff --git a/meta-perl/recipes-perl/libsub/libsub-quote-perl_2.006008.bb b/meta-perl/recipes-perl/libsub/libsub-quote-perl_2.006008.bb
new file mode 100644
index 0000000000..dc1a3ef34f
--- /dev/null
+++ b/meta-perl/recipes-perl/libsub/libsub-quote-perl_2.006008.bb
@@ -0,0 +1,34 @@
+SUMMARY = "Sub::Quote - Efficient generation of subroutines via string eval"
+DESCRIPTION = "Sub::Quote provides an efficient way to generate subroutines \
+from strings of code, and Sub::Defer allows deferring the generation of a \
+subroutine until it is first called. Moo uses both to generate accessors \
+and constructors."
+HOMEPAGE = "https://metacpan.org/dist/Sub-Quote"
+SECTION = "libs"
+
+LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=cbfad6e324ce5ceae2608874ddea0133"
+
+SRC_URI = "${CPAN_MIRROR}/authors/id/H/HA/HAARG/Sub-Quote-${PV}.tar.gz"
+SRC_URI[sha256sum] = "94bebd500af55762e83ea2f2bc594d87af828072370c7110c60c238a800d15b2"
+
+S = "${UNPACKDIR}/Sub-Quote-${PV}"
+
+inherit cpan ptest-perl
+
+RDEPENDS:${PN} += "\
+    perl-module-b \
+    perl-module-carp \
+    perl-module-exporter \
+    perl-module-scalar-util \
+    perl-module-sub-util \
+"
+
+RDEPENDS:${PN}-ptest += "\
+    perl-module-lib \
+    perl-module-test-more \
+    perl-module-threads \
+    perl-module-utf8 \
+"
+
+BBCLASSEXTEND = "native"
-- 
2.47.3

