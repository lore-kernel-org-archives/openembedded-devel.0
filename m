Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.163.1797524466386289070
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:21:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Wnw/5saz;
 spf=pass (domain: konsulko.com, ip: 209.85.128.43, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9983215e9.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 08:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797524465; x=1798129265; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGTNyWoPiK1wmW3r3/zMgLDP622Bk2N24yN49RLxhFU=;
        b=Wnw/5sazjwBk9oLAjZI7oD2iMSq0B/Y1Mmra+8Vwh2x/2lddoYrWyeH46fXkQS1c1a
         0owRT/d2B3DKEMxGlKA/f+Nw+k/9rzCHWDHZ0jPVLwYXMrb5pv7/amOksG5OsSek4Nln
         ZSrkq04EfNYk1xsTJVIaCIO5belQ4xL3Bzr8c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524465; x=1798129265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGTNyWoPiK1wmW3r3/zMgLDP622Bk2N24yN49RLxhFU=;
        b=cBkiMBNvkdXSoxwWIPU8rTXK+8wZceREAHaywaESZ2daqnj7ik0piof1UyxzwXFqis
         RQKr8vKu4xVhZT2D2MwRr3BPOXqGASt3sMnGffBlAkoyMDeNH3pNiF4GlZz/K7gAM/TZ
         0HOyJqCQlhMDcFYeVN+jjDkoMZFAY4pmTwm4aw77jnUkSy9MK69VyyIBpC5lsdfxh3LB
         iPBjiNsVoqP1LwcQT5sXlLWKidt//3Bfs9V6Bv8FOsLv8Og/c6qemvvx+/ygGRoqQ5rZ
         Z3F3hZJg58GEwBpGPA3mgOn28SNhVhh+Ym8l61BLvfDJwlOjvBofi/1C8aQSx0PR5Ch4
         wweg==
X-Gm-Message-State: AB4q+uFOrIg4nrizUgoAFB+gV9h3EYEnrppQedW8KkyCDKMWGuC8k2yJ
	03r+5BhcIPDpbX0d1Z37QP5nLtYwzzzJm+5pswdQgMJ0YAuo/sEwHPKLNj5HQKNl+mbeDs8UEst
	bM+w5UOw=
X-Gm-Gg: AZFdTZfzAGZL3x1loJssclklGdC5Q+gqvk2yi8ZzTUUsh0aLEbxTcKA7jkebIbiYoz9
	rR61UKOA3NnVRrGntOO8BKqwgNpGjK5E9WlUFEXlmQ5P02e7TOxe087wgXyXeSI65YQcnN8AIbl
	GdqAnrBQi8i7aIl8kHFZPkM7NfP37vD0ewxcqMkDtYW14uHZAKoc2K0OeZQiTw2eqKCRxvyP8rU
	84Lc5ti+iYDAcr3AnLthz8joBQKrxm2Gywj0KOsvrsXn/OxkglXi651RV3bQWheWinVN6TIYuAh
	ZTceRU/EArHITg1DwCGMv6OuQvNSBvNHABIJ2ZIst6+ui25kg6a0aj/9+J+DqfegOS/a9EbggDz
	5flJH/2sQi7MduBbFhYhLWWu9bOwO1c3LX957p5JkzPTsZy2QBdIQ5T1M6uK+TvId6rZuNbeQy3
	bvyoDhRAxVjhjf49GnfIX031eReDC69BkbIyV9mTR/RlAY5DbYdw0J17PZ5Ctz6IsFmSPQd491b
	2Ue0BzkTJLOaMRB3HpgK70cCXeXD7FuoKsL72ehXImET6ck0+fld4V/9BNUXwPjyjkNoShpaRPQ
	y+Gpoz3hfeHElCljyNfvLzc/kTUwcYhK11PW3NddTeaxamwzCdpw0ZxX8/gMTCHbJ7YqLHW8mG1
	KQVdyzFthxOFd3/OeHiaI02uevb2+ZWI5qGEdQlDdRClYxZ3uqcM6Gzt72s1Pn4hOCdqbMtAiJI
	Ee2FtfZc8N/fjMUbAiYCeA
X-Received: by 2002:a05:600c:5394:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bd9e0eec62mr47316455e9.34.1797524464437;
        Thu, 17 Dec 2026 08:21:04 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm639085e9.2.2026.12.17.08.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:21:04 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-networking][PATCH] meta-networking: Use booleans for PTEST_ENABLED
