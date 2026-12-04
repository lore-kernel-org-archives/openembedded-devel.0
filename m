Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4224.1796376381815793349
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F1k5EukB;
 spf=pass (domain: gmail.com, ip: 209.85.216.48, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so390982a91.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376381; x=1796981181; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnTjvP/14e3XxmEtAS0+Q16zJsV9Nz9wi9rzYpom8SI=;
        b=F1k5EukBr1WIv224eLUMmbVOWVYMkifGuNv+Z1jwBZDCyrh/GAkVHk5XRFNZq5r64h
         tfaZEJoCugNo5FibDvblE9JY9P/xdm2eAEaycqywPBH3iyKpvyzCgymQYFiC5kCJQGzg
         5fqZiWb2GumCDDbqFfQHYuADBkUzHAzY7HUH47ojfVZWZhgDx+gEKIo97OrpJPSyYGSw
         N7lIbZnpQbtHFGKIJWaOXexFygtcjFj/LPIj8koQbzZjSKUcTGuWisUDDneekuMBwY7o
         IMlzhmp7N+EQLQIlA2bq3PkoOnC3S/Q2kifAaxKzKNuRArujcBP66hyxnZPJkWsrKDZX
         CSmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376381; x=1796981181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnTjvP/14e3XxmEtAS0+Q16zJsV9Nz9wi9rzYpom8SI=;
        b=oYSA1FZiGT43bVDniygzV9ykbc+/wUG36KmI8ZS6Ud9Xvb7Aceaony/QfXfOE3ogAg
         qCW6CgC5w2/uRcDPQgcg2gNkl1HK4IK3F1ypeYX4H8kFSlrFG5SQ9a14Wjn7AzRSAo6F
         omfHowqbVZOgtieaJ6PFgTGF1FTn653dmrRp7BJefxXMKQE+rCnHIxjMfA1JvdVysrUn
         SwB+D1hx8sIfQDHl79c1pUSwSkaeEOzjXrl3raEqQaol/0o+PEQTr981dyviPv2/qzqn
         ZfdTKQ4RO1eBLCPaQqTDl7dYVTIW1lCox9kQ/iBPv+jsk3alZvzqJb1OglPseEjru5Bh
         i1fA==
X-Gm-Message-State: APuU4Z/6SPVHgpB2FORJcHJyAuahUnGyQj20rfa2DkmjAFIzucksUXL+
	SEDfamwRVJJ47FgnO31USnXwGm2BQE/I92RTjpTgBzMA0H1oqZpePqczKHd3OQ9Z
X-Gm-Gg: AZFdTZcFfs7Q7DU7JNNWs73tX1RVaEyGw3p0Yu/6fi80/hPiW3h1nA7HWm5WEkfi9dd
	aOjhUTDmGVl1yXair4rR/gjca/g4DqVBZw+smDoG/TT8VpUsyllHfhl546kTLAzak/4FXN+ZDrj
	eSK1DUkT+FCcwhyiOAgrzDnp0QZnVf577/0Rt5rrwcaHWaQOLKFXQt9AAx0T0srRCGoIcgl3WUk
	WrJBJkvrWX/TL0/J8XMnV9/mvNN4sfyu/uHWkAP8myrWgGUTLHcBdNKLsnxf/LgBy76a+aPoUmk
	iDVh0b5PTv2xOPJf+dZs9fbEG+pt7kkjP4SW/tqbyDbTcqrS6xWEEuI3DTLk85zg9wm47My8d8d
	9SwMFO98l9xeM6LlWiqyta8ZIP2IJFrKmUtJu2WplTafUUEWAJdQttTUltwG67ttfdSv129Ps6n
	2UURkcc7+kXqkyYciAzt9p7X5sSST+uWzIhS01G50+Mhmx5ylaMjvY1n1f8FvLaqbZoBB7L1hxz
	JnGc2YPzeSZEHhECnlNqzjvXS8NXPR4nS0m54KK2fykv5AscNOMPnlZgN5p4JaBg+1/Uu3CxJ+a
	lk1592xtfG9qtd0LrVeC0dUcXNJ9SYCNgV4RQXEunWXR+xt2E09IBpe6Y3u3XSRSHcU6eBa5kV1
	6oNUhs97kv0zZO/AbpWbCKA==
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr1271056a91.4.1796376381065;
        Fri, 04 Dec 2026 01:26:21 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:20 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 2/10] apache2: upgrade 2.4.70 -> 2.4.71
Date: Fri,  4 Dec 2026 22:26:01 +1300
Message-ID: <20261204092609.2479561-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134018
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

