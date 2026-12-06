Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.154.1796580879846512807
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 10:14:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VAMNFbnC;
 spf=pass (domain: gmail.com, ip: 209.85.128.182, mailfrom: schonm@gmail.com)
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b315dd057bso13125267b3.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 10:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580879; x=1797185679; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3grYYfPTHyLSqGJz4P0TNLI/CGtpsO2mspH/orPhb4s=;
        b=VAMNFbnCl9MKNadJjMqIQsxOTMxqVJ3fy1UxRDNxnz/DLRbBHvb64VAzaRTJpcbWyx
         wKY6GrtBeNt4RA4CF6GHMftdASBfOBuBfipIrnSm5rS9kAVzn4N5TXzh+Pv/Z+aWbcxS
         /XUg9g/bhcjmMmcADb8+tdJVntU8HKAAX2Bg3AF7d1qLOoGly8c2iKyznkhT9qOMwWcj
         JGCmIZ7PidPs5BwiXZGQC6NSgIR472DgAXSF9krd5ctF39FKJheBwzhOLIhJhpeqR6ve
         jPWWA1vZ55exUopObV/noSQsothG/Sg4DGMjgtZE5PG3EFxCI07g6iLU5Y5FhICtFZIW
         LkPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580879; x=1797185679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3grYYfPTHyLSqGJz4P0TNLI/CGtpsO2mspH/orPhb4s=;
        b=zXJSDGP38O6ha09nxivllFBTBvuTiXnyHGRx6Gj8YuyoqCWZsfasT6MV5f2I++ROAs
         hbrrG/A3U8MOad48WzcpCt6sL7WZKhvEChAXtvEsfOBa24mIl9W/CiuhXtREXqohorkA
         Y1GX056Ljnusl6lm4UBXn5pUuOvrswv856/z+U36VsjG5usLJqHfsh/pI8lyt/MfU7Dd
         CZSdvqBdUNNavbQJSdbB84+q0IXz3Z3kDsaunWZsX0Xu7SjyX0kJMIdKtvF4Zx5f9C5H
         0AmfkZS8GzMrU+p3Jg7m0AfNvVRTyUoMvdFeJyVQIM9LfILI3DZfTR0DZ00lCOGseWgY
         bz/A==
X-Gm-Message-State: AB4q+uFyC71gL5fIhm2nd0EH8DhCDChDqbmqK2qWrwXpgl1EYWKwiTY/
	2b2h6WnMYiXFXMc/BKucUSU8drJIby+y3RJ8pCjrBuPmyCT+OfjP8oCsvEbx44OB
X-Gm-Gg: AZFdTZeYuEL/06RCL88EXUWet5Y+s4CVxC/P6tUM5wNfr8fDu1+XWuATKtMSu5hFsts
	EeKqz3E+Pt7R3PCrKV/FGZENZqw29hbP3isB6v5E3ZlI4BwEr2NWPtBvNpNE2Hj1hKOYjzAbJh4
	FwTfn3wb4KRgwgwFxjlteIz7dMv7zAHS/EcZYXYMJ9SHuJYBouCe1A6BZWSxJYrPKLfcqCObTAb
	pk8/49uRwGDDa6iIFIl2WuI+eW8TcHxaoOzLG+2hN54PHbyGkLnWRzsvPH1smV97/EhjX/ZkpeH
	W9oHAOmlGfDllcaYwp7TYQPiRj4TdJ0XpXnjA1CUx+Y4za8EI9WlBzWl7RVf+/cbsnX+Lzit0vv
	qlJiJclBLyY4l3srbeJUxsdRAMWGSedFdbk7Ccn2Y8FSAYs+2sgM0VngSxOwBm0QWg9cLEcBG1T
	1mYQZea9qDM4YaTXtT2odErWVdTYhF2O22xOpTZNIWndD+pG04cHlJVozzuKsCYoN2feVxCNLmZ
	xgiqn7wfAJ+xUx0w+BYrtzFhskBIwiWEWepgPbIKIwcjlPijDpK1yhvuyElQXYCI/sH7j2jvdfZ
	5xilTqNkwlln8OOfML+1aHSEqeYsXI140M2UYcRM01rLKhAcGDnl+ofFoviBeT7eDlgl8LHorjE
	yl4w3PdYkKusPSdqXFyqV2yBy8OBl0xjRO7boBbh8lilKxoDRlQ==
X-Received: by 2002:a05:690c:787:b0:8ae:87e7:9ab8 with SMTP id 00721157ae682-8b660e1283amr36605997b3.67.1796580878919;
        Sun, 06 Dec 2026 10:14:38 -0800 (PST)
Return-Path: <schonm@gmail.com>
Received: from localhost.localdomain ([67.7.74.75])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547ffsm35861487b3.16.2026.12.06.10.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:14:37 -0800 (PST)
From: Jason Schonberg <schonm@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>
Subject: [meta-oe][PATCH] cmocka: upgrade 2.0.3 -> 2.0.4
Date: Sun,  6 Dec 2026 13:14:06 -0500
Message-ID: <20261206181407.864912-1-schonm@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 18:14:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134151
Content-Type: text/plain; charset="utf-8"

Fixed fail_msg() and cm_print_error() failing to build with GCC in
strict ISO C modes (-std=c99, -std=c11) when called without variadic
arguments, a regression introduced in 2.0.3

Changelog: https://gitlab.com/cmocka/cmocka/-/blob/cmocka-2.0.4/CHANGELOG.md

Signed-off-by: Jason Schonberg <schonm@gmail.com>
---
 .../recipes-test/cmocka/{cmocka_2.0.3.bb => cmocka_2.0.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-test/cmocka/{cmocka_2.0.3.bb => cmocka_2.0.4.bb} (96%)

diff --git a/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb b/meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
similarity index 96%
rename from meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
rename to meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
index cbd8156c98..253174af1a 100644
--- a/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
+++ b/meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://cmocka.org/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "5bfa0fe0fcd62fffc6c14b177ef624f1c95561b4"
+SRCREV = "46941311c323c9c4656ffe2b64d2985743d39103"
 SRC_URI = "git://gitlab.com/cmocka/cmocka.git;protocol=https;branch=stable-2.0;tag=cmocka-${PV} \
            file://run-ptest \
           "
-- 
2.43.0

