Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17775.1797503768240048630
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oz/uZ13o;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1511279eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503768; x=1798108568; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzQ5boXT/NijM9Ov3sf/47AGc1/GVDKu5cjGDtoZKzU=;
        b=oz/uZ13o5K7owKoC0L7URL7ghA8gAXQqtfZjyxE9cRWZrVVQTBEJhMVvDsPQZKQ/Xd
         dSGA8Euz5w5hAE9hP+7+zhtrmkBBll0kaNMOA/agw/ndw0u5p8sX3n81os4JEN8wtG+u
         gu7u4XGGMA1KWPISoonyxt3qIY/vt0KhiqN1vG8/IHBfsiyy430Kmk1IsFnqVGJLoOt5
         jmAmMesopT47CJIrqwdU/y2QUO5YhMfpWMIuupGc4y6U9V9r0XKwIaJey5z4PXfOVt90
         9L3bRqvizK9l8ez+ZeyCoKGCJfE2Zh0i78CXBZ84CIMrdLjCL3sD9VMdpPoAv2d+MK2h
         vVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503768; x=1798108568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzQ5boXT/NijM9Ov3sf/47AGc1/GVDKu5cjGDtoZKzU=;
        b=FlUgPrhli3fUnOKhCgNB8AibuUs17XyuH//xe5BVHBxO5TBFy7qxRJHJUY5gZMIDGZ
         QxNuusY6bWMnbJ9lEKdiNCNJtaCXlJMY9LLrPPBF04JJ/INwc/QtPVFxYJTKExz8HwbV
         yDVCmt0pS8M0A0u7iUZIgQ2/tkyqu3CmSzkmG32jh8yhwrivcmUWdt7y8V8PnT3/3Arc
         ++Vzn06AHlZODIIBBMJpY7esjZ+cVAY/sxA1FQDh+Coyoa4qOvMeQMsYf+dSQdC/gyXK
         EGvPhrVx32ZlkB8KHdsFrQwzDMpAYwanemZcrGPzK4vyICab56LAz6CpMCDIJn+t496z
         GRRg==
X-Gm-Message-State: AB4q+uFVBCXRU2gvbh8kl7FBe4wSb3In1ILQY9FZgMOez9DXo796vXGD
	8seSJVh5+zresNDE3YJ2jrgzPNoL3VYLBmbK6CblMcvXo7mLzZLGCLjp8iPaAleY8fw=
X-Gm-Gg: AZFdTZfgXgOW2kdO6T9MMRigyu6y9VmGd6gYxITCo2M9ZNT0x9JcAzGhb8vBm7UOS3V
	07XjAA5Ecy+n5HZxCf02kMSNoCXN19cBj+GV5/ctltt2cpx9vzgzOg8utvz/lv0i1Y6MkD4pLoV
	En/nGr8Uus9Ir/jbKxbN2Kc/wvvBQDf+URdVMEWYU75TwZz3j3dnFnCcp0juS+v7NVcNRP30NF2
	/yS90hweKjZGETPc20KEvHgEhPswiKzZa5joDU5vaSMcvI68aPKBuru57EFMcEUFZb0cp0BK47K
	iXmoAQnkbBaPdaBCs2kU7FaDGiFPDfOZb6U5IWfbGPTUq+4zogG7bcgqB4R717w4JE2DMkb+FtP
	wljYzJ7JrRc1jJw0j2UHENmK2UN3XZLy3eFlL7Ki/O7ZBM6ZzFXOL8Ct9WUBcrz1fLv6HRFCykr
	PKm+HbftnmhDoIlul2w/QVyZ3xBMd0iKISiJui3aAM6PEQJwug8idT511gGkOBCeEcahSKQlWZu
	Sa69hiOaw0m6LIt800sUUTLjhrH2S4908UJlR/fhFp9OP5Zgs1mPuucNb6D1lIVIkrOdHYrFi3c
	3NN47CXw6SPZRHWeWqmAVU37KiCIVkUUmYPxFvqulJv6fYCoO5hh3zE76G2lbNHS7l3zDqz+F+g
	OYy1VCA07C7fbEdYHYWn9f3Mpd+qcuZMYDcx8xPyS1AonsRJPxeqxKsq2Bt6lDc48r9vXIm3q1e
	7JzovHytUoOgFXf8WexPABZIRaLfu9be7gVvitOgtGhlOxbMCjdtn/JWGMtIjZA/V1Wjr/Z4Iix
	kWadHuuaccDGp9G90p5/A7PHJ227w5GZf+MaDRd8q0yW8JpVjucylksf8KjwvTVDz4pzHJq0/ut
	SAQdLSAcHXexv0qJvv1cnsqxaQ==
X-Received: by 2002:a05:7300:691c:b0:376:6530:248f with SMTP id 5a478bee46e88-38a7261a7admr1595918eec.24.1797503767622;
        Thu, 17 Dec 2026 02:36:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.36.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:07 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 21/21] trompeloeil: Upgrade v49 -> v50
Date: Thu, 17 Dec 2026 02:35:39 -0800
Message-ID: <20261217103539.603366-22-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134564
Content-Type: text/plain; charset="utf-8"

- Fix compilation with types that have an unconstrained or SFINAE
  unfriendly templated operator== (tl::expected, boost::filesystem::path)
- Fix coroutines referring to dangling objects; support free
  operator co_await and, where available, non-awaitable coroutines such
  as std::generator
- The deref matcher works with optional-like types
- Fix warning suppressions for gcc and clang

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../trompeloeil/{trompeloeil_v49.bb => trompeloeil_v50.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-test/trompeloeil/{trompeloeil_v49.bb => trompeloeil_v50.bb} (92%)

diff --git a/meta-oe/recipes-test/trompeloeil/trompeloeil_v49.bb b/meta-oe/recipes-test/trompeloeil/trompeloeil_v50.bb
similarity index 92%
rename from meta-oe/recipes-test/trompeloeil/trompeloeil_v49.bb
rename to meta-oe/recipes-test/trompeloeil/trompeloeil_v50.bb
index bca48e0161..b72bd614ac 100644
--- a/meta-oe/recipes-test/trompeloeil/trompeloeil_v49.bb
+++ b/meta-oe/recipes-test/trompeloeil/trompeloeil_v50.bb
@@ -4,7 +4,7 @@ LICENSE = "BSL-1.0"
 LIC_FILES_CHKSUM = "file://LICENSE_1_0.txt;md5=e4224ccaecb14d942c71d31bef20d78c"
 
 SRC_URI = "git://github.com/rollbear/trompeloeil.git;branch=main;protocol=https;tag=${PV}"
-SRCREV = "eaeb89c1ce9d354b0ba7eb921fd5712cdbd78adf"
+SRCREV = "a0f2ba8947f39692d7ed5bba8df0cafaccb798bd"
 # PV carries the leading "v" (v49), and git URIs don't strip it, so the check
 # regex must capture the "v" too for the versions to compare equal.
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>v\d+)"
