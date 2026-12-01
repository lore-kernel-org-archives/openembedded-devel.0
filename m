Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2354.1796090133507617021
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=LKbbz4Fj;
 spf=pass (domain: konsulko.com, ip: 209.85.214.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso75671325ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090133; x=1796694933; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QqnNaFpbFv54970JbXGmnSjwtsLX4lbUlg6FazURdU8=;
        b=LKbbz4Fjl7O0LZDfhoUXrU/4zjMdYfLRwuwrS5szlTUkONsUxHGCQydD6lA5LvKANO
         2M29XewaL3FArDTcxNTQsARGMlVWezbDRf+P3ywNJBCC4qP4FHIqZVfSTIQz/cQMZIDL
         /Zb6FlsZWowIbdtQzHI3lQm5n/i3LoYYX6euU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090133; x=1796694933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QqnNaFpbFv54970JbXGmnSjwtsLX4lbUlg6FazURdU8=;
        b=zoYpKImqR6+0lgAAxUidi7inxRwdB7dRxtHUnna6c/LC78UysF2ecoqa1MaLcljwnZ
         NUW8+N91fS+AiCPOvDZXB2Uzn6etI26Mh4fVlM+UT6zoLXsAU03+10xQsvJrYaDeN906
         5EoahEHVnmj0mVuUjJDyfJUoYWuI1opwOv8nD0kCU0M3wF2dkOD81WcGo+MWTOuKQRrj
         8TQkLY1qwKFKppjEdG8E9oMESIpkmCNhARvG1CsOK5VBYpTzd8k0qUCo+B0BQfl0IQpi
         UoqUpplf8Kh6zl/mIFDrzp7OakoZXHI09RJZSsAnF8GjR7aPrKFf45Y643p5P0+ol8Xr
         kr9Q==
X-Gm-Message-State: APuU4Z/zV00vfMs1C5W6VAAH9L3WmvpTKfvVj3vi4CafdKKCnpPvQRwh
	cZ+nPFjbS7W4t69nf4Mw9ovCoWjyyLUIJ6UxPEhb87HxLsKLsRgKqblaBxcc4mCc0YDv3sOtpp1
	j4WZb
X-Gm-Gg: AZFdTZc3G7neMMwi0jF5BcRry5N4LYXLK90aAkF+OjkWGhLY3zYgrJ1T3/m23c0aap9
	yLuYKHDRKjHsw2mMdhgGIa+CHq0R2XhKOmFm9bw2LVcsToah+WFmjRPcim0AcxMsrVtG5r20oda
	7PkxRizGxAEDrETYW9F2/CRpm0un/tEiytxJ2ly8ijHpIJDFdibAbZ5CY2uv/XiK0yfXpRln9zx
	UqQMO0XdqeiMEGS/cX6b7h9aAnv238X7GHk4Gxfhm1BDyipD277bpvc0ZewUsSE3Cd7VfGK/Udh
	5ixUo88JvdayR1NyZnnrzlOIP4i7eaUMt2Uo9tfjXF/Ox1nwSt9mOx9sHk6rHR8CnHYHlOtOZCD
	HBQTv2eeOyHtGBjY4hDjo6QLoiZCrZR6oRqG1KY8dnn47p0FVhMYDThaI6YEwQK3XGSYRvghRsE
	3QwSDHCcxjmiIzLnQmDrtOCDJiEmKou5xFsjWerXHuuWKn0iOOpSmWBI9vuk5QBisLfMXUxg3YJ
	6cZwV3mtnbJFnEY9n4sPsbi/PQ3V2IGkjyZeIEvLntqSS7yVV3XAltkXGcOdPRZHbW0YFQFHJSg
	rk9O9jIpUllbU0sxQBReFMOgC0w4v3QU5uaGrfBwZD5Ek8EaI0GfTSsU/2VxAQ9FjbO77exfHYT
	VmsIsHdS0ffPEX4hMResmaaYMpPI=
X-Received: by 2002:a17:903:b8e:b0:2e5:debe:cb50 with SMTP id d9443c01a7336-2f031c4eaebmr254666185ad.4.1796090132822;
        Mon, 30 Nov 2026 17:55:32 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:32 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 02/26] libdbd-sqlite-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:15 -0800
Message-ID: <20261201015526.1956497-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133621
Content-Type: text/plain; charset="utf-8"

DBD::SQLite::Constants and the VirtualTable modules use "use base", and
so do the virtual_table ptests. perl-module-base only came in indirectly
through the perl-module RDEPENDS, which "perl: generate perl-rdepends.txt
with perl.req" in oe-core regenerates.

While here, replace the tab indentation in RDEPENDS and do_install_ptest
with four spaces, as in the rest of the recipe.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../libdb/libdbd-sqlite-perl_1.78.bb          | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
index 77b8352dae..54cc204878 100644
--- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
+++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
@@ -24,11 +24,13 @@ DEPENDS += "libdbi-perl-native"
 
 inherit cpan ptest-perl
 
-RDEPENDS:${PN} += "libdbi-perl \
-		   sqlite3 \
-		   perl-module-constant \
-		   perl-module-locale \
-		   perl-module-tie-hash \
+RDEPENDS:${PN} += "\
+    libdbi-perl \
+    sqlite3 \
+    perl-module-base \
+    perl-module-constant \
+    perl-module-locale \
+    perl-module-tie-hash \
 "
 
 do_install:append() {
@@ -38,15 +40,15 @@ do_install:append() {
 }
 
 do_install_ptest() {
-	cp -r ${B}/MANIFEST ${D}${PTEST_PATH}
-	chown -R root:root ${D}${PTEST_PATH}
+    cp -r ${B}/MANIFEST ${D}${PTEST_PATH}
+    chown -R root:root ${D}${PTEST_PATH}
 
-	# the t/virtual_table/11_filcontent_fulltext tests load these files directly
-	cp -r ${S}/lib ${D}${PTEST_PATH}
-	cp -r ${S}/inc ${D}${PTEST_PATH}
+    # the t/virtual_table/11_filcontent_fulltext tests load these files directly
+    cp -r ${S}/lib ${D}${PTEST_PATH}
+    cp -r ${S}/inc ${D}${PTEST_PATH}
 }
 
-RDEPENDS:${PN}-ptest += " \
+RDEPENDS:${PN}-ptest += "\
     libtest-nowarnings-perl \
     perl-module-digest-md5 \
     perl-module-encode-encoding \
@@ -57,6 +59,6 @@ RDEPENDS:${PN}-ptest += " \
     perl-module-file-spec-functions \
     perl-module-findbin \
     perl-module-test-more \
-    "
+"
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