Date: Thu, 17 Dec 2026 18:21:02 +0200
Message-ID: <20261217162102.521331-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 16:21:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134609
Content-Type: text/plain; charset="utf-8"

Convert PTEST_ENABLED checks to use to_boolean(), following the
same change in openembedded-core:
https://git.openembedded.org/openembedded-core/commit/?id=325845f5b5d8c3b3f5266986c85accef7f5db05d

Affects firewalld, mbedtls, nanomsg, nng, lldpd, libcoap, openvpn.

AI-Generated: Uses Claude Code
Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-connectivity/firewalld/firewalld_2.5.2.bb         | 2 +-
 meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb | 2 +-
 meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb | 2 +-
 meta-networking/recipes-connectivity/nanomsg/nng_2.1.0.bb     | 2 +-
 meta-networking/recipes-daemons/lldpd/lldpd_1.0.23.bb         | 2 +-
 meta-networking/recipes-devtools/libcoap/libcoap_4.3.5b.bb    | 4 ++--
 meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb     | 2 +-
 7 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta-networking/dynamic-recipes/meta-oe-python/recipes-connectivity/firewalld/firewalld_2.5.2.bb b/meta-networking/dynamic-recipes/meta-oe-python/recipes-connectivity/firewalld/firewalld_2.5.2.bb
