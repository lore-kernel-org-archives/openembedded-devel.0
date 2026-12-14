Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88514.1797289557815003885
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=QGgX48ll;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so85919f8f.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289556; x=1797894356; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nZE6gBXunMT32REaQAEuujxFAguH3Dm7l6DaP3mwR6c=;
        b=QGgX48ll/XKindO8AGbuJBCig25m+/HGhQDAjNEmlA3+OekRSd8gpbbLeM7JBbBKJ3
         vdOVrmGJSjlFRBha4wk8BWjDApn23bmrh1ZojsPil5y/nANM0RWULsgzhszgdDdZj2AS
         UiLcd/spG900lurazzIvGAHGa0OEzojF60dWY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289556; x=1797894356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nZE6gBXunMT32REaQAEuujxFAguH3Dm7l6DaP3mwR6c=;
        b=TOIpkhzyRnfuc0YtDDZ08ISNiPgUMF94pzDTNIy8LaDlOmwCi8Z3hlojP6ySJOxxf+
         KJMTpm4EASmZDHTeW1KRWdUmaCQSkDOPk23d5PsmbicDMeL9k6/glVL7L5ES6F0BhTNi
         fGPV6/9x6c6H8MOSynUjE8/1Ox3nzsUetwI9A/4vg+9qU1yjHaAZjhaQ5McVSCK/FB7p
         zwILGjL9wOIc8kgIK6K+IoUpOdYZtNEXCjQ3S5wNhmW+nLTQHSo6aUFQnePFDHd4NzH8
         6HnuI1AKQDltajmytXTDpUpH2hPChl3FBxPA8V2fygMMRQhX1PcSU/sMw34E0WrzT3Z5
         XW8w==
X-Gm-Message-State: AB4q+uGXf2M1t7eOp5Myng1sCi9wBDuAw2eKTz+EJofijz+sefIXZBg3
	HJrr6mtTucoTlcIERyJyMogwYHDi/2WA+T1Onsdd431FmpGEVwDVSh8wvM5gBXXW4icfGBi87W1
	sGbEjkUc=
X-Gm-Gg: AZFdTZeCxwNnwpY5Lrvqz3y3UZajtojk0iPn8mmuVaudkuWjoXKoyf0x7kO10i5pr3l
	0rLzZDk79e5DZH/3erbICfA0i4yMcTfUi1TJuVF+dbdpZlIlvGzR34yMEmrvQFXovQpmD9tun6F
	tf7M0h+UTBg+3PgLxMePn5LhHu8rQJsX1UX58maLznA7f9DF/FEm+MRQPMgQO/XS7K9RJ7i2KYj
	ZSGZBmdMY3gTwvTOo2FYac0k+e0pTAd6QL6K1rI8/jI69UX+j5CJ2JyR+OUqKB3/ipHyJaYer41
	SBIRj9wmk8w6UB+H4XYLmvjze+vvi3hK853DPClPApNZRIdPQq641QVpKPKUqssT2xJIfnhfmws
	eBqkFFI5RYLAbiPaHgpbQQdwi2j4rCtd5Vrgwu+zA/ItlGxUqFEw5GzQyv+q+5nwioPFOjeFzS0
	SCl1vROG/gTdHX8zq4Ye2oo7i5lGpY+kt/kxp6Fnx3Jts+TIZwANyT1Wse5Do/7qi8rInxDnsTa
	LX8RJkLGND9K6yJbgIPITZRJRAcVhyPf3jrba1yErWSOVP63AVdtM/zOnHTVdy1yCwecJQwSd3A
	bZQ2IyZee35QiWiWUADA9fEUGab8V3KZ5ajB2SMGpuPds/XuI58VOpBo2g==
X-Received: by 2002:a05:6000:4b12:b0:4a9:1b17:4f34 with SMTP id ffacd0b85a97d-4e92502b3bdmr242810f8f.50.1797289556430;
        Mon, 14 Dec 2026 15:05:56 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.55
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:55 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 09/21] meta-networking: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:28 +0000
Message-ID: <20261214230540.44986-9-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134443
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb   | 2 +-
 .../recipes-core/images/meta-networking-image-ptest-all.bb  | 2 +-
 .../networkd-dispatcher/networkd-dispatcher_2.2.4.bb        | 4 ++--
 .../recipes-support/http-parser/http-parser_2.9.4.bb        | 2 +-
 .../recipes-support/netcat/netcat-openbsd_1.238.bb          | 2 +-
 meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb      | 6 +++---
 6 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb b/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb
index 2cb3c72948..e878a95905 100644
--- a/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb
+++ b/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb
@@ -12,7 +12,7 @@ SYSTEMD_AUTO_ENABLE = "disable"
 
 EXTRA_OEMAKE = "CC='${CC}' CFLAGS='${CFLAGS}' LDFLAGS='${LDFLAGS}'"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
   oe_runmake
diff --git a/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb b/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
index ed58063414..31fc4e9fe2 100644
--- a/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
+++ b/meta-networking/recipes-core/images/meta-networking-image-ptest-all.bb
@@ -11,7 +11,7 @@ require conf/include/ptest-packagelists-meta-networking.inc
 # Include the full set of ptests
 PTESTS_META_NETWORKING = "${PTESTS_FAST_META_NETWORKING} ${PTESTS_SLOW_META_NETWORKING}"
 
-do_testimage[noexec] = "1"
+do_testimage[noexec] = True
 do_testimage[depends] = "${@' '.join(['meta-networking-image-ptest-'+x+':do_testimage' for x in d.getVar('PTESTS_META_NETWORKING').split()])}"
 
 do_build[depends] = "${@' '.join(['meta-networking-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_NETWORKING').split()])}"
diff --git a/meta-networking/recipes-daemons/networkd-dispatcher/networkd-dispatcher_2.2.4.bb b/meta-networking/recipes-daemons/networkd-dispatcher/networkd-dispatcher_2.2.4.bb
index aa7c9b8736..616a85557f 100644
--- a/meta-networking/recipes-daemons/networkd-dispatcher/networkd-dispatcher_2.2.4.bb
+++ b/meta-networking/recipes-daemons/networkd-dispatcher/networkd-dispatcher_2.2.4.bb
@@ -20,8 +20,8 @@ SYSTEMD_SERVICE:${PN} = "networkd-dispatcher.service"
 SYSTEMD_AUTO_ENABLE = "disable"
 
 # Nothing to build, just a python script to install
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -D -m 0755 ${S}/networkd-dispatcher ${D}${bindir}/networkd-dispatcher
diff --git a/meta-networking/recipes-support/http-parser/http-parser_2.9.4.bb b/meta-networking/recipes-support/http-parser/http-parser_2.9.4.bb
index 82a6e5bad8..65ff23ccfd 100644
--- a/meta-networking/recipes-support/http-parser/http-parser_2.9.4.bb
+++ b/meta-networking/recipes-support/http-parser/http-parser_2.9.4.bb
@@ -17,7 +17,7 @@ SRCREV = "2343fd6b5214b2ded2cdcf76de2bf60903bb90cd"
 
 EXTRA_OEMAKE = "PLATFORM=linux"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     oe_runmake library package
diff --git a/meta-networking/recipes-support/netcat/netcat-openbsd_1.238.bb b/meta-networking/recipes-support/netcat/netcat-openbsd_1.238.bb
index bcb75408e0..d4c8a84d17 100644
--- a/meta-networking/recipes-support/netcat/netcat-openbsd_1.238.bb
+++ b/meta-networking/recipes-support/netcat/netcat-openbsd_1.238.bb
@@ -20,7 +20,7 @@ inherit pkgconfig
 
 EXTRA_OEMAKE += "'LDFLAGS=${LDFLAGS}'"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 netcat_do_patch() {
     cd ${S}
diff --git a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
index 832619edc4..9e2dfcdf8a 100644
--- a/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
+++ b/meta-networking/recipes-support/ntpsec/ntpsec_1.2.6.bb
@@ -46,9 +46,9 @@ PACKAGECONFIG[refclocks] = "--refclock=all,,pps-tools"
 PACKAGECONFIG[seccomp] = "--enable-seccomp,,libseccomp"
 PACKAGECONFIG[systemd] = ",,systemd"
 
-CC[unexport] = "1"
-CFLAGS[unexport] = "1"
-LDFLAGS[unexport] = "1"
+CC[unexport] = True
+CFLAGS[unexport] = True
+LDFLAGS[unexport] = True
 
 export PYTHON_VERSION = "${PYTHON_BASEVERSION}"
 export PYTAG = "cpython${@ d.getVar('PYTHON_BASEVERSION').replace('.', '')}"
