Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4802.1798097492362117433
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lM+jTi9o;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so2963540c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097492; x=1798702292; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KOpDtmGCpsQKcXqPy7omszcVKqJKgyhDwl76oqW5fSE=;
        b=lM+jTi9or4CTjRympRx6lS5rkcrn0YMif0DU9KS0fbGX4YsnB0vQoNkeKbtC1RsO40
         myQL9FlRWOWTBypCqq3l8IiSZTXfAz2FaHrgD7GNcwv+vR3ZeiGghQPdMRlqhfun3kmo
         R+78pqqHTuIKtAvi6R0nk/T77RFFHwczbCp8WCqzOVm0YKoGWX4WKw3CwWhcZVmcmKw/
         wCi9k9l784SV93CD6VgY0y1IyZmb+Rn/EAb9jSuihadeSZEsNV6O7mG43I1OCFFz45sw
         RCGQ6RY2D7MACxneW2fmAHpdFAPVA6kN4W9dDib+30QnoSXdF1kTM/cz4rNNECkBhx8z
         Tpvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097492; x=1798702292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KOpDtmGCpsQKcXqPy7omszcVKqJKgyhDwl76oqW5fSE=;
        b=NNjxYnNMNDJ2A7bGrQDE7zK5QgwcjZCAjLfzspvzbQIDEObxjQfcZUzH10ruYaKEmA
         ZCVE7w7LAZyCW/DjWc9K4yyThn0Xi38yJD1rtxuSx9G4ZFAIo2JLrLHecaIU8UZEyLWR
         Fj1MNVLgl7KKcOpisSeLN8fKPT3o8aiyee6VnzJs1DfiP1CxzUto2TcFHyjzPyEjMBwG
         eCFlDZZfIjy5Jro8cOnxuDggtzwoBIcpyr5rDjFVzjsjHcthzhW6cFEK5LPCgR7/EPg6
         WHpJSApFEq2FH0CAhxrctbmDd8YNFSUv/D/xNDy0FiYhfmZAPh+d0dXsQRSgsSmXuNb1
         piDQ==
X-Gm-Message-State: AB4q+uF/w6e6OmWq2v9g2t3bsmHokr51LR31owz38L7D866AQ9eavxNd
	IHvyI3lKgZUaMgwThRwMwY3wo2muAyR5M767ckEQ+V+MdY8vytXhKsKJEuA89QHRjkbbo0pX
X-Gm-Gg: AZFdTZe2S3e95SQVwaBSnSVGSVBHiDJ3p8SNX9i5q4Jlpwwo3oQTHuX/1YQM7flgido
	8wR4O0c4KIPWS2a0G9Ggag0Fvu1B3NYe+h84+OHXl4KTmEG1cwAdMsFKdC1Oqq1zTobhmzQ6ujW
	/KVwPBZSZ/Ynhn+XSA/t2O9EWEzllNWOYSXvc3w3IfWmrDn2MOKauVkFUqzstssngY6YMUcAcs0
	2hLH7UyBn6GXiJxbkbjouvxvVhvzABTOe1xgX/R92VaEGauB1zGf5jtKt0LN9CeFXtRson06h+8
	Noo2QsTYPQcumHkVilpUlFYfyuk3bibkzqz0yqB8R/jOYuGL/utjd7wJKPHUiRWjg65PExYATqa
	fV2k0OfH9EhjmJrFvqgJXNaC0OvSvlqa+QBgBq47v8hkkFjY/Z+hJzptWSHo03MoDaRx/NAJWRA
	zYSgoJiHRYoclR5gBHDm03747CukL/cbCQPZ4D+gvzPVfC4QJF8oBpzFcTYZzQyTF9KJyF1F/vt
	7B159zhEHiqpQeJUA3OiuagccP+nrDodbp8uz49uSF8tBQ7Mx8uv+6D6KXWN5n8WWHgtvdgKLGw
	Wdx0tnUtmZb3QoEr0ZMJQfASFIynuM9FsiAet8CVZbcaZlwQrPJGUJjHBAYPKVr5mSQ8xOS2GCh
	iDocYaCifNHobFDyQs0V9Xg3Fx2khdMR2cnZ9sfPZnuuuKUB7V6x4qeYELUCJnjI0Z+42E3RKrJ
	UHoXkdC0G/U6SYViYrlGGMoT1MEH/eOdFGE9J5DfbT2wd5BUrkDiNE7cedtvdqVjbBEMIRUUHW4
	sIApoPyQofyhkpWbQmg5cxXwq60AQgH4JTOIEoReensBDfhMW82A+cyKpwPQPmU8YZ9LzKPeUSk
	jNhAp0e9GoWJ3HVNTR+jr7KG3g==