Fix [buildpaths] qa issue in config_vars.mk
  ERROR: apache2-2.4.71-r0 do_package_qa: QA Issue:
  File /usr/libexec/apache2/build/config_vars.mk in package
  apache2-dev contains a reference to the build host HOME directory.

Changes with Apache 2.4.71

  *) SECURITY: CVE-2026-119618: mod_http2: heap corruption and RCE in
     assign_headers (cve.mitre.org)
     Concurrent Execution using Shared Resource with Improper
     Synchronization vulnerability in Apache HTTP Server's mod_http2
     in assign_headers() can lead to RCE.
     This issue affects Apache HTTP Server: from 2.4.55 through
     2.4.70.
     Affected releases of mod_h2 from GitHub: from 2.0.8 through
     2.0.42.
     Credits: Anthropic's OSS Scanner, as vulnerability
     ANT-2026-MAPKT6MZ

  *) SECURITY: CVE-2026-109163: mod_vhost_alias 1 byte stack buffer
     overwrite (after CVE-2026-63292) (cve.mitre.org)
     Stack-based buffer overflow vulnerability in Apache HTTP
     Server's mod_vhost_alias (afterÂ CVE-2026-63292)
     This issue affects Apache HTTP Server: 2.4.69 and 2.4.70.
     Credits: Gustavo Aiello

  *) SECURITY: CVE-2026-106023: mod_md NULL pointer dereference leads
     to child process crash (cve.mitre.org)
     NULL pointer dereference vulnerability in Apache HTTP Server's
     mod_md during HTTP request processing.
     This issue affects Apache HTTP Server: from 2.4.30 through
     2.4.70.
     Credits: hexb1n, Yang Song, and JiaSheng He of 360 Vulnerability
     Research Institute, working with 360 TuLongFeng.

  *) mod_md: MDHttpProxy and MDCACertificateFile can now be set per MDomain.
     New directive MDHttpProxyCACertificateFile sets the CA certificates
     used to verify an HTTPS proxy.
     [Michael Kaufmann <mail michael-kaufmann.ch>]

  *) mod_deflate: Read the gzip extra-field (FEXTRA) length as unsigned so a
     length byte with the high bit set is no longer sign-extended, fixing
     inflation of gzip streams that carry an extra field.
     [arshiya tabasum <arshi bugqore.com>]

  *) mod_remoteip: Apply RemoteIP{Trusted,Internal}ProxyList to the virtual host
     they are configured in, and merge the proxy entries of the main server
     and of the virtual host, logging a warning when both have some.
     PR 70207.  [Arturo Bernal]

  *) mod_dav: Fix handling of invalid or overflowing "Timeout:"
     request headers, which could silently grant a lock with an
     already-expired timeout instead of the RFC 4918 maximum.
     PR 65788 [Arturo Bernal]

  *) mod_http2: Correctly handle the asterisk-form of OPTIONS requests
     instead of rejecting them as malformed.  PR 70195.
     [Arturo Bernal <abernal apache.org>]

  *) mod_http2: Fix duplicate logging of header limit violations.
     [Michael Kaufmann <mail michael-kaufmann.ch>]

  *) mod_http2: Fix a crash creating an HTTP/2 session with
     "H2PushDiarySize 0" and debug logging enabled.  [Joe Orton]

  *) mod_dav_lock: Fix dav_generic_load_lock_record() reading the
     indirect-lock key length with the wrong width, which could read
     back a wrong length on big-endian platforms. PR 70299
     [Arturo Bernal]

  *) mod_remoteip: Log a connection closed before a complete PROXY protocol
     header was received at info level rather than as an error.  PR 63893.
     [Joe Orton]

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 73ad47df724ac6d4ea7f6fb9d6fe2e40ccb0ddab)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../apache2/{apache2_2.4.70.bb => apache2_2.4.71.bb}           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.70.bb => apache2_2.4.71.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
index f34d622495..35c4b2f8b9 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.71.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869d39b8bcf0b1bafc3"
+SRC_URI[sha256sum] = "2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62"
 
 S = "${UNPACKDIR}/httpd-${PV}"
 
@@ -134,6 +134,7 @@ do_install:append:class-target() {
            -e 's,-fdebug-prefix-map[^ ]*,,g; s,-fmacro-prefix-map[^ ]*,,g; s,-ffile-prefix-map[^ ]*,,g' \
            -e 's,${HOSTTOOLS_DIR}/,,g' \
            -e 's,APU_INCLUDEDIR = .*,APU_INCLUDEDIR = ,g' \
+           -e 's,${HOME},,g' \
            -e 's,APU_CONFIG = .*,APU_CONFIG = ,g' ${D}${libexecdir}/${PN}/build/config_vars.mk
 
     sed -i -e 's,--sysroot=${STAGING_DIR_TARGET},,g' \