index f6ce810139..5e96f049a6 100644
--- a/meta-networking/dynamic-recipes/meta-oe-python/recipes-connectivity/firewalld/firewalld_2.5.2.bb
+++ b/meta-networking/dynamic-recipes/meta-oe-python/recipes-connectivity/firewalld/firewalld_2.5.2.bb
@@ -173,7 +173,7 @@ do_install:append() {
 
 do_install_ptest:append() {
     # Add kernel modules to the ptest script
-    if [ ${PTEST_ENABLED} = "1" ]; then
+    if ${@'true' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else 'false'}; then
         sed -i -e 's:@@FIREWALLD_KERNEL_MODULES@@:${FIREWALLD_KERNEL_MODULES}:g' \
             ${D}${PTEST_PATH}/run-ptest
     fi
diff --git a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
index bcbaec073a..55cfc7482b 100644
--- a/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
+++ b/meta-networking/recipes-connectivity/mbedtls/mbedtls_3.6.8.bb
@@ -34,7 +34,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>3\.6(\.\d+)+)$"
 
 inherit cmake update-alternatives ptest
 
-PACKAGECONFIG ??= "shared-libs programs ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)}"
+PACKAGECONFIG ??= "shared-libs programs ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 PACKAGECONFIG[shared-libs] = "-DUSE_SHARED_MBEDTLS_LIBRARY=ON,-DUSE_SHARED_MBEDTLS_LIBRARY=OFF"
 PACKAGECONFIG[programs] = "-DENABLE_PROGRAMS=ON,-DENABLE_PROGRAMS=OFF"
 PACKAGECONFIG[werror] = "-DMBEDTLS_FATAL_WARNINGS=ON,-DMBEDTLS_FATAL_WARNINGS=OFF"
diff --git a/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb b/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
index 45fba287be..94bc117643 100644
--- a/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
+++ b/meta-networking/recipes-connectivity/nanomsg/nanomsg_1.3.0.bb
@@ -21,7 +21,7 @@ inherit cmake pkgconfig ptest
 # not asciidoc, and currently there's no asciidoctor-native
 # recipe anywhere in openembedded-core or meta-openembedded
 EXTRA_OECMAKE = " -DNN_ENABLE_DOC=OFF \
-                  ${@bb.utils.contains('PTEST_ENABLED', '1', '-DNN_TESTS=ON', '', d)} \
+                  ${@'-DNN_TESTS=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                 "
 
 # we don't want nanomsg-tools to be renamed to libnanomsg-tools
diff --git a/meta-networking/recipes-connectivity/nanomsg/nng_2.1.0.bb b/meta-networking/recipes-connectivity/nanomsg/nng_2.1.0.bb
index 29306594bd..a103b24727 100644
--- a/meta-networking/recipes-connectivity/nanomsg/nng_2.1.0.bb
+++ b/meta-networking/recipes-connectivity/nanomsg/nng_2.1.0.bb
@@ -16,7 +16,7 @@ UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 inherit cmake pkgconfig ptest
 
 EXTRA_OECMAKE = "-DBUILD_SHARED_LIBS=ON -DNNG_ENABLE_NNGCAT=ON \
-                 ${@bb.utils.contains('PTEST_ENABLED', '1', '-DNNG_TESTS=ON', '', d)} \
+                 ${@'-DNNG_TESTS=ON' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
                 "
 
 PACKAGECONFIG ??= ""
diff --git a/meta-networking/recipes-daemons/lldpd/lldpd_1.0.23.bb b/meta-networking/recipes-daemons/lldpd/lldpd_1.0.23.bb
index 8962554df4..858978f76d 100644
--- a/meta-networking/recipes-daemons/lldpd/lldpd_1.0.23.bb
+++ b/meta-networking/recipes-daemons/lldpd/lldpd_1.0.23.bb
@@ -65,7 +65,7 @@ FILES:${PN}-zsh-completion += "${datadir}/zsh/"
 #RDEPENDS:${PN}-zsh-completion += "zsh"
 
 RDEPENDS:${PN}-ptest = "libcheck"
-DEPENDS += "${@bb.utils.contains('PTEST_ENABLED', '1', 'libcheck', '', d)}"
+DEPENDS += "${@'libcheck' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''}"
 
 TESTDIR = "tests"
 do_compile_ptest () {
diff --git a/meta-networking/recipes-devtools/libcoap/libcoap_4.3.5b.bb b/meta-networking/recipes-devtools/libcoap/libcoap_4.3.5b.bb
index 5a07da4848..c1849f466c 100644
--- a/meta-networking/recipes-devtools/libcoap/libcoap_4.3.5b.bb
+++ b/meta-networking/recipes-devtools/libcoap/libcoap_4.3.5b.bb
@@ -24,7 +24,7 @@ DEPENDS += "ctags-native"
 
 PACKAGECONFIG ?= "\
     async openssl tcp \
-    ${@bb.utils.contains('PTEST_ENABLED', '1', 'tests', '', d)} \
+    ${@'tests' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} \
 "
 PACKAGECONFIG[async] = "--enable-async,--disable-async"
 PACKAGECONFIG[gnutls] = "--with-gnutls,--without-gnutls,gnutls,,,openssl mbedtls wolfssl"
@@ -43,7 +43,7 @@ EXTRA_OECONF = "\
 "
 
 python () {
-    if d.getVar('PTEST_ENABLED') == "1":
+    if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False):
         d.setVar('DISABLE_STATIC', '')
 }
 
diff --git a/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb b/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
index 1045efce07..e459307bc2 100644
--- a/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
+++ b/meta-networking/recipes-support/openvpn/openvpn_2.7.10.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://openvpn.net/"
 SECTION = "net"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=924af2c382c415a0a68d0d9e7b483d23"
-DEPENDS = "lzo lz4 openssl libcap-ng ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'libpam', '', d)} ${@bb.utils.contains('PTEST_ENABLED', '1', 'cmocka', '', d)} "
+DEPENDS = "lzo lz4 openssl libcap-ng ${@bb.utils.contains('DISTRO_FEATURES', 'pam', 'libpam', '', d)} ${@'cmocka' if bb.utils.to_boolean(d.getVar('PTEST_ENABLED'), False) else ''} "
 
 inherit autotools systemd update-rc.d pkgconfig ptest
 
-- 
2.47.3