X-Received: by 2002:a05:701b:418a:20b0:151:2e62:fe6d with SMTP id a92af1059eb24-1c9b731b855mr7445153c88.22.1798097491699;
        Wed, 23 Dec 2026 23:31:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.30
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 04/17] libplist: Upgrade 2.8.1 -> 2.9.0
Date: Wed, 23 Dec 2026 23:31:09 -0800
Message-ID: <20261224073122.706848-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134996
Content-Type: text/plain; charset="utf-8"

- CMake build system added as an alternative to autotools (the recipe
  keeps using autotools)
- xplist: accept non-finite reals case-insensitively, accept <key/>,
  reject '>' inside quoted attribute values (parser differential with
  Apple's implementation), decode all text parts of <data> nodes
- jplist: parse integers up to UINT64_MAX, reject non-finite reals in
  output, decode escaped UTF-16 surrogate pairs (also oplist)
- Escape backslashes in the JSON and OpenStep writers
- memmem fallback no longer reads past the haystack
- C++: fix Array/Dictionary copy and assignment (adds
  Structure::ReplacePlist()), harden against invalid calls
- Faster XML parsing and Base64 decoding

Install all test binaries for ptest: 2.9.0 adds C++ (assign, clone,
insert, lookup, remove, remove_node), json_integer and unicode_escape
tests that the fixed list missed. ptest needs libplist++ for them.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libplist_2.8.1.bb => libplist_2.9.0.bb}              | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta-oe/recipes-extended/libimobiledevice/{libplist_2.8.1.bb => libplist_2.9.0.bb} (91%)

diff --git a/meta-oe/recipes-extended/libimobiledevice/libplist_2.8.1.bb b/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb
similarity index 91%
rename from meta-oe/recipes-extended/libimobiledevice/libplist_2.8.1.bb
rename to meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb
index e541683f5e..838e6e9bf7 100644
--- a/meta-oe/recipes-extended/libimobiledevice/libplist_2.8.1.bb
+++ b/meta-oe/recipes-extended/libimobiledevice/libplist_2.9.0.bb
@@ -8,7 +8,7 @@ DEPENDS = "libxml2 glib-2.0 swig python3"
 
 inherit autotools pkgconfig python3native python3targetconfig ptest
 
-SRCREV = "678b1a34693b86ae1787fa470dcb7203ffd0ef3f"
+SRCREV = "aae32844f2d4db2e19eab077abe9cc6ce0f6f16e"
 SRC_URI = "git://github.com/libimobiledevice/libplist;protocol=https;branch=master;tag=${PV} \
            file://run-ptest \
 "
@@ -42,8 +42,8 @@ do_install_ptest(){
     install ${S}/test/data/* ${D}${PTEST_PATH}/input/test/data/
     install ${S}/test/*.test ${D}${PTEST_PATH}/test/
     install -m 0755 ${B}/test/.libs/plist* ${D}${PTEST_PATH}/test/test/.libs/
-    for t in integer_set_test date_val_test xml_behavior_test bplist_behavior_test; do
-        install -m 0755 ${B}/test/.libs/$t ${D}${PTEST_PATH}/test/test/
+    for t in $(find ${B}/test/.libs -maxdepth 1 -type f -executable \! -name 'plist*'); do
+        install -m 0755 $t ${D}${PTEST_PATH}/test/test/
     done
     for t in $(find ${B}/test -type f -name 'plist*' \! -name '*.o'); do
         install -m 0755 $t ${D}${PTEST_PATH}/test/test/
@@ -68,4 +68,4 @@ FILES:${PN}++ = "${libdir}/libplist++-2.0${SOLIBS}"
 FILES:${PN}-utils = "${bindir}/*"
 FILES:${PN}-python = "${PYTHON_SITEPACKAGES_DIR}/*"
 
-RDEPENDS:${PN}-ptest += "bash diffutils"
+RDEPENDS:${PN}-ptest += "bash diffutils ${PN}++"
